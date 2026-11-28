# Glossary

Terms used across this repo's tooling and docs.

**Topic**: a top-level folder for one tool or concern (`git/`, `tmux/`, `macos/`). The tooling recognises files in it by name: `install.sh`, `bootstrap.sh`, `links`, `Brewfile`, `path.zsh`, `completion.zsh`, and any other `*.zsh`. Adding a topic never means editing a central list.

**Runner**: `./install`. Applies the selected topics (all by default) in phases. The only entry point for setting up a machine.

**Phase**: one pass of the runner over every selected topic, in this order:
1. **brew**: install Homebrew if missing, then one `brew bundle` over every topic's `Brewfile`
2. **install**: source each topic's `install.sh`, alphabetically
3. **links**: apply each topic's `links` file
4. **bootstrap**: source each topic's `bootstrap.sh` (machine settings, e.g. macOS defaults)

**Linker**: the links phase. Reads `<path in topic> <path under $HOME>` lines and makes each link. Idempotent: correct links are skipped, files and wrong links are overwritten, a non-empty directory is left alone and reported.

**Plan mode**: `./install --plan`. Sets `DOTFILES_PLAN=1`; every phase and topic script prints what it would change and changes nothing.

**Shell loader**: `zsh/.zshrc`. The only place that decides what loads at shell start: `path.zsh` files, then other `*.zsh`, then `compinit` and `completion.zsh` files, from top-level topics only. Functions in `functions/` are autoloaded, one per file.

**Topic script**: a topic's `install.sh` or `bootstrap.sh`. Sourced by zsh in a subshell from inside the topic folder, with `$DOTFILES`, `$DOTFILES_OS` (`darwin` or `linux`), `$TOPIC`, and the helpers `say`, `run` and `plan`. Returns early when it doesn't apply.
