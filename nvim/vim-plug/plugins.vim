call plug#begin('~/.config/nvim/autoload/plugged')

    " Better Syntax Support
    Plug 'sheerun/vim-polyglot'
    Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}

    " File Explorer
    Plug 'scrooloose/NERDTree'
    " File explorer icons
    Plug 'ryanoasis/vim-devicons'
    " Auto pairs for '(' '[' '{'
    Plug 'jiangmiao/auto-pairs'
    " Theme
    Plug 'joshdick/onedark.vim'
    " Intellisense
    Plug 'neoclide/coc.nvim', {'branch': 'release'}
    " Status Line
    Plug 'vim-airline/vim-airline'
    Plug 'vim-airline/vim-airline-themes'
    " Starting screen
    Plug 'mhinz/vim-startify'

    Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
    Plug 'junegunn/fzf.vim'
    Plug 'airblade/vim-rooter'

    " Vim which
    Plug 'liuchengxu/vim-which-key'
    " To add comments
    Plug 'tpope/vim-commentary'    
    " Vim surround
    Plug 'tpope/vim-surround'

    " Prettier
    Plug 'prettier/vim-prettier', {
      \ 'do': 'yarn install',
      \ 'for': ['javascript', 'typescript', 'css', 'less', 'scss', 'json', 'graphql', 'markdown', 'vue', 'yaml', 'html'] }

    " Javascript syntax
    Plug 'pangloss/vim-javascript'
    " Typescript syntax
    Plug 'leafgarland/typescript-vim'

    " Git
    Plug 'mhinz/vim-signify'
    Plug 'tpope/vim-fugitive'
    Plug 'tpope/vim-rhubarb'
    Plug 'junegunn/gv.vim'     

    " Vim sneak
    Plug 'justinmk/vim-sneak'

    " Vim quickscope
    Plug 'unblevable/quick-scope'

    " Vim tmux navigator
    Plug 'christoomey/vim-tmux-navigator'

    " Close buffers without closing whole window
    Plug 'moll/vim-bbye'

    " FZF checkout
    Plug 'stsewd/fzf-checkout.vim'

    " Git blame
    Plug 'zivyangll/git-blame.vim'

    " C(++) syntax highlighting
    Plug 'jackguo380/vim-lsp-cxx-highlight'

    " Rust
    Plug 'rust-lang/rust.vim'

    " Css Color
    Plug 'ap/vim-css-color'

    call plug#end()
