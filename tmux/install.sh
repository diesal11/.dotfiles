# Install the tmux plugin manager.
[[ -d $HOME/.tmux/plugins/tpm ]] && return 0
run git clone https://github.com/tmux-plugins/tpm $HOME/.tmux/plugins/tpm
