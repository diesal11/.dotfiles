# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

Personal macOS dotfiles, expected to live at `~/.dotfiles` (`zsh/.zshrc` hardcodes `DOTFILES="${HOME}/.dotfiles"`). Organised by "topic" directories (`aws/`, `bun/`, `nvm/`, `tmux/`, `nvim/`, ...), one per tool. There is no build or test suite; changes are verified by opening a new shell (`exec zsh`) or re-running the relevant install script.

## Commands

Run from the repo root (install scripts default `DOTFILES_DIR` to `$PWD`):

- `make install` — runs git, homebrew, nvm, tmux, and zsh installers in that order
- `make install-<topic>` — run one topic's `install.sh` (git, nvm, homebrew, tmux, zsh, swiftly)
- `zsh scripts/run-bootstrap.sh` — runs every `*/bootstrap.sh` (currently only `macos/bootstrap.sh`, which applies `macos/defaults.sh`)
- `brew bundle install --file homebrew/Brewfile` — sync Homebrew packages

## How shell loading works

`zsh/.zshrc` globs every `$DOTFILES/**/*.zsh` and sources them in three passes:

1. all `*/path.zsh` files (PATH / env setup)
2. every other `*.zsh` file (aliases, config, plugins, functions)
3. `compinit` runs, then all `*/completion.zsh` files

So adding a new tool means creating `<topic>/path.zsh` and/or `<topic>/completion.zsh` — no registration needed. Any `.zsh` file anywhere in the repo is auto-sourced, so don't drop scratch `.zsh` files in the tree. `zsh/config.zsh` also autoloads everything in `functions/` as zsh functions.

## Symlinks

Despite the README mentioning `*.symlink` files, symlinking is actually hardcoded in `zsh/install.sh` (`ln -is` into `$HOME` / `~/.config` for `.zshrc`, `.gitconfig`, `.gitignore`, `nvim/`, `starship.toml`, `.tmux.conf`, `tmux/`). Add new links there. That script also clones the zsh plugins F-Sy-H (`~/.f-sy-h`) and fzf-tab (`~/.fzf-tab`).

## Neovim

`nvim/init.lua` bootstraps lazy.nvim and imports specs from `nvim/lua/plugins/*.lua`; core settings and keymaps live in `nvim/lua/user/`. `nvim/lazy-lock.json` is gitignored.

Use `$HOME`, not a literal home path. Tool installers (bun, opencode, LM Studio, sentry) append absolute paths to the tail of `zsh/.zshrc`, so check there after installing something.

## Style

`.editorconfig`: LF, 4-space indent, trim trailing whitespace, final newline; tabs in `Makefile`.
