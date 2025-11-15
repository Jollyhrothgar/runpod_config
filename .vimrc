" Minimal vim config extracted from personal dotfiles
" No plugins, no external dependencies - works everywhere

set nocompatible
filetype plugin indent on
syntax on

" Basic settings
set number
set relativenumber
set ruler
set hlsearch
set incsearch
set ignorecase
set smartcase
set backspace=indent,eol,start
set hidden
set mouse=a

" Use system clipboard if available
set clipboard=unnamedplus

" Indentation
set autoindent
set smartindent
set tabstop=4
set shiftwidth=4
set expandtab

" Color
set t_Co=256
try
    colorscheme desert
catch
    colorscheme default
endtry

" Leader key
let mapleader = "\\"

" Buffer navigation (from my nvim config)
nnoremap \] :bn<CR>
nnoremap \[ :bp<CR>
nnoremap gb :ls<CR>:buffer<Space>

" Toggle search highlight
nnoremap <Leader>l :set hlsearch!<CR>

" Toggle line numbers
nnoremap <Leader>n :set number! relativenumber!<CR>

" Paste mode toggle
set pastetoggle=<F2>

" When 'dd'ing blank lines, don't yank them
function! DDWrapper()
  if getline('.') =~ '^\s*$'
    normal! "_dd
  else
    normal! dd
  endif
endfunction
nnoremap <silent> dd :call DDWrapper()<CR>

" Better wrapped line navigation
nnoremap j gj
nnoremap k gk
