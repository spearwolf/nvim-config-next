-- Klickbare Breadcrumbs (Pfad › Klasse › Methode) in der Winbar, Daten aus LSP und Treesitter
require("dropbar").setup({})

local dropbar_api = require("dropbar.api")
vim.keymap.set("n", "<leader>;", dropbar_api.pick, { desc = "Dropbar: Symbol in der Winbar wählen" })
vim.keymap.set("n", "[;", dropbar_api.goto_context_start, { desc = "Dropbar: Anfang des Kontexts" })
vim.keymap.set("n", "];", dropbar_api.select_next_context, { desc = "Dropbar: nächster Kontext" })
