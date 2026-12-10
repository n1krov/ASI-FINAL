-- ==============================================================================
-- mermaid.lua — Filtro de Pandoc: renderiza bloques ```mermaid a PDF / PNG
--
-- QUÉ HACE
--   1. Intercepta CodeBlock con clase "mermaid".
--   2. Calcula un hash SHA-1 determinista del contenido + formato + config.
--   3. Usa caché en MERMAID_CACHE_DIR (por defecto: build/.mermaid-cache).
--   4. Si `mmdc` está disponible:
--        - En LaTeX/PDF: genera <hash>.pdf con `--pdfFit -b white` (vectorial)
--          e inserta ![](<ruta.pdf>){.mermaid-diagram width=100%}.
--        - En EPUB/HTML: genera <hash>.png con `-s 2 -b white` (alta resolución)
--          e inserta ![Diagrama](<ruta.png>){.mermaid-diagram}.
--   5. Si `mmdc` NO está instalado localmente:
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

local PUPPETEER_CFG = os.getenv('MERMAID_PUPPETEER_CONFIG')
local STRICT = os.getenv('STRICT_MERMAID') == '1'

local mmdc_checked = false
local mmdc_available = false
local warned_missing = false

local function file_exists(path)
  local f = io.open(path, 'rb')
  if f then
    f:close()
    return true
  end
  return false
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

  local is_latex = FORMAT:match('latex') or FORMAT:match('beamer')
  local ext = is_latex and 'pdf' or 'png'
  local cfg_hash = ''
  if file_exists(MERMAID_CFG) then
    local f = io.open(MERMAID_CFG, 'rb')
    if f then
      cfg_hash = pandoc.utils.sha1(f:read('*a'))
      f:close()
    end
  end

  local hash = pandoc.utils.sha1(cb.text .. '\n--' .. ext .. '--' .. cfg_hash)
  local in_mmd = pandoc.path.join({ CACHE_DIR, hash .. '.mmd' })
  local out_file = pandoc.path.join({ CACHE_DIR, hash .. '.' .. ext })

  if not file_exists(out_file) then
    local f = assert(io.open(in_mmd, 'wb'))
    f:write(cb.text)
    f:close()

    local cmd_parts = {
      quote_arg(MMDC_BIN),
      '-i', quote_arg(in_mmd),
      '-o', quote_arg(out_file),
      '-b', 'white',
    }
    if is_latex then
      table.insert(cmd_parts, '--pdfFit')
    else
      table.insert(cmd_parts, '-s')
      table.insert(cmd_parts, '2')
    end
    if file_exists(MERMAID_CFG) then
      table.insert(cmd_parts, '-c')
      table.insert(cmd_parts, quote_arg(MERMAID_CFG))
    end
    if PUPPETEER_CFG and PUPPETEER_CFG ~= '' and file_exists(PUPPETEER_CFG) then
      table.insert(cmd_parts, '-p')
      table.insert(cmd_parts, quote_arg(PUPPETEER_CFG))
    end

    local cmd = table.concat(cmd_parts, ' ') .. ' >/dev/null 2>&1'
    local ok = os.execute(cmd)
    if not (ok == true or ok == 0) or not file_exists(out_file) then
      if STRICT then
        error('[mermaid] falló la renderización de un diagrama Mermaid (' .. hash .. ').')
      end
      io.stderr:write('[mermaid] aviso: falló mmdc para diagrama ' .. hash .. '; se deja bloque original.\n')
      return nil
    end
  end

  if is_latex then
    local attr = pandoc.Attr('', { 'mermaid-diagram' }, { width = '100%' })
    return pandoc.Para({ pandoc.Image({}, out_file, '', attr) })
  else
    local attr = pandoc.Attr('', { 'mermaid-diagram' }, {})
    return pandoc.Para({ pandoc.Image({ pandoc.Str('Diagrama') }, out_file, '', attr) })
  end
end
