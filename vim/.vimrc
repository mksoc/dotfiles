" Settings
set t_TI= t_TE=
set runtimepath^=/homedir/mandorno/.vim
set number
set tabstop=4
set shiftwidth=4
set scrolloff=5
set expandtab
set shell=zsh
set splitright
set splitbelow
set incsearch
set hidden
set ttimeout
set ttimeoutlen=0
set noswapfile
set mouse=a
autocmd FileType * set formatoptions-=cro

" Mappings
let mapleader=" "

nnoremap U <C-r>

nnoremap <C-l> <C-w>l
nnoremap <C-h> <C-w>h
nnoremap <C-k> <C-w>k
nnoremap <C-j> <C-w>j

nnoremap <leader>w <C-w>

nnoremap <Tab> >>
nnoremap <S-Tab> <<
vnoremap <Tab> >gv
vnoremap <S-Tab> <gv

nnoremap <leader>fe :E<CR>
autocmd FileType netrw nnoremap <buffer> <ESC> :Rexplore<CR>
nnoremap <leader>ff :Files<CR>
nnoremap <leader>fh :History<CR>
nnoremap <leader>fb :Buffers<CR>

nnoremap [b :bprev<CR>
nnoremap ]b :bnext<CR>

nnoremap <leader>co :copen<CR>
nnoremap <leader>cc :cclose<CR>
nnoremap [c :cprev<CR>
nnoremap ]c :cnext<CR>

nnoremap <leader>gg :lcd %:p:h \| :tab terminal ++close lazygit<CR>

" Custom commands
command! W w
command! Wq wq
command! Wqa wqa
command! Q q
command! Qa qa

" Plugins
call plug#begin()

    " List your plugins here
    Plug 'romainl/vim-cool'
    Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
    Plug 'junegunn/fzf.vim'
    Plug 'wsdjeg/vim-fetch'
    Plug 'vim-airline/vim-airline'
    Plug 'prabirshrestha/vim-lsp'

call plug#end()

" Theme
if &diff
    colorscheme apprentice
endif

" LSP
if executable('verible-verilog-ls')
    au User lsp_setup call lsp#register_server({
        \ 'name': 'verible-verilog-ls',
        \ 'cmd': {server_info->[
        \    'verible-verilog-ls',
        \    '--rules_config_search'
        \]},
        \ 'allowlist': ['verilog', 'systemverilog'],
        \ })
endif
