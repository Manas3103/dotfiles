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
