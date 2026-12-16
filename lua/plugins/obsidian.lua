require("obsidian").setup({
  legacy_commands = false,
  workspaces = {
    { name = "work", path = "~/work" },
  },
  picker = { name = "telescope.nvim" },
  -- das Rendering übernimmt render-markdown.nvim; zwei Plugins mit Conceal-Extmarks
  -- auf denselben Zeilen überschreiben sich gegenseitig
  ui = { enabled = false },
})

-- Im Vault liefert obsidian-ls Links, Referenzen, Rename und Completion; marksman würde
-- alles doppelt anbieten. Er zieht sich daher aus Buffern zurück, an denen obsidian-ls hängt,
-- egal in welcher Reihenfolge die beiden Server ankommen.
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    local clients = vim.lsp.get_clients({ bufnr = ev.buf })
    local has_obsidian = vim.iter(clients):any(function(c)
      return c.name == "obsidian-ls"
    end)
    if not has_obsidian then
      return
    end
    for _, c in ipairs(clients) do
      if c.name == "marksman" then
        vim.schedule(function()
          vim.lsp.buf_detach_client(ev.buf, c.id)
        end)
      end
    end
  end,
})
