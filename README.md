# dotfiles

Personal dotfiles managed with `chezmoi`.

This repo provisions a shell, terminal, and editor setup centered on `zsh`, `tmux`, `mise`, `starship`, and a Lua-based `Neovim` configuration.

## What Is Included

- `chezmoi` templates and scripts for applying the dotfiles
- `mise` bootstrap plus managed tools: Neovim, Python, Node.js, Go, `ripgrep`, `fd`, `fzf`, and `starship`
- `zsh` with `zinit`, autosuggestions, syntax highlighting, history substring search, and Starship prompt
- `tmux` with a `Ctrl-Space` prefix, vim-style pane navigation, session restore, and a `tmux-sessionizer` helper
- `git` defaults for rebase-based pulls, `delta`, and a few aliases
- `Neovim` with `lazy.nvim`, Treesitter, LSP/Mason, `mini.nvim`, Harpoon, Neogit, and file explorer/statusline plugins

## Requirements

- `chezmoi`
- `git`
- `zsh`
- `tmux`
- a Nerd Font-capable terminal
- optional: `xclip` for tmux clipboard copy support
- optional: `bc` for the tmux version check in `dot_tmux.conf`

## Install

1. Install `chezmoi` and `git`.
2. Initialize the dotfiles:

```sh
chezmoi init --apply Rishabh-Kapri/dotfiles
```

3. If you want the templated values in `.gitconfig` and `.zshrc`, create `~/.config/chezmoi/chezmoi.toml`:

```toml
[data]
name = "Your Name"
email = "you@example.com"
has_pnpm = true
has_gcloud = false
```

4. Re-apply after updating template data:

```sh
chezmoi apply
```

## Several Computers

Each computer has an entry in `.chezmoidata/machines.toml`, matched by hostname and username.

| What | Where |
| --- | --- |
| List of computers, and which Noctalia version each runs | `.chezmoidata/machines.toml` |
| Monitors and per-computer Hyprland settings | `.chezmoitemplates/machines/<name>/hyprland.lua` |
| Per-computer setup script | `.chezmoitemplates/machines/<name>/setup.sh` |
| Noctalia 4 / 5 keybinds and startup | `.chezmoitemplates/noctalia/v4.lua`, `v5.lua` |

To add a computer: add an entry to `machines.toml`, copy `machines/default/` to `machines/<name>/`, and edit it.
Check which one is in use with `chezmoi execute-template '{{ includeTemplate "machine-name" . }}'`.

Private values stay out of this repo, in `~/.config/chezmoi/chezmoi.toml` under `[data]`
(for example `weather_location = "City"`).

## Bootstrap Behavior

- `chezmoi` downloads `mise` automatically if it is not already installed.
- `chezmoi` installs `zinit` on first apply.
- `mise install` runs when the `mise` config changes.
- `lazy.nvim` bootstraps itself on first Neovim launch.

## Neovim

The Neovim setup lives in `dot_config/nvim/` and uses `lazy.nvim` to manage plugins.

Highlights:

- Treesitter for syntax-aware editing
- LSP via `nvim-lspconfig`, `mason.nvim`, and `none-ls`
- `mini.pick` as the primary file/search picker
- `Neogit`, `gitsigns`, Harpoon, `nvim-tree`, `lualine`, and `which-key`

Configured language servers and tooling include Go, Lua, TypeScript, Angular, Python, JSON, YAML, Bash, Docker, Rust, HTML, and Clojure.

## Tmux And Shell Workflow

- `Ctrl-Space` is the tmux prefix.
- `Ctrl-h/j/k/l` moves between tmux panes and Neovim splits.
- `tmux-sessionizer` jumps to a project directory selected with `fzf`.
- `Ctrl-f` in `zsh` and Neovim opens `tmux-sessionizer`.
- `prefix + f` opens the same helper from tmux.

## Repository Layout

- `.chezmoiexternals/` bootstraps external binaries such as `mise`
- `.chezmoiscripts/` runs one-time and on-change setup hooks
- `dot_config/nvim/` contains the Neovim config
- `dot_local/bin/` contains local helper scripts
- `dot_tmux.conf`, `dot_zshrc.tmpl`, and `dot_gitconfig.tmpl` define the core terminal tooling

## Personal Assumptions

This is a personal repo, so a few paths are hardcoded and should be adjusted before reuse:

- `dot_local/bin/executable_tmux-sessionizer` scans `~`, `~/personal`, and `~/work`
- `dot_gitconfig.tmpl` includes `~/personal/.gitconfig` for repos under `~/personal/` and `~/work/`
- `tmux/init_work.sh` is tied to specific work repositories

## Notes

- Machine-specific and generated files are excluded through `.chezmoiignore`.
- If you reuse the AI-related Neovim plugins, keep provider credentials out of the repo and in local environment or local config.
