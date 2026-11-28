# Fuzzy matching
[[ -r ~/.fzf.zsh ]] && source ~/.fzf.zsh

# Suggestions from history, from Homebrew's zsh-autosuggestions
[[ -n ${HOMEBREW_PREFIX:-} && -r $HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]] &&
    source $HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# Syntax highlighting (cloned by zsh/install.sh)
[[ -r ~/.f-sy-h/F-Sy-H.plugin.zsh ]] && source ~/.f-sy-h/F-Sy-H.plugin.zsh
