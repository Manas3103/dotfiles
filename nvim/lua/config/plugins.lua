local fn = vim.fn

local install_path =
  fn.stdpath("data") ..
  "/site/autoload/plug.vim"

if fn.empty(fn.glob(install_path)) > 0 then
  print("Installing vim-plug...")

  fn.system({
    "curl",
    "-fLo",
    install_path,
    "--create-dirs",
    "https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim"
  })

  print("Restart Neovim and run :PlugInstall")
end

vim.cmd("runtime autoload/plug.vim")

vim.cmd([[
call plug#begin(stdpath('data') . '/plugged')

" Lightweight statusline (faster than airline)
Plug 'itchyny/lightline.vim'

" Theme
Plug 'sainnhe/sonokai'

" Auto pairs
Plug 'jiangmiao/auto-pairs'

" Markdown (load only for markdown files)
Plug 'preservim/vim-markdown', { 'for': 'markdown' }

" Undo tree (load only when used)
Plug 'mbbill/undotree', { 'on': 'UndotreeToggle' }

" Commenting
Plug 'tpope/vim-commentary'

" Indentation Line 
Plug 'Yggdroot/indentLine'

call plug#end()
]])
