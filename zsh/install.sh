# Make zsh the login shell and fetch the zsh plugins.

if [[ $SHELL != *zsh ]]; then
    run chsh -s ${commands[zsh]}
fi

# Syntax highlighting
[[ -d $HOME/.f-sy-h ]] || run git clone https://github.com/z-shell/F-Sy-H $HOME/.f-sy-h

# Tab completion through fzf
[[ -d $HOME/.fzf-tab ]] || run git clone https://github.com/Aloxaf/fzf-tab $HOME/.fzf-tab
