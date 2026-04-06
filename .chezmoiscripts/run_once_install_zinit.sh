#!/bin/sh
# Installs zinit plugin manager for zsh on first chezmoi apply

set -e

ZINIT_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/zinit/zinit.git"

if [ ! -d "$ZINIT_HOME/.git" ]; then
  echo "Installing zinit..."
  mkdir -p "$(dirname "$ZINIT_HOME")"
  git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
  echo "zinit installed at $ZINIT_HOME"
else
  echo "zinit already installed, skipping."
fi
