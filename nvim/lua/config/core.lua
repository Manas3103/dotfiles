-- 🚀 Performance tweaks for LPC / remote systems

-- Disable unused providers
vim.g.loaded_python3_provider = 0
vim.g.loaded_node_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_perl_provider = 0

-- Disable netrw (file explorer)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Move swap/undo/shada to local tmp (VERY IMPORTANT on NFS like LPC)
vim.opt.directory = "/tmp/nvim/swap//"
vim.opt.undodir = "/tmp/nvim/undo//"
vim.opt.backupdir = "/tmp/nvim/backup//"
vim.opt.viewdir = "/tmp/nvim/view//"

-- Reduce shada size
vim.opt.shada = "!,'100,<50,s10,h"

-- Line numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- Tabs
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.smartindent = true

-- Search
vim.opt.hlsearch = true
vim.opt.incsearch = true
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- UI
vim.opt.scrolloff = 5
vim.opt.cursorline = true
vim.opt.termguicolors = true

-- Mouse + clipboard
if vim.env.SSH_CONNECTION then
    vim.opt.mouse = ""
else
    vim.opt.mouse = "a"
    vim.opt.clipboard = "unnamedplus"
end
