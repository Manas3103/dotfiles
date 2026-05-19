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

Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'

Plug 'sainnhe/sonokai'

Plug 'jiangmiao/auto-pairs'

Plug 'preservim/vim-markdown'

Plug 'mbbill/undotree'

Plug 'tpope/vim-commentary'

Plug 'Yggdroot/indentLine'

call plug#end()
]])
