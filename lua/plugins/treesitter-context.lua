-- Klebt die umschließende Funktion/Klasse oben ans Fenster, solange der Rumpf läuft
require("treesitter-context").setup({
  max_lines = 4,
  multiline_threshold = 2,
  trim_scope = "outer",
})

-- nicht "[c" wie im README: das springt im Diff-Modus zum vorigen Hunk (claudecode-Diffs!)
vim.keymap.set("n", "[x", function()
  require("treesitter-context").go_to_context(vim.v.count1)
end, { silent = true, desc = "Zum Anfang des Kontexts springen" })
