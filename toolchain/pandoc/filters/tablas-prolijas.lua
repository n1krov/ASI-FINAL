-- ==============================================================================
-- tablas-prolijas.lua — Filtro de Pandoc: mejora de legibilidad en tablas
--
-- QUÉ HACE
--   1. Convierte etiquetas HTML <br>, <br/>, <br /> dentro de celdas de tablas
--      en pandoc.LineBreak() nativos (compatible con PDF/LaTeX y EPUB3).
--   2. En PDF (LaTeX), para tablas GFM comunes (sin marcador <!-- matriz-2x2 -->
--      ni <!-- cuadricula -->) que tienen >= 4 columnas:
--        - Ajusta alineación por defecto a izquierda (evita espacios estirados).
--        - Calcula anchos proporcionales ponderados según el texto real de cada
--          columna para evitar columnas muy angostas con palabras desbordadas.
--        - Si tiene >= 5 columnas (o 4 columnas con texto denso), envuelve la
--          tabla en un grupo con tipografía más compacta (\small o \footnotesize)
--          y \tabcolsep reducido para que no sobresalga del margen derecho.
--
-- ORDEN RECOMENDADO EN DEFAULTS YAML
--   Cargar ANTES de tablas-listas.lua y tablas-matriz.lua.
-- ==============================================================================

local function is_br_inline(el)
  return el and el.t == 'RawInline' and el.format == 'html'
    and el.text:match('^%s*<br%s*/?>%s*$') ~= nil
end

local function is_matriz_marker(block)
  if not block or block.t ~= 'RawBlock' or block.format ~= 'html' then
    return false
  end
  local inner = block.text:match('^%s*<!%-%-(.-)%-%->%s*$')
  if not inner then
    return false
  end
  for raw_tok in inner:gmatch('%S+') do
    local tok = raw_tok:lower()
    if tok == 'matriz-2x2' or tok == 'cuadricula' or tok == 'cuadrícula' then
      return true
    end
  end
  return false
end

local function collect_rows(tbl)
  local rows = pandoc.List()
  for _, r in ipairs(tbl.head.rows) do
    rows:insert(r)
  end
  for _, body in ipairs(tbl.bodies) do
    for _, r in ipairs(body.head) do
      rows:insert(r)
    end
    for _, r in ipairs(body.body) do
      rows:insert(r)
    end
  end
  for _, r in ipairs(tbl.foot.rows) do
    rows:insert(r)
  end
  return rows
end

local function cell_stats(cell)
  local txt = pandoc.utils.stringify(pandoc.Div(cell.contents)) or ''
  txt = txt:gsub('^%s+', ''):gsub('%s+$', '')
  local longest_word = 0
  for w in txt:gmatch('%S+') do
    local lw = utf8.len(w) or #w
    if lw > longest_word then
      longest_word = lw
    end
  end
  local nchars = utf8.len(txt) or #txt
  return nchars, longest_word
end

