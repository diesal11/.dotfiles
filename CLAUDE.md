# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

Personal dotfiles for macOS and Linux (Linux support is deliberate: see `docs/adr/0001-keep-linux-support.md`). Organised by **topic**: each top-level folder is one tool or concern. Terms like Topic, Runner, Phase, Linker, Plan mode and Shell loader are defined in `GLOSSARY.md`; use them.

## Commands

- `./install --plan`: show what would change, change nothing. Run this before and after editing tooling.
- `./install`: apply every topic. `./install <topic>...` limits to topics; `--only <phase>` runs one of `brew`, `install`, `links`, `bootstrap`.
- `scripts/smoke-test`: checks plan mode, links, conflicts and a clean interactive shell start against a throwaway `HOME`. CI (`.github/workflows/smoke-test.yml`) runs it on macOS and Ubuntu.
- `exec zsh`: reload after changing shell files.

## How it fits together

`./install` is the only entry point. It finds topics by folder and acts on fixed file names in each (`Brewfile`, `install.sh`, `links`, `bootstrap.sh`), in phase order: brew, then install, then links, then bootstrap. Never add a central list of topics.

Topic scripts (`install.sh`, `bootstrap.sh`) are **sourced** by zsh in a subshell from inside their folder, not executed, so shebangs and executable bits don't matter. They get `$DOTFILES`, `$DOTFILES_OS`, `$TOPIC` and the helpers `say`, `run` (prints instead of running in plan mode) and `plan`. Rules for them:
- Must be idempotent and must change nothing when `plan` is true. Wrap side effects in `run`, or check `plan` and `return 0` for things `run` can't express (e.g. `curl | bash`).
- `return 0` (not `exit`) when the topic doesn't apply or is already done.
- Don't let installers edit shell profiles (e.g. `PROFILE=/dev/null`, `--no-modify-profile`); load tools from the topic's `path.zsh` instead.

`macos/bootstrap.sh` sources `macos/helpers.sh`, which in plan mode shadows `defaults`, `sudo`, `killall` etc. so `defaults.sh` only prints. Add any new system-changing command used there to that shadow list.

The shell loader (`zsh/.zshrc`) sources `$DOTFILES/*/*.zsh` from top-level topics only: `path.zsh` first, other `*.zsh` next, then `compinit`/`bashcompinit` and `completion.zsh` last. `functions/` holds one autoloaded function per file with no extension. Any `.zsh` file in a topic loads at every shell start, so helper scripts that shouldn't load use `.sh`. Shell files must not error when their tool isn't installed: guard with `(( $+commands[x] ))` or `[[ -r file ]]`.

Installers sometimes append lines to the end of `zsh/.zshrc`. Move them into a topic's `path.zsh` or `completion.zsh`; the smoke test warns about them.

## Links and Brewfiles

Each topic's `links` file has `<path in topic> <path under $HOME>` per line (`.` links the whole folder). Existing files at the target are overwritten without backup; a non-empty directory is reported and skipped. Because targets are symlinks into the repo, writing to `~/.zshrc` etc. edits the repo file.

Each topic's `Brewfile` lists what that topic needs; `homebrew/Brewfile` holds packages with no topic. Wrap casks in `if OS.mac?`. Git identity lives in an untracked `~/.gitconfig.local` included from `git/.gitconfig`; this repo is public, so keep personal details out.

## Style

`.editorconfig`: LF, 4-space indent, trim trailing whitespace, final newline.
