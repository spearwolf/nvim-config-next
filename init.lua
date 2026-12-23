-- my personal neovim v0.12+ config
-- created by spearwolf, may'26

-- recommended setup (outside of neovim, inside your terminal):
-- $ npm i -g tree-sitter-cli

vim.g.mapleader = ","
vim.g.maplocalleader = ","

vim.cmd([[
  source $HOME/.config/nvim/common.vim
]])

vim.opt.compatible = false
vim.opt.laststatus = 3
vim.opt.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"
vim.opt.termguicolors = true
vim.opt.timeoutlen = vim.g.vscode and 1000 or 500

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
  -- Pfad anpassen (Unterordner inklusive)
  pattern = vim.fn.expand("~") .. "/.bashrc.d/*",
  callback = function()
    vim.bo.filetype = "bash" -- Ziel-Filetype hier eintragen
  end,
})

if not vim.g.vscode then
  -- Kein Plugin bringt Remote-Plugins (rplugin/) mit, die Provider-Hosts braucht niemand
  vim.g.loaded_node_provider = 0
  vim.g.loaded_perl_provider = 0
  vim.g.loaded_python3_provider = 0
  vim.g.loaded_ruby_provider = 0

  -- Nach einem Plugin-Update müssen die Treesitter-Parser zur Query-Version passen.
  -- Muss vor vim.pack.add() registriert sein, sonst verpasst es das Event.
  -- wait() statt :TSUpdate: das läuft asynchron und stirbt halbfertig, wenn Neovim gleich danach beendet wird.
  vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(ev)
      if ev.data.spec.name == "nvim-treesitter" and ev.data.kind == "update" then
        if not ev.data.active then
          vim.cmd.packadd("nvim-treesitter")
        end
        require("nvim-treesitter").update(nil, { summary = true }):wait(300000)
      end
    end,
  })

  -- Die Vim-Query von rainbow-delimiters verlangt den Node "dictionnary"; die Grammatik hat den Tippfehler
  -- inzwischen korrigiert. Ein Query-Name, den es nicht gibt, schaltet Vimscript ab; "blacklist" reicht nicht,
  -- die Query wird für eingebettetes Vimscript (vim.cmd in Lua) trotzdem geladen.
  -- Kann weg, sobald das Plugin nachzieht.
  vim.g.rainbow_delimiters = { query = { vim = "disabled" } }

  vim.pack.add({
    "https://github.com/nvim-treesitter/nvim-treesitter",
    "https://github.com/nvim-treesitter/nvim-treesitter-context",
    "https://github.com/HiPhish/rainbow-delimiters.nvim",
    "https://github.com/mason-org/mason.nvim",
    "https://github.com/neovim/nvim-lspconfig",
    "https://github.com/mason-org/mason-lspconfig.nvim",
    "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
    "https://github.com/vague-theme/vague.nvim",
    "https://github.com/folke/tokyonight.nvim",
    "https://github.com/rebelot/kanagawa.nvim",
    "https://github.com/stevearc/aerial.nvim",
    "https://github.com/Saghen/blink.lib",
    { src = "https://github.com/Saghen/blink.cmp", version = vim.version.range("*") },
    "https://github.com/nvim-tree/nvim-web-devicons",
    "https://github.com/nvim-lualine/lualine.nvim",
    "https://github.com/akinsho/bufferline.nvim",
    "https://github.com/RRethy/vim-illuminate",
    "https://github.com/folke/which-key.nvim",
    "https://github.com/nvim-lua/plenary.nvim",
    "https://github.com/nvim-telescope/telescope.nvim",
    "https://github.com/MunifTanjim/nui.nvim",
    "https://github.com/nvim-neo-tree/neo-tree.nvim",
    "https://github.com/MeanderingProgrammer/render-markdown.nvim",
    "https://github.com/brianhuster/live-preview.nvim",
    "https://github.com/github/copilot.vim",
    "https://github.com/lewis6991/gitsigns.nvim",
    "https://github.com/stevearc/conform.nvim",
    "https://github.com/lewis6991/satellite.nvim",
    "https://github.com/folke/trouble.nvim",
    "https://github.com/folke/lazydev.nvim",
    "https://github.com/RaafatTurki/corn.nvim",
    "https://github.com/folke/noice.nvim",
    "https://github.com/coder/claudecode.nvim",
    "https://github.com/folke/snacks.nvim",
    "https://github.com/Bekaboo/dropbar.nvim",
    "https://github.com/sphamba/smear-cursor.nvim",
    { src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
    "https://github.com/navarasu/onedark.nvim",
    "https://github.com/EdenEast/nightfox.nvim",
    "https://github.com/scottmckendry/cyberdream.nvim",
    "https://github.com/maxmx03/fluoromachine.nvim",
    "https://github.com/0x-ximon/acario.nvim",
    "https://github.com/jonestristand/dune.nvim",
    "https://github.com/cocopon/iceberg.vim",
    { src = "https://github.com/rose-pine/neovim", name = "rose-pine" },
  })

  require("onedark").setup({
    -- style = "cool",
    style = "deep",
    -- style = "darker",
    -- style = "warmer",
  })

  require("fluoromachine").setup({
    theme = "fluoromachine",
    -- theme = "retrowave",
    -- theme = "delta",
    -- transparent = true,
    transparent = false,
  })

  require("cyberdream").setup({
    variant = "light",
    transparent = false,
    saturation = 0.8,
    italic_comments = false,
    hide_fillchars = false,
    terminal_colors = true,
    cache = false,
  })

  local function get_hostname()
    local name = vim.uv.os_gethostname() or "localhost"
    return name:match("^([^.]+)")
  end

  -- Neovide-Eyecandy für alle Hosts; eine Host-Datei darf es danach überschreiben
  if vim.g.neovide then
    vim.g.neovide_cursor_vfx_mode = "railgun" -- "pixiedust", "torpedo", "sonicboom", "ripple", "wireframe"
    vim.g.neovide_floating_corner_radius = 0.3
  end

  local ok, _ = pcall(require, "hosts." .. get_hostname())
  if not ok then
    if vim.g.neovide then
      vim.cmd([[
      set guifont=JetBrainsMono_Nerd_Font,Noto_Color_Emoji:h11
      let g:neovide_opacity = 0.95
      set signcolumn=yes
      set number
    ]])
      -- vim.cmd.colorscheme("kanagawa")
      -- vim.cmd.colorscheme('kanagawa-dragon')
      -- vim.cmd.colorscheme('kanagawa-lotus')
      -- vim.cmd.colorscheme("kanagawa-wave")
      -- vim.cmd.colorscheme("tokyonight")
      -- vim.cmd.colorscheme("tokyonight-storm")
      -- vim.cmd.colorscheme("vague")
      -- vim.cmd.colorscheme("catppuccin")
      -- vim.cmd.colorscheme("catppuccin-latte")
      -- vim.cmd.colorscheme("catppuccin-frappe")
      -- vim.cmd.colorscheme("dune-atreides")
      -- vim.cmd.colorscheme("dune-tleilaxu")
      -- vim.cmd.colorscheme("rose-pine")
      require("onedark").load()

      vim.g.neovide_input_ime = false
    else
      vim.cmd([[
      set signcolumn=yes
    ]])
      -- vim.cmd.colorscheme("tokyonight")
      -- vim.cmd.colorscheme('tokyonight-day')
      -- vim.cmd.colorscheme('tokyonight-moon')
      -- vim.cmd.colorscheme("tokyonight-night")
      -- vim.cmd.colorscheme('tokyonight-storm')
      -- vim.cmd.colorscheme("catppuccin-latte")
      -- vim.cmd.colorscheme("dayfox")
      -- vim.cmd.colorscheme("dawnfox")
      -- vim.cmd.colorscheme("cyberdream")
      vim.cmd.colorscheme("vague")
      -- vim.cmd.colorscheme("cyberdream")
      -- vim.cmd.colorscheme("acario_dark")
      -- vim.cmd.colorscheme("acario_light")
      -- vim.cmd.colorscheme("dune-harkonnen")
      -- vim.cmd.colorscheme("dune-tleilaxu")
      -- vim.cmd.colorscheme("fluoromachine")
      -- vim.cmd.colorscheme("fluoromachine")
      -- vim.cmd.colorscheme("kanagawa")
      -- vim.cmd.colorscheme("cyberdream-muted")
      -- vim.cmd.colorscheme("kanagawa-dragon")
      -- require("onedark").load()
      -- vim.cmd.colorscheme("tokyonight-storm")
    end
  end

  require("config.lsp")
  require("plugins.treesitter")
  require("plugins.treesitter-context")
  require("plugins.snacks")
  require("plugins.dropbar")
  require("plugins.smear-cursor")
  require("plugins.aerial")
  require("plugins.blink")
  require("plugins.lualine")
  require("bufferline").setup()
  require("illuminate").configure()
  require("telescope").setup({})
  require("plugins.neo-tree")
  require("plugins.render-markdown")
  require("plugins.live-preview")
  require("gitsigns").setup()
  require("plugins.conform")
  require("satellite").setup()
  require("plugins.trouble")
  require("plugins.lazydev")
  require("plugins.corn")
  require("plugins.noice")
  require("plugins.claudecode")

  -- 'scrolloff' gilt auch über das Dateiende hinaus: unten bleiben so viele Leerzeilen sichtbar.
  -- 'scrolloffpad' kann das nicht: es zentriert den Cursor, und die Ansicht springt um ein halbes Fenster.
  vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
    callback = function()
      local height, cursor = vim.fn.winheight(0), vim.fn.line(".")
      local scrolloff = math.min(vim.o.scrolloff, math.floor((height - 1) / 2))
      local missing = scrolloff - (vim.fn.line("$") - cursor)
      if vim.bo.buftype ~= "" or missing <= 0 then
        return
      end
      local first = vim.fn.line("w0")
      local top = first
      while top < cursor and vim.api.nvim_win_text_height(0, { start_row = top - 1 }).all + missing > height do
        top = top + 1
      end
      if top > first then
        vim.fn.winrestview({ topline = top })
      end
    end,
  })

  -- === key === ========================================== === --

  -- Move Lines
  vim.keymap.set("n", "<A-j>", "<cmd>m .+1<cr>==", { desc = "Move Down" })
  vim.keymap.set("n", "<A-k>", "<cmd>m .-2<cr>==", { desc = "Move Up" })
  vim.keymap.set("i", "<A-j>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move Down" })
  vim.keymap.set("i", "<A-k>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move Up" })
  vim.keymap.set("v", "<A-j>", ":m '>+1<cr>gv=gv", { desc = "Move Down" })
  vim.keymap.set("v", "<A-k>", ":m '<-2<cr>gv=gv", { desc = "Move Up" })

  vim.cmd([[
    " Copy'n'Paste
    nmap <silent> <C-S-c> "+y
    vmap <silent> <C-S-c> "+y
    map <silent> <C-S-v> "+p
    imap <silent> <C-S-v> <Esc>"+pa

    " Copy to clipboard
    vnoremap <leader>y "+y
    nnoremap <leader>Y "+yg_
    nnoremap <leader>y "+y
    nnoremap <leader>yy "+yy

    " Paste from clipboard
    nnoremap <leader>p "+p
    nnoremap <leader>P "+P
    vnoremap <leader>p "+p
    vnoremap <leader>P "+P

    " Home + End
    nmap <silent> <Home> gg
    nmap <silent> <End> G

    " Tabs
    nnoremap <M-S-t> <cmd>tabnew<cr>
    map <silent> <M-S-w> <Esc>:tabclose<cr>
    map <silent> <M-S-Left> <Esc>:tabprevious<cr>
    map <silent> <M-S-Right> <Esc>:tabnext<cr>

    nnoremap <C-p> <cmd>Telescope find_files<cr>
    nnoremap <C-S-p> <cmd>Telescope aerial<cr>
    "nnoremap <M-S-p> <cmd>Telescope buffers<cr>
    nnoremap <C-Tab> <cmd>Telescope buffers<cr>
  ]])

  vim.keymap.set("n", "<F3>", "<cmd>Neotree toggle right<cr>")
  vim.keymap.set("n", "<F4>", "<cmd>Trouble toggle diagnostics<cr>")

  local builtin = require("telescope.builtin")
  vim.keymap.set("n", "<leader>f", builtin.live_grep, { desc = "live grep" })
  vim.keymap.set("n", "<leader>?", builtin.help_tags, { desc = "help tags" })
  vim.keymap.set("n", "<leader>cs", function()
    builtin.colorscheme({ enable_preview = true, ignore_builtins = true })
  end, { desc = "Colorscheme mit Live-Preview" })

  vim.keymap.set("n", "<C-S-i>", function()
    require("conform").format({ async = true, lsp_format = "fallback" })
  end, { desc = "Format buffer" })

  -- Inkrementieren (Auswahl erweitern) im Visual/Select-Modus
  vim.keymap.set("x", "<C-Up>", function()
    require("vim.treesitter._select").select_parent(vim.v.count1)
  end, { desc = "Textobjekt inkrementieren" })

  -- Optional: Dekrementieren (Auswahl verkleinern) mit Alt + Pfeiltaste runter
  vim.keymap.set("x", "<C-Down>", function()
    require("vim.treesitter._select").select_child(vim.v.count1)
  end, { desc = "Textobjekt dekrementieren" })

  -- Mappt M-Enter im Visual Mode, um die 'ai' Selektion auszuführen
  vim.keymap.set("x", "<M-CR>", "ai", { remap = true, desc = "Wähle das gesamte Textobjekt (ai)" })

  -- Comment Toggle (Ctrl-/, im Terminal oft als <C-_> gesendet)
  vim.keymap.set("n", "<C-/>", "gcc", { remap = true, desc = "Toggle comment line" })
  vim.keymap.set("n", "<C-_>", "gcc", { remap = true, desc = "Toggle comment line" })
  vim.keymap.set("v", "<C-/>", "gc", { remap = true, desc = "Toggle comment selection" })
  vim.keymap.set("v", "<C-_>", "gc", { remap = true, desc = "Toggle comment selection" })

  require("which-key")

  -- === -------------------------------------------------- === --
end -- not vscode
