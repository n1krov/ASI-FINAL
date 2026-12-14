-- ==============================================================================
-- mermaid.lua — Filtro de Pandoc: renderiza bloques ```mermaid a PDF / PNG
--
-- QUÉ HACE
--   1. Intercepta CodeBlock con clase "mermaid".
--   2. Calcula un hash SHA-1 determinista del contenido + formato + config.
--   3. Usa caché en MERMAID_CACHE_DIR (por defecto: build/.mermaid-cache).
--   4. Si `mmdc` está disponible:
--        - En LaTeX/PDF (MERMAID_LATEX_FORMAT=auto|pdf|png, defecto auto):
--          intenta <hash>.pdf con `--pdfFit -b white` (vectorial). Si
--          `--pdfFit` falla (p. ej. Page.printToPDF en Chrome headless de CI),
--          cae automáticamente a PNG alta resolución (`-s 2 -b white`) e
--          inserta `\includegraphics[width=\linewidth,height=0.85\textheight,keepaspectratio]{...}`.
--        - En EPUB/HTML: genera <hash>.png con `-s <MERMAID_SCALE> -b white`
--          (reutilizando el caché PNG si ya se generó en la pasada PDF).
--   5. Captura stdout/stderr de `mmdc` en log temporal para reportar errores
--      reales de diagnóstico y valida que el archivo generado no esté vacío.
--   6. Si `mmdc` NO está instalado localmente:
--        - Si STRICT_MERMAID == '1' (usado en CI): falla explícitamente.
--        - En caso contrario: emite un aviso limpio por stderr y deja el bloque
--          como código sin abortar la compilación.
-- ==============================================================================

local SCRIPT_DIR = pandoc.path.directory(PANDOC_SCRIPT_FILE)
local PANDOC_DIR = pandoc.path.directory(SCRIPT_DIR)
local MERMAID_CFG = pandoc.path.join({ PANDOC_DIR, 'mermaid', 'mermaid-config.json' })

local CACHE_DIR = os.getenv('MERMAID_CACHE_DIR')
if not CACHE_DIR or CACHE_DIR == '' then
  CACHE_DIR = pandoc.path.join({ pandoc.path.directory(PANDOC_DIR), '..', 'build', '.mermaid-cache' })
end

local MMDC_BIN = os.getenv('MMDC_BIN')
if not MMDC_BIN or MMDC_BIN == '' then
  MMDC_BIN = 'mmdc'
end

local LATEX_FORMAT = (os.getenv('MERMAID_LATEX_FORMAT') or 'auto'):lower()
if LATEX_FORMAT ~= 'auto' and LATEX_FORMAT ~= 'pdf' and LATEX_FORMAT ~= 'png' then
  LATEX_FORMAT = 'auto'
end

local SCALE = os.getenv('MERMAID_SCALE') or '2'
if not SCALE:match('^[0-9]+%.?[0-9]*$') then
  SCALE = '2'
end

local PUPPETEER_CFG = os.getenv('MERMAID_PUPPETEER_CONFIG')
local STRICT = os.getenv('STRICT_MERMAID') == '1'

local mmdc_checked = false
local mmdc_available = false
local warned_missing = false
local pdf_backend_failed = false
local warned_pdf_fallback = false

local function file_exists(path)
  local f = io.open(path, 'rb')
  if f then
    f:close()
    return true
  end
  return false
end

local function file_nonempty(path)
  local f = io.open(path, 'rb')
  if not f then
    return false
  end
  local size = f:seek('end')
  f:close()
  return size ~= nil and size > 0
end

local function quote_arg(s)
  return "'" .. tostring(s):gsub("'", "'\\''") .. "'"
end

local function check_mmdc()
  if mmdc_checked then
    return mmdc_available
  end
  mmdc_checked = true
  local ok = os.execute('command -v ' .. quote_arg(MMDC_BIN) .. ' >/dev/null 2>&1')
  mmdc_available = (ok == true or ok == 0)
  return mmdc_available
end

local function ensure_dir(dir)
  if pandoc.system and pandoc.system.make_directory then
    pcall(pandoc.system.make_directory, dir, true)
  else
    os.execute('mkdir -p ' .. quote_arg(dir))
  end
end

local function write_text(path, content)
  local f = assert(io.open(path, 'wb'))
  f:write(content)
  f:close()
end

local function read_trimmed_log(path, max_len)
  local f = io.open(path, 'rb')
  if not f then
    return ''
  end
  local raw = f:read('*a') or ''
  f:close()
  local cleaned = raw:gsub('\r\n', ' '):gsub('\n', ' '):gsub('%s+', ' '):gsub('^%s+', ''):gsub('%s+$', '')
  local limit = max_len or 600
  if #cleaned > limit then
    cleaned = cleaned:sub(1, limit) .. '...'
  end
  return cleaned
end

local function run_mmdc(in_mmd, out_file, ext)
  local log_file = out_file .. '.log'
  local cmd_parts = {
    quote_arg(MMDC_BIN),
    '-i', quote_arg(in_mmd),
    '-o', quote_arg(out_file),
    '-b', 'white',
  }
  if ext == 'pdf' then
    table.insert(cmd_parts, '--pdfFit')
  else
    table.insert(cmd_parts, '-s')
    table.insert(cmd_parts, quote_arg(SCALE))
  end
  if file_exists(MERMAID_CFG) then
    table.insert(cmd_parts, '-c')
    table.insert(cmd_parts, quote_arg(MERMAID_CFG))
  end
  if PUPPETEER_CFG and PUPPETEER_CFG ~= '' and file_exists(PUPPETEER_CFG) then
    table.insert(cmd_parts, '-p')
    table.insert(cmd_parts, quote_arg(PUPPETEER_CFG))
  end

  local cmd = table.concat(cmd_parts, ' ') .. ' >' .. quote_arg(log_file) .. ' 2>&1'
  local ok = os.execute(cmd)
  local succeeded = (ok == true or ok == 0) and file_nonempty(out_file)
  if succeeded then
    os.remove(log_file)
    return true, nil
  end

  local err_msg = read_trimmed_log(log_file, 600)
  os.remove(log_file)
  os.remove(out_file)
  if err_msg == '' then
    err_msg = 'código de salida distinto de cero o archivo vacío'
  end
  return false, err_msg
end

local function is_mermaid_block(cb)
  if cb.t ~= 'CodeBlock' or not cb.classes then
    return false
  end
  for _, cls in ipairs(cb.classes) do
    if cls == 'mermaid' then
      return true
    end
  end
  return false
end

local function fail_or_warn(hash, err_msg)
  local detail = (err_msg and err_msg ~= '') and (': ' .. err_msg) or ''
  if STRICT then
    error('[mermaid] falló la renderización de un diagrama Mermaid (' .. hash .. ')' .. detail)
  end
  io.stderr:write('[mermaid] aviso: falló mmdc para diagrama ' .. hash .. detail .. '; se deja bloque original.\n')
  return nil
end

function CodeBlock(cb)
  if not is_mermaid_block(cb) then
    return nil
  end

  if not check_mmdc() then
    if STRICT then
      error('[mermaid] mmdc es obligatorio (STRICT_MERMAID=1) y no está instalado en PATH.')
    end
    if not warned_missing then
      io.stderr:write('[mermaid] aviso: mmdc no está instalado localmente; los diagramas Mermaid quedan como bloques de código (en GitHub Actions se renderizan automáticamente).\n')
      warned_missing = true
    end
    return nil
  end

  ensure_dir(CACHE_DIR)

  local cfg_hash = ''
  if file_exists(MERMAID_CFG) then
    local f = io.open(MERMAID_CFG, 'rb')
    if f then
      cfg_hash = pandoc.utils.sha1(f:read('*a'))
      f:close()
    end
  end

  local png_tag = (SCALE == '2') and '--png--' or ('--png-s' .. SCALE .. '--')
  local hash_png = pandoc.utils.sha1(cb.text .. '\n' .. png_tag .. cfg_hash)
  local in_mmd_png = pandoc.path.join({ CACHE_DIR, hash_png .. '.mmd' })
  local out_png = pandoc.path.join({ CACHE_DIR, hash_png .. '.png' })

  local is_latex = FORMAT:match('latex') or FORMAT:match('beamer')
  if is_latex then
    local final_file = nil
    local try_pdf = (LATEX_FORMAT == 'pdf') or (LATEX_FORMAT == 'auto' and not pdf_backend_failed)
    local pdf_err = nil

    if try_pdf then
      local hash_pdf = pandoc.utils.sha1(cb.text .. '\n--pdf--' .. cfg_hash)
      local in_mmd_pdf = pandoc.path.join({ CACHE_DIR, hash_pdf .. '.mmd' })
      local out_pdf = pandoc.path.join({ CACHE_DIR, hash_pdf .. '.pdf' })
      if file_nonempty(out_pdf) then
        final_file = out_pdf
      else
        write_text(in_mmd_pdf, cb.text)
        local ok_pdf
        ok_pdf, pdf_err = run_mmdc(in_mmd_pdf, out_pdf, 'pdf')
        if ok_pdf then
          final_file = out_pdf
        elseif LATEX_FORMAT == 'pdf' then
          return fail_or_warn(hash_pdf, pdf_err)
        end
      end
    end

    if not final_file then
      if file_nonempty(out_png) then
        final_file = out_png
      else
        write_text(in_mmd_png, cb.text)
        local ok_png, png_err = run_mmdc(in_mmd_png, out_png, 'png')
        if not ok_png then
          return fail_or_warn(hash_png, png_err or pdf_err)
        end
        final_file = out_png
      end

      if try_pdf then
        pdf_backend_failed = true
        if not warned_pdf_fallback then
          io.stderr:write('[mermaid] aviso: falló render PDF (--pdfFit) (' .. (pdf_err or 'error desconocido') .. '); usando respaldo PNG alta resolución (-s ' .. SCALE .. ') para LaTeX.\n')
          warned_pdf_fallback = true
        end
      end
    end

    local tex = '\\begin{center}\n\\includegraphics[width=\\linewidth,height=0.85\\textheight,keepaspectratio]{'
      .. final_file .. '}\n\\end{center}'
    return pandoc.RawBlock('latex', tex)
  else
    if not file_nonempty(out_png) then
      write_text(in_mmd_png, cb.text)
      local ok_png, png_err = run_mmdc(in_mmd_png, out_png, 'png')
      if not ok_png then
        return fail_or_warn(hash_png, png_err)
      end
    end
    local attr = pandoc.Attr('', { 'mermaid-diagram' }, {})
    return pandoc.Para({ pandoc.Image({ pandoc.Str('Diagrama') }, out_png, '', attr) })
  end
end
