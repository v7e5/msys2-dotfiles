"{I, l, 1}, {Q, O, 0}, {S, 5}, {Z, 2}"""Illegal1 = O0o""""""""""""""""""""""""$
let g:loaded_python_provider=1
let g:loaded_python3_provider = 1
let g:loaded_ruby_provider = 1
let g:loaded_node_provider = 1
let loaded_gzip=1
let loaded_man=1
let g:loaded_tutor_mode_plugin=1
let g:loaded_vimballPlugin=1
let g:loaded_tarPlugin=1
let loaded_logiPat=1
let g:loaded_netrw=1
let g:loaded_netrwPlugin=1
let loaded_rrhelper=1
let loaded_spellfile_plugin=1
let g:loaded_zipPlugin=1
let g:loaded_getscriptPlugin=1
let g:loaded_2html_plugin=1
let $PAGER=''
let @/ = "" " clear the last used search

set nocompatible
set backspace=indent,eol,start
set backupcopy=yes
set backupdir=~/.local/share/nvim/backup
set clipboard^=unnamed,unnamedplus
set cmdwinheight=1
set cedit=\<Esc>
set colorcolumn=79
set cpo+=y
set cursorcolumn
set cursorline
set directory=~/.local/share/nvim/swap
set dictionary=~/dot/dic.txt
set encoding=utf-8
set expandtab
set grepprg=rg\ --vimgrep
set hidden
set hlsearch
set ignorecase
"set inccommand=nosplit
set ttimeout
set ttimeoutlen=100
set incsearch
set laststatus=1
set lazyredraw
set listchars=tab:├─,extends:╼,precedes:╾,nbsp:╳,space:░
set maxmempattern=2000000
set modelines=0
set mouse=
set mousehide
set nofoldenable
set nolisp
set nomodeline
set nowrap
set nrformats=alpha,octal,hex,bin
set number
set omnifunc=syntaxcomplete#Complete
set path+=**
set re=1
set relativenumber
set ruler
set rulerformat=%35(%l,%c%V%=%P%)
set scrolloff=1
set shiftround
set shiftwidth=2
set showcmd
set showmatch
set smartcase
set softtabstop=2
set splitbelow
set splitright
set tabstop=2
set textwidth=79
set title
set wildmenu
set cpoptions=fF
set formatoptions=l
set noautoindent
set nocindent
set nosmartindent
set indentexpr=0
"set winwidth=2
"set winminwidth=1
"set winfixwidth
set equalalways
set eadirection=hor
set ttyfast
set lazyredraw

""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""#"""""""""""""""""""""""""""""""""$
nnoremap <nowait> <CR> :w<CR>
nnoremap <nowait> <Space>q :q<CR>
"noremap <nowait> <Bslash><CR> :%retab<Bar>s/\s\+$//g<Bar>le<CR>
noremap <nowait> <Bslash><Bslash> :%retab<bar>%s/\\s\\+$//ge<bar>%le<CR>gg=G `` zz
noremap <nowait> <Bslash>w :set wrap!<CR>

