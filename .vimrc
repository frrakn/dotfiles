set nocompatible
filetype plugin indent on

set tabstop=4
set shiftwidth=4
set nu
syntax on
colo elflord
set smartindent
set autoindent
set cindent
set ruler
set title
set list
set listchars=tab:▸\ ,trail:X
set backspace=indent,eol,start
au BufEnter *.html set indentexpr=|set cindent

" Persistent undo
set undodir=~/.vim/undodir
set undofile
set undolevels=1000 " maximum number of changes that can be undone
set undoreload=10000 " maximum number lines to save for undo on a buffer reload

" Moving swp files
set backupdir=~/.vim/backup//
set directory=~/.vim/temp//
