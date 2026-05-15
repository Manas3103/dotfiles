vim.g.sonokai_style = "andromeda"
vim.g.sonokai_better_performance = 1

vim.opt.background = "dark"

vim.cmd("colorscheme sonokai")

vim.g.airline_theme = "sonokai"

vim.cmd([[
highlight CursorLine guibg=#3b4261
highlight CursorLineNr guifg=#00ffff gui=bold
highlight LineNr guifg=#ff79c6
highlight Comment guifg=#50fa7b gui=italic
]])

vim.g.indentLine_char = "│"

vim.cmd([[
highlight IndentLine guifg=#3b4261
]])
