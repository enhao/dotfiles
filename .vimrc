" ~/.vimrc

" ------------------------------------------------------------
" vim-plug bootstrap
" ------------------------------------------------------------

let s:plug = expand('~/.vim/autoload/plug.vim')

if !filereadable(s:plug)
  if !executable('curl')
    echoerr 'curl is required to install vim-plug'
    finish
  endif

  silent execute '!curl -fLo ' . shellescape(s:plug) . ' --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
  autocmd VimEnter * PlugInstall
endif


" ------------------------------------------------------------
" Plugins
" ------------------------------------------------------------

call plug#begin(expand('~/.vim/plugged'))

" Fast file/content search
Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'

" Vim internal file tree
Plug 'preservim/nerdtree'

" Source outline / symbol sidebar
Plug 'preservim/tagbar'

" Comment helper
Plug 'tpope/vim-commentary'

" Color
Plug 'tomasr/molokai'

call plug#end()


" ------------------------------------------------------------
" Basic setup
" ------------------------------------------------------------

filetype plugin indent on
syntax on

set encoding=utf-8
set fileencoding=utf-8
set fileencodings=utf-8
set fileformats=unix,dos,mac

set nocompatible
set backspace=indent,eol,start
set hidden
set autoread
set ttyfast

let mapleader=','

set tabstop=4
set softtabstop=0
set shiftwidth=4
set expandtab

set hlsearch
set incsearch
set ignorecase
set smartcase

set ruler
set number
set scrolloff=3
set laststatus=2
set title
set titleold="Terminal"
set titlestring=%F

set splitright
set splitbelow

set wildmode=list:longest,list:full
set wildignore+=*.o,*.obj,.git,*.rbc,*.pyc,__pycache__
set wildignore+=*/tmp/*,*.so,*.swp,*.zip,*.db,*.sqlite,node_modules,target,dist

set noerrorbells visualbell t_vb=

silent! colorscheme molokai

set statusline=%F%m%r%h%w%=(%{&ff}/%Y)\ (line\ %l\/%L,\ col\ %c)\


" ------------------------------------------------------------
" Command abbreviations
" ------------------------------------------------------------

cnoreabbrev W! w!
cnoreabbrev Q! q!
cnoreabbrev Qall! qall!
cnoreabbrev Wq wq
cnoreabbrev Wa wa
cnoreabbrev wQ wq
cnoreabbrev WQ wq
cnoreabbrev W w
cnoreabbrev Q q
cnoreabbrev Qall qall


" ------------------------------------------------------------
" Commands
" ------------------------------------------------------------

command! FixWhitespace :%s/\s\+$//e


" ------------------------------------------------------------
" Search behavior
" ------------------------------------------------------------

nnoremap n nzzzv
nnoremap N Nzzzv
nnoremap <silent> <leader><space> :noh<CR>


" ------------------------------------------------------------
" Split / window / buffer workflow
" ------------------------------------------------------------

nnoremap <Leader>h :<C-u>split<CR>
nnoremap <Leader>v :<C-u>vsplit<CR>

nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l
nnoremap <C-h> <C-w>h

nnoremap <leader>z :bp<CR>
nnoremap <leader>q :bp<CR>
nnoremap <leader>x :bn<CR>
nnoremap <leader>w :bn<CR>
nnoremap <leader>c :bd<CR>

nnoremap <Tab> gt
nnoremap <S-Tab> gT
nnoremap <silent> <S-t> :tabnew<CR>


" ------------------------------------------------------------
" Current file / directory helpers
" ------------------------------------------------------------

nnoremap <leader>. :lcd %:p:h<CR>
nnoremap <Leader>e :e <C-R>=expand("%:p:h") . "/" <CR>
nnoremap <Leader>te :tabe <C-R>=expand("%:p:h") . "/" <CR>
cnoremap <C-P> <C-R>=expand("%:p:h") . "/" <CR>


" ------------------------------------------------------------
" NERDTree
" ------------------------------------------------------------

let NERDTreeShowHidden = 1
let NERDTreeMinimalUI = 1
let NERDTreeWinSize = 35
let NERDTreeQuitOnOpen = 0
let NERDTreeRespectWildIgnore = 1

nnoremap <silent> <F3> :NERDTreeToggle<CR>
nnoremap <silent> <leader>o :NERDTreeFind<CR>


" ------------------------------------------------------------
" fzf / rg bridge
" ------------------------------------------------------------

if executable('fd')
  let $FZF_DEFAULT_COMMAND = 'fd --type f --hidden --follow --exclude .git --exclude node_modules --exclude target --exclude dist'
elseif executable('fdfind')
  let $FZF_DEFAULT_COMMAND = 'fdfind --type f --hidden --follow --exclude .git --exclude node_modules --exclude target --exclude dist'
elseif executable('rg')
  let $FZF_DEFAULT_COMMAND = 'rg --files --hidden --follow --glob "!.git/*"'
endif

if executable('rg')
  set grepprg=rg\ --vimgrep
  set grepformat=%f:%l:%c:%m
endif

nnoremap <silent> <leader>f :Files<CR>
nnoremap <silent> <leader>b :Buffers<CR>
nnoremap <silent> <leader>r :Rg<CR>
nnoremap <silent> <leader>y :History:<CR>


" ------------------------------------------------------------
" Ctags / Tagbar
" ------------------------------------------------------------

set tags=./tags;,tags

if executable('ctags')
  let g:tagbar_ctags_bin = 'ctags'
endif

let g:tagbar_width = 40
let g:tagbar_autofocus = 1
let g:tagbar_sort = 0
let g:tagbar_compact = 1
let g:tagbar_show_linenumbers = 1

nnoremap <silent> <F4> :TagbarToggle<CR>


" ------------------------------------------------------------
" Visual mode editing habits
" ------------------------------------------------------------

" Keep selection after indent / unindent
vmap < <gv
vmap > >gv

" Move selected block
vnoremap J :m '>+1<CR>gv=gv
vnoremap K :m '<-2<CR>gv=gv

" Built-in visual mode case operations:
" u = lowercase
" U = uppercase
" ~ = toggle case


" ------------------------------------------------------------
" Clipboard
" ------------------------------------------------------------

if has('unnamedplus')
  set clipboard=unnamed,unnamedplus
endif

nnoremap YY "+y<CR>
nnoremap <leader>p "+gP<CR>
nnoremap XX "+x<CR>

if has('macunix')
  vmap <C-x> :!pbcopy<CR>
  vmap <C-c> :w !pbcopy<CR><CR>
endif


" ------------------------------------------------------------
" Filetype rules
" ------------------------------------------------------------

augroup vimrc-filetypes
  autocmd!
  autocmd FileType c setlocal tabstop=4 shiftwidth=4 expandtab
  autocmd FileType cpp setlocal tabstop=4 shiftwidth=4 expandtab
  autocmd FileType make setlocal noexpandtab
  autocmd BufNewFile,BufRead CMakeLists.txt setlocal filetype=cmake
  autocmd BufNewFile,BufRead *.go setlocal noexpandtab tabstop=4 shiftwidth=4 softtabstop=4
augroup END


" ------------------------------------------------------------
" Remember cursor position
" ------------------------------------------------------------

augroup vimrc-remember-cursor-position
  autocmd!
  autocmd BufReadPost * if line("'\"") > 1 && line("'\"") <= line("$") | execute "normal! g`\"" | endif
augroup END


" ------------------------------------------------------------
" Syntax sync
" ------------------------------------------------------------

augroup vimrc-sync-fromstart
  autocmd!
  autocmd BufEnter * syntax sync maxlines=200
augroup END