local function adjust_table_widths(tbl)
  local ncols = #tbl.colspecs
  if ncols < 2 then
    return false, 0
  end
  local rows = collect_rows(tbl)
  if #rows == 0 then
    return false, 0
  end

  local header_count = #tbl.head.rows
  local weights = {}
  local col_min = {}
  local w_sum = 0
  local max_row_chars = 0

  for _, row in ipairs(rows) do
    local row_chars = 0
    for idx = 1, math.min(ncols, #row.cells) do
      local nc, _ = cell_stats(row.cells[idx])
      row_chars = row_chars + nc
    end
    if row_chars > max_row_chars then
      max_row_chars = row_chars
    end
  end

  for idx = 1, ncols do
    if tbl.colspecs[idx][1] == 'AlignDefault' and ncols >= 3 then
      tbl.colspecs[idx][1] = 'AlignLeft'
    end

    local head_chars = 0
    local max_word = 0
    local body_chars_sum = 0
    local body_rows = 0
    for r_idx, row in ipairs(rows) do
      if row.cells[idx] then
        local nc, lw = cell_stats(row.cells[idx])
        if lw > max_word then max_word = lw end
        if r_idx <= header_count then
          if nc > head_chars then head_chars = nc end
        else
          body_chars_sum = body_chars_sum + nc
          body_rows = body_rows + 1
        end
      end
    end

    local avg_body = body_rows > 0 and (body_chars_sum / body_rows) or head_chars
    local word_cap = math.min(max_word, 16)
    col_min[idx] = math.max(0.065, math.min(0.22, (word_cap * 5.6 + 18) / 480))
    local eff = math.max(head_chars * 0.70, word_cap * 1.10, avg_body)
    weights[idx] = math.max(2.0, eff ^ 0.56)
    w_sum = w_sum + weights[idx]
  end

  local fracs = {}
  local max_possible_min = 0.75 / ncols
  for idx = 1, ncols do
    col_min[idx] = math.min(col_min[idx], max_possible_min)
    fracs[idx] = weights[idx] / w_sum
  end

  for _ = 1, 4 do
    local fixed = 0
    local free_sum = 0
    for idx = 1, ncols do
      if fracs[idx] <= col_min[idx] then
        fracs[idx] = col_min[idx]
        fixed = fixed + col_min[idx]
      else
        free_sum = free_sum + fracs[idx]
      end
    end
    if free_sum > 0 and fixed < 1 then
      local scale = (1 - fixed) / free_sum
      for idx = 1, ncols do
        if fracs[idx] > col_min[idx] then
          fracs[idx] = fracs[idx] * scale
        end
      end
    end
  end

  for idx = 1, ncols do
    tbl.colspecs[idx][2] = fracs[idx]
  end

  return true, max_row_chars
end

local function clean_br_in_table(tbl, is_latex)
  return pandoc.walk_block(tbl, {
    LineBreak = function(el) return el end,
    RawInline = function(el)
      if is_br_inline(el) then
        return pandoc.LineBreak()
      end
      return nil
    end,
    Str = function(el)
      if not is_latex then return nil end
      if not (el.text:find('+', 1, true) or el.text:find('/', 1, true)) then
        return nil
      end
      if el.text:match('^https?://') then
        return nil
      end
      local parts = {}
      local last = 1
      for idx = 1, #el.text do
        local ch = el.text:sub(idx, idx)
        if ch == '+' or ch == '/' then
          local chunk = el.text:sub(last, idx)
          if #chunk > 0 then
            table.insert(parts, pandoc.Str(chunk))
          end
          table.insert(parts, pandoc.RawInline('latex', '\\allowbreak{}'))
          last = idx + 1
        end
      end
      if last <= #el.text then
        table.insert(parts, pandoc.Str(el.text:sub(last)))
      end
      if #parts > 1 then
        return parts
      end
      return nil
    end
  })
end

function Blocks(blocks)
  local is_latex = FORMAT:match('latex') or FORMAT:match('beamer')
  local out = pandoc.List()

  for i, blk in ipairs(blocks) do
    if blk.t == 'Table' then
      local cleaned = clean_br_in_table(blk, is_latex)
      local prev_is_matrix = (i > 1) and is_matriz_marker(blocks[i - 1])

      if is_latex and not prev_is_matrix then
        local ncols = #cleaned.colspecs
        local _, max_row_chars = adjust_table_widths(cleaned)

        if ncols >= 6 or (ncols == 5 and max_row_chars > 95) then
          out:insert(pandoc.RawBlock('latex', '{\\footnotesize\\setlength{\\tabcolsep}{3pt}\\emergencystretch=1.5em%'))
          out:insert(cleaned)
          out:insert(pandoc.RawBlock('latex', '}'))
        elseif ncols >= 5 or (ncols == 4 and max_row_chars > 120) then
          out:insert(pandoc.RawBlock('latex', '{\\small\\setlength{\\tabcolsep}{4.5pt}\\emergencystretch=1.2em%'))
          out:insert(cleaned)
          out:insert(pandoc.RawBlock('latex', '}'))
        else
          out:insert(cleaned)
        end
      else
        out:insert(cleaned)
      end
    else
      out:insert(blk)
    end
  end

  return out
end
