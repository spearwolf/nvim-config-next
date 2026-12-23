-- Das Plugin setzt Signs nur für Headlines und Code, Callouts bekommen ihres hier
local callout_signs = { note = "📝", tip = "💡", important = "📣", warning = "🔥", caution = "💀" }
local quote_query = vim.treesitter.query.parse("markdown", "(block_quote) @quote")

local function callout_marks(ctx)
  local marks = {}
  for _, node in quote_query:iter_captures(ctx.root, ctx.buf) do
    local row, col = node:start()
    local line = vim.api.nvim_buf_get_lines(ctx.buf, row, row + 1, false)[1] or ""
    local kind = line:sub(col + 1):match("^>%s*%[!(%a+)%]")
    local sign = kind and callout_signs[kind:lower()]
    if sign then
      -- conceal = false: das Sign bleibt stehen, auch wenn der Cursor auf der Zeile ist
      marks[#marks + 1] = { conceal = false, start_row = row, start_col = 0, opts = { sign_text = sign } }
    end
  end
  return marks
end

require("render-markdown").setup({
  heading = {
    -- keine farbigen Balken über die ganze Zeilenbreite; Vordergrundfarbe + Sign reichen
    backgrounds = {},
    -- die '#'s verschwinden ersatzlos, nur ein Leerzeichen bleibt als Einzug —
    -- inline, weil overlay je nach Ebene unterschiedlich weit einrücken würde
    icons = { " " },
    position = "inline",
    -- sign_text erlaubt max. 2 Zellen — das Emoji füllt sie allein, daher ohne Leerzeichen
    -- eins pro Ebene, H1 bis H6
    signs = { "📕", "📗", "📘", "📙", "📓", "📑" },
    -- Setext-Headlines bleiben ungerendert: das Plugin versteckt ihre Strichzeile per conceal_lines
    -- (ohne Option dagegen), und das Layout spränge, sobald der Cursor sie trifft
    setext = false,
  },
  -- weder latex-Parser noch utftex/latex2text installiert
  latex = { enabled = false },
  code = {
    -- die ```-Zeilen bleiben immer stehen; ausgeblendet würde das Layout springen, sobald der Cursor sie trifft
    border = "none",
    conceal_delimiters = false,
  },
  pipe_table = {
    -- oberer und unterer Rand wären virtuelle Zeilen; im Editor soll nur stehen, was in der Datei steht
    border_enabled = false,
    -- breite Tabellen laufen nach rechts raus, statt Zellen in virtuelle Zeilen umzubrechen
    wrap = false,
  },
  custom_handlers = {
    markdown = { extends = true, parse = callout_marks },
  },
})

-- Textdateien umbrechen statt horizontal scrollen (global gilt nowrap, siehe common.vim); Markdown bewusst nicht
vim.api.nvim_create_autocmd("FileType", {
  pattern = "text",
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.breakindent = true
  end,
})
