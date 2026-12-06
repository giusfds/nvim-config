-- Neovim com cara e atalhos de VS Code. Cola de atalhos: ~/.config/nvim/README.md
vim.g.mapleader = " "
local o = vim.opt
o.number = true; o.mouse = "a"; o.clipboard = "unnamedplus"
o.tabstop = 2; o.shiftwidth = 2; o.expandtab = true; o.smartindent = true
o.ignorecase = true; o.smartcase = true; o.termguicolors = true; o.signcolumn = "yes"
o.cursorline = true; o.scrolloff = 6; o.undofile = true; o.splitright = true; o.splitbelow = true
o.wrap = false; o.updatetime = 250

-- lazy.nvim (gerenciador de plugins)
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({ "git", "clone", "--filter=blob:none", "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  { "Mofiqul/vscode.nvim", priority = 1000, config = function() require("vscode").setup({}); vim.cmd.colorscheme("vscode") end },
  { "nvim-tree/nvim-tree.lua", dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = { view = { width = 32 }, renderer = { group_empty = true }, update_focused_file = { enable = true } } },
  { "akinsho/bufferline.nvim", dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = { options = { offsets = { { filetype = "NvimTree", text = "Explorer" } }, close_command = "bdelete %d" } } },
  { "nvim-lualine/lualine.nvim", opts = { options = { theme = "vscode" } } },
  { "nvim-telescope/telescope.nvim", dependencies = { "nvim-lua/plenary.nvim" } },
  { "lewis6991/gitsigns.nvim", opts = {} },
  { "folke/which-key.nvim", opts = {} },
  { "windwp/nvim-autopairs", opts = {} },
  { "akinsho/toggleterm.nvim", opts = { direction = "horizontal", size = 14 } },
  -- branch main (nova): sem nvim-treesitter.configs; precisa do `tree-sitter` (brew install tree-sitter-cli)
  { "nvim-treesitter/nvim-treesitter", branch = "main", lazy = false, build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").install({ "lua", "vim", "vimdoc", "bash", "json", "yaml", "markdown",
        "javascript", "typescript", "tsx", "html", "css", "python" })
      vim.api.nvim_create_autocmd("FileType", { callback = function(a) pcall(vim.treesitter.start, a.buf) end })
    end },
  -- LSP: autocomplete, ir para definicao, erros. :Mason instala mais linguagens.
  { "mason-org/mason.nvim", opts = {} },
  { "mason-org/mason-lspconfig.nvim", dependencies = { "neovim/nvim-lspconfig" },
    opts = { ensure_installed = { "ts_ls", "pyright", "lua_ls" } } },
  { "saghen/blink.cmp", version = "1.*", opts = { keymap = { preset = "super-tab" } } },
}, { checker = { enabled = false } })

local map = vim.keymap.set
local tb = function() return require("telescope.builtin") end
-- Atalhos estilo VS Code (Ctrl no lugar de Cmd, que o herdr usa)
map({ "n", "i", "v" }, "<C-s>", "<Esc><cmd>w<cr>", { desc = "Salvar" })
map("n", "<C-b>", "<cmd>NvimTreeToggle<cr>", { desc = "Explorer" })
-- Option+←/→: o herdr manda Esc b / Esc f (Alt+B/F), então mapeia os dois jeitos
for _, k in ipairs({ "<M-b>", "<M-Left>" }) do
  map({ "n", "i", "v" }, k, "<Esc><cmd>NvimTreeFocus<cr>", { desc = "Ir para a lista de arquivos" })
end
for _, k in ipairs({ "<M-f>", "<M-Right>" }) do
  map("n", k, "<cmd>wincmd p<cr>", { desc = "Voltar ao arquivo" })
end
map("n", "<C-p>", function() tb().find_files() end, { desc = "Abrir arquivo" })
map("n", "<C-f>", function() tb().current_buffer_fuzzy_find() end, { desc = "Buscar no arquivo" })
map("n", "<leader>f", function() tb().live_grep() end, { desc = "Buscar no projeto" })
map("n", "<leader>p", function() tb().commands() end, { desc = "Paleta de comandos" })
map({ "n", "t" }, "<C-j>", "<cmd>ToggleTerm<cr>", { desc = "Terminal" })
map("n", "<M-w>", "<cmd>bdelete<cr>", { desc = "Fechar aba (Option+W)" })
map("n", "<Tab>", "<cmd>BufferLineCycleNext<cr>", { desc = "Proxima aba" })
map("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<cr>", { desc = "Aba anterior" })
map({ "n", "v" }, "<C-z>", "<cmd>undo<cr>"); map("i", "<C-z>", "<C-o>u")
map("n", "<C-a>", "ggVG", { desc = "Selecionar tudo" })
map("n", "<C-/>", "gcc", { remap = true }); map("n", "<C-_>", "gcc", { remap = true })
map("v", "<C-/>", "gc", { remap = true }); map("v", "<C-_>", "gc", { remap = true })
map("v", "<Tab>", ">gv"); map("v", "<S-Tab>", "<gv")
map("n", "<A-Up>", "<cmd>m .-2<cr>=="); map("n", "<A-Down>", "<cmd>m .+1<cr>==")
map("n", "<F12>", vim.lsp.buf.definition, { desc = "Ir para definicao" })
map("n", "<F2>", vim.lsp.buf.rename, { desc = "Renomear simbolo" })
map("n", "<leader>.", vim.lsp.buf.code_action, { desc = "Quick fix" })
map("n", "<Esc>", "<cmd>nohlsearch<cr>")
