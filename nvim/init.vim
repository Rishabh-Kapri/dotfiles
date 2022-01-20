source $HOME/.config/nvim/general/settings.vim
source $HOME/.config/nvim/keys/mappings.vim
source $HOME/.config/nvim/vim-plug/plugins.vim

if exists('g:vscode')
  source $HOME/.config/nvim/vscode/settings.vim
else
  source $HOME/.config/nvim/themes/onedark.vim
  source $HOME/.config/nvim/themes/airline.vim
  source $HOME/.config/nvim/plug-config/start-screen.vim
  source $HOME/.config/nvim/plug-config/coc.vim
  source $HOME/.config/nvim/keys/which-key.vim
  source $HOME/.config/nvim/plug-config/signify.vim
  source $HOME/.config/nvim/plug-config/sneak.vim
  source $HOME/.config/nvim/plug-config/fzf-checkout.vim
  source $HOME/.config/nvim/plug-config/prettier.vim
  source $HOME/.config/nvim/plug-config/rust.vim
endif

source $HOME/.config/nvim/plug-config/quickscope.vim

