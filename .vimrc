" Install vim-plug if not found
if empty(glob('~/.vim/autoload/plug.vim'))
  silent !curl -fLo ~/.vim/autoload/plug.vim --create-dirs
    \ https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
endif

" Run PlugInstall if there are missing plugins
autocmd VimEnter * if len(filter(values(g:plugs), '!isdirectory(v:val.dir)'))
  \| PlugInstall --sync | source $MYVIMRC
\| endif

call plug#begin()
    Plug 'ap/vim-css-color'
    Plug 'editorconfig/editorconfig-vim'
    Plug 'tpope/vim-commentary'
    Plug 'Yggdroot/indentLine'
call plug#end()

let g:indentLine_char='⦙'
let g:vim_json_conceal=0
let g:markdown_syntax_conceal=0

set modeline
set softtabstop=4
set shiftwidth=4
set mouse=a
set number relativenumber
if has('mac')
    set clipboard=unnamed
else
    set clipboard=unnamedplus
endif
set bg=light
set t_Co=256
set viminfo=!,'100,<50,s10,h

syntax on
filetype plugin on

" Enable autocompletion:
set wildmode=longest,list,full

" Disable autocommenting on new line
autocmd FileType * setlocal formatoptions-=c formatoptions-=r
\ formatoptions-=o

" yaml settings
autocmd FileType yaml setlocal sts=2 sw=2 expandtab

" json settings
autocmd FileType json setlocal sts=2 sw=2 expandtab
