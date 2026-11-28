# Shell loader. The only place that decides what loads and when.
#
# Loads .zsh files from top-level topic folders in three passes:
#   1. */path.zsh          PATH, env vars, fpath
#   2. every other *.zsh   config, aliases, plugins
#   3. compinit, then */completion.zsh
# Functions live one per file in functions/ and are autoloaded.
#
# Keep this file to the loader only. If an installer appends lines below,
# move them into a topic's path.zsh or completion.zsh.

export DOTFILES=${${(%):-%x}:A:h:h}

typeset -U config_files fpath
config_files=($DOTFILES/*/*.zsh(N))

for file in ${(M)config_files:#*/path.zsh}; do
    source $file
done

fpath=($DOTFILES/functions $fpath)
autoload -Uz $DOTFILES/functions/*(N.:t)

for file in ${${config_files:#*/path.zsh}:#*/completion.zsh}; do
    source $file
done

# -i: skip group/world-writable completion dirs (common with Homebrew on
# Linux) instead of prompting, which aborts compinit with no terminal.
# Run `compaudit | xargs chmod g-w,o-w` to fix them.
autoload -Uz compinit && compinit -i
autoload -Uz bashcompinit && bashcompinit

for file in ${(M)config_files:#*/completion.zsh}; do
    source $file
done

unset file config_files
# end of loader