augroup dummy
  au!
  au FileType * setlocal formatoptions=l
  "  \ noautoindent nocindent nosmartindent indentexpr=0
  au FileType python
        \ setlocal tabstop=4 shiftwidth=4 softtabstop=4
  au FileType python nnoremap<buffer> <silent> <Bslash><Bslash> :%!black
        \ --line-length 79
        \ --pyi
        \ --quiet
        \ --skip-string-normalization
        \ --target-version py38 - <CR> G
  au FileType html,mako,fsharp,css setlocal tabstop=2 shiftwidth=2 softtabstop=2
  au FileType html nnoremap<buffer> <silent> <Bslash><Bslash> :silent %!pup
        \ --pre  --indent 2  --plain<CR>
  au FileType css nnoremap<buffer> <silent> <Bslash><Bslash> :silent %!css
        \ format -<CR>:echo 'dun'<CR>
  "au FileType javascript setlocal formatprg=js-beautify\
  "      \ --brace-style=collapse\ --indent-size=2\ -w79\
  "      \ --keep-function-indentation\ --keep-array-indentation\ -
  "au FileType javascript setlocal formatprg=jfx
  au FileType javascript,javascriptreact nnoremap<buffer> <Bslash><Bslash> :echo 'nein'<CR>
  au FileType json setlocal tabstop=2 shiftwidth=2 softtabstop=2
  au FileType json nnoremap<buffer> <Bslash><Bslash> :%!jq <CR>
        \ :%le <Bar> %s/\s\+$//e <CR> gg=G :echo 'dun'<CR>
  au BufNewFile,BufRead *.xaml setf xml
  au BufRead,BufNewFile *.razor,*.cshtml setfiletype razor

  au BufRead,BufNewFile *.js,*.ts,/usr/local/bin/NNN setfiletype javascript
  au BufRead,BufNewFile *.jsx,*.tsx setfiletype javascriptreact
  au BufRead,BufNewFile *.csx setfiletype cs
  au BufRead,BufNewFile *.csproj setfiletype xml

  au FileType sql nnoremap<buffer> <silent> <Bslash><Bslash> :%!pg_format
        \ --function-case 1
        \ --no-extra-line
        \ --spaces 2
        \ --keyword-case 1
        \ --type-case 1
        \ --no-space-function - <CR> G

  "au BufEnter *.{js,jsx,ts,tsx} :syntax sync fromstart
  "au BufLeave *.{js,jsx,ts,tsx} :syntax sync clear
augroup END
"set notermguicolors

"filetype off
filetype plugin indent on
syntax on


set t_Co=256
set background=dark
colorscheme zb
"set background=light
"colorscheme ap

nnoremap <F3> :call ShowHi()<CR>
noremap zx zt
noremap Y y$
noremap  n nzz
noremap  N Nzz
noremap  J gJ
inoremap <C-l> <Esc>
map ' `
nnoremap Q q
nnoremap q g;
nnoremap s *
noremap <silent> <nowait> <C-l> :nohlsearch<CR><C-l>
nnoremap <nowait> g; g;zz
nnoremap <nowait> <C-w><C-f> <C-w><C-f><Bar><C-w>L:wincmd p<Bar>vertical resize 83<Bar>:wincmd p<CR>
"nnoremap <nowait> <C-w><C-f> <C-w><C-f><Bar><C-w>L:wincmd p<Bar>vertical resize 83<CR>
nnoremap <nowait> <C-W>q :echo 'win close'<CR>
nnoremap <nowait> <C-W>c :echo 'close'<CR>
nnoremap <nowait> <C-W><C-Q> :keepalt bd<CR>
"nnoremap <nowait> <C-W><C-e> :horizontal wincmd =<Bar>vertical resize 83<CR>
nnoremap <nowait> <C-W><C-e> :vertical resize 83<CR>
noremap <expr> <nowait> <C-W><C-o> (len(getwininfo()) == 1) ?
      \":ball\<CR> \<C-W>\<C-=>" : "\<C-W>\<C-o>"
