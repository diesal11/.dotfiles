# Dotfiles

Shell, editor and machine setup for macOS and Linux.

## Setup

```sh
git clone git@github.com:diesal11/.dotfiles ~/.dotfiles
cd ~/.dotfiles
./install --plan   # see what would change
./install          # apply everything
```

On Linux, install zsh first. Git identity lives in an untracked `~/.gitconfig.local`:

```ini
[user]
    name = Your Name
    email = you@example.com
```

`./install <topic>...` applies only those topics; `--only <phase>` runs one phase (`brew`, `install`, `links`, `bootstrap`).

## Topics

Each top-level folder is a topic. The tooling looks for these files in it:

| File | Used by | Purpose |
| --- | --- | --- |
| `Brewfile` | brew phase | Homebrew packages the topic needs (wrap casks in `if OS.mac?`) |
| `install.sh` | install phase | Install tools that don't come from Homebrew |
| `links` | links phase | `<path in topic> <path under $HOME>` per line; `.` links the folder |
| `bootstrap.sh` | bootstrap phase | Machine settings, e.g. macOS defaults |
| `path.zsh` | shell, first | `PATH`, env vars, `fpath` |
| `*.zsh` | shell, second | Config, aliases, plugins |
| `completion.zsh` | shell, last | Completions, after `compinit` |

Functions go in `functions/`, one per file with no extension; they're autoloaded.

`scripts/smoke-test` checks plan mode, links and a clean shell start against a throwaway `HOME`. CI runs it on macOS and Ubuntu.

See [GLOSSARY.md](GLOSSARY.md) for terms and [docs/adr](docs/adr) for decisions.
