" ===========================================================================
" Plugins (vim-plug)
" ===========================================================================

call plug#begin('~/.vim/plugged')

Plug 'preservim/nerdtree'
Plug 'godlygeek/tabular'
Plug 'preservim/vim-markdown'

call plug#end()

" Auto-install missing plugins on startup
autocmd VimEnter * if len(filter(values(g:plugs), '!isdirectory(v:val.dir)'))
  \| PlugInstall --sync | source $MYVIMRC
\| endif

" ===========================================================================
" General
" ===========================================================================

set number
set cursorline
syntax on
filetype on
filetype indent on
set tabstop=4

" ===========================================================================
" NERDTree
" ===========================================================================

let g:NERDTreeFileLines = 1
autocmd StdinReadPre * let s:std_in=1
autocmd BufEnter * if winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | quit | endif