"nnoremap <nowait> <C-s> :echo 'NOP'<CR>
"nnoremap <nowait> <silent> <C-h> :set cursorline! cursorcolumn!<CR>
nnoremap <nowait> <C-q> :e#<CR>
nnoremap <nowait> <C-j> :echo Files<CR>
nnoremap <nowait> <C-k> :echo Bufferrs<CR>
nnoremap <silent> <nowait> <Up> :ls<CR>
nnoremap <silent> <nowait> <Left> :bp<CR>
nnoremap <silent> <nowait> <Down> :e#<CR>
nnoremap <silent> <nowait> <Right> :bn<CR>
"nnoremap <nowait> <C-_> :w <CR>
noremap <nowait><Space>; "_
noremap <nowait> <Space>' :call ClrReg()<CR>
noremap <nowait> <Space>a "A
"noremap <silent> <nowait> <Space>f  :vs /usr/share/nvim/runtime/colors/xxl.vim<CR> <C-W>H
noremap <nowait> <Space><Space> :
"noremap  <nowait> <Space>f  :!<C-R>=expand("%:p") <CR>
noremap  <nowait> <Space>f :e .fdignore<CR>
noremap  <nowait> <Space>k :vs err.yml<Bar>wincmd p<Bar>vertical resize 83<Bar>wincmd p<CR>
noremap <silent> <nowait> <Space>0 :e /etc/vimrc<CR>
nnoremap <nowait> <Space>1  :so /etc/vimrc<CR>
nnoremap <nowait> <Space>2 :%s/<[^>]*>/\r&\r/g <Bar> g/^$/d<CR>
nnoremap <nowait> <Space>7  /"_.*ass\&.*ass
nnoremap <nowait> <Space>b :ball <CR> <C-W><C-p>
nnoremap <nowait> <Space>d :delm! <Bar> delm A-Z0-9 <Bar> echo 'DESTROYED ALL MARKS'<CR>
nnoremap <nowait> <Space>e :e <C-R>=expand("%:p:h") . "/" <CR>
nnoremap <nowait> <Space>v :vs <C-R>=expand("%:p:h") . "/" <CR>
nnoremap <nowait> <Space>w :w <C-R>=expand("%:p:h") . "/" <CR>
nnoremap <nowait> <Space>l :set list!<CR>
nnoremap <nowait> <Space>r :e<CR>
nnoremap <nowait> <Space>s :sp <C-R>=expand("%:p:h") . "/" <CR>
nnoremap <nowait> <Space>W :w <C-R>=expand("%:p") <CR>

" html
nnoremap <silent> <Space>-h :.!tail -n +2  /clang64/share/nvim/snip.txt <Bar>
      \ head -n 10 <CR>
" shell
nnoremap <silent> <Space>-s :.!tail -n +13 /clang64/share/nvim/snip.txt <Bar>
      \ head -n 20<CR>
" py
nnoremap <silent> <Space>-p :.!tail -n +34 /clang64/share/nvim/snip.txt <Bar>
      \ head -n 1<CR>
" package.json
nnoremap <silent> <Space>-j :.!tail -n +36 /clang64/share/nvim/snip.txt <Bar>
      \ head -n 6<CR>
" go
nnoremap <silent> <Space>-g :.!tail -n +43 /clang64/share/nvim/snip.txt <Bar>
      \ head -n 13<CR>
" vm
nnoremap <silent> <Space>-v :.!tail -n +57 /clang64/share/nvim/snip.txt <Bar>
      \ head -n 7<CR>
" nod
nnoremap <silent> <Space>-n :.!tail -n +65 /clang64/share/nvim/snip.txt <Bar>
      \ head -n 3<CR>

function! ShowHi()
  echo 'hi<'.synIDattr(synID(line('.'),col('.'),1),'name').'>
        \trans<'.synIDattr(synID(line('.'),col('.'),0),'name').'>
        \lo<'.synIDattr(synIDtrans(synID(line('.'),col('.'),1)),'name').'>'
endfun

function! ClrReg()
  let regs=split('abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789/-"', '\zs')
  for r in regs
    call setreg(r, [])
  endfor
  echo 'REGISTERS RESET'
endfun
"┌────────┬───────────┬──────────┐
"│        │lookbehind │lookahead │
"├────────┼───────────┼──────────┤
"│positive│(atom)\@<= │(atom)\@= │
"├────────┼───────────┼──────────┤
"│negative│(atom)\@<! │(atom)\@! │
"└────────┴───────────┴──────────┘
"{I, l, 1}, {Q, O, 0}, {S, 5}, {Z, 2}"""Illegal1 = O0o""""""""""""""""""""""""$
