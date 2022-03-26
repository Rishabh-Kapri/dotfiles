lua << EOF
require'nvim-treesitter.configs'.setup {
  ensure_installed = { "go" },     
  highlight = {
    enable = true              
  },
  textobjects = {
    enable = true
  },
}
EOF
