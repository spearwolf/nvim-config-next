-- snacks.nvim — nur ausgewählte Module, der Rest (picker, notifier, explorer, …) bleibt aus:
-- Telescope, noice und neo-tree haben diese Jobs schon.
require("snacks").setup({
  -- Startbildschirm. Die Default-Section "startup" setzt lazy.nvim voraus, daher eigene Sections.
  dashboard = {
    enabled = true,
    preset = {
      keys = {
        { icon = " ", key = "f", desc = "Datei suchen", action = ":Telescope find_files" },
        { icon = " ", key = "g", desc = "Text suchen", action = ":Telescope live_grep" },
        { icon = " ", key = "r", desc = "Zuletzt geöffnet", action = ":Telescope oldfiles" },
        { icon = " ", key = "n", desc = "Neue Datei", action = ":ene | startinsert" },
        { icon = " ", key = "l", desc = "Lazygit", action = ":lua Snacks.lazygit()" },
        {
          icon = " ",
          key = "c",
          desc = "Config",
          action = ":lua require('telescope.builtin').find_files({ cwd = vim.fn.stdpath('config') })",
        },
        { icon = " ", key = "q", desc = "Beenden", action = ":qa" },
      },
    },
    sections = {
      { section = "header" },
      { section = "keys", gap = 1, padding = 1 },
      { icon = " ", title = "Zuletzt hier", section = "recent_files", cwd = true, limit = 5, indent = 2, padding = 1 },
      { icon = " ", title = "Projekte", section = "projects", limit = 5, indent = 2, padding = 1 },
    },
  },

  -- Bilder direkt im Buffer (Markdown, Bilddateien, neo-tree-Preview). Geht nur in Terminals
  -- mit Kitty-Grafikprotokoll (Ghostty, Kitty, WezTerm) — in Neovide schaltet es sich selbst ab.
  -- Formate jenseits von PNG konvertiert ImageMagick (`magick`).
  image = { enabled = true },

  -- Einrückungslinien mit hervorgehobenem Scope. Ohne Animation: die baut den Scope sonst bei
  -- jedem Wechsel bis zu 500 ms lang auf, und das fühlt sich wie Eingabe-Lag an.
  indent = { enabled = true, animate = { enabled = false } },
})

local map = vim.keymap.set
map("n", "<leader>z", function()
  Snacks.zen()
end, { desc = "Zen-Modus" })
map("n", "<leader>Z", function()
  Snacks.zen.zoom()
end, { desc = "Fenster zoomen" })
map("n", "<leader>gg", function()
  Snacks.lazygit()
end, { desc = "Lazygit" })
map("n", "<leader>gl", function()
  Snacks.lazygit.log_file()
end, { desc = "Lazygit: Log der Datei" })

-- Dimmt alles außerhalb des aktuellen Scopes
Snacks.toggle.dim():map("<leader>ud")
