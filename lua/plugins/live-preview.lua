-- Browser-Vorschau für Markdown/HTML/AsciiDoc/SVG, Markdown aktualisiert schon beim Tippen
require("livepreview.config").set({
  picker = "telescope",
})

vim.keymap.set("n", "<leader>mp", function()
  if require("livepreview").is_running() then
    vim.cmd("LivePreview close")
  else
    vim.cmd("LivePreview start")
  end
end, { desc = "Markdown: Live-Preview an/aus" })
vim.keymap.set("n", "<F5>", "<leader>mp", { remap = true, desc = "Markdown: Live-Preview an/aus" })
