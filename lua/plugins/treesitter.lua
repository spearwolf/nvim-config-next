-- nvim-treesitter (main-Branch) liefert nur noch Parser und Queries; Highlighting,
-- Folding und Selektion macht Neovim selbst. Braucht tree-sitter-cli (nicht per npm) und cc.
-- Mitgeliefert sind nur c, lua, markdown, vim, vimdoc & Co. — der Rest kommt hierher.
local languages = {
  "bash",
  "css",
  "diff",
  "dockerfile",
  "git_rebase",
  "gitcommit",
  "glsl",
  "go",
  "gomod",
  "gosum",
  "html",
  "javascript",
  "jsdoc",
  "json",
  "lua",
  "luadoc",
  "markdown",
  "markdown_inline",
  "python",
  "query",
  "regex",
  "rust",
  "toml",
  "tsx",
  "typescript",
  "vim",
  "vimdoc",
  "wgsl",
  "yaml",
}

-- No-op für bereits installierte Parser, läuft asynchron im Hintergrund
require("nvim-treesitter").install(languages)

-- Neovim startet Treesitter-Highlighting von sich aus nur für eine Handvoll Filetypes.
-- Hier für jeden Buffer, für dessen Sprache ein Parser da ist.
vim.api.nvim_create_autocmd("FileType", {
  callback = function(args)
    local lang = vim.treesitter.language.get_lang(args.match)
    if lang and vim.treesitter.language.add(lang) then
      pcall(vim.treesitter.start, args.buf, lang)
    end
  end,
})
