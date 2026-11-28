# Read by every zsh, before /etc/zsh/zshrc and ~/.zshrc.

# Debian and Ubuntu's /etc/zsh/zshrc runs its own compinit unless this is
# set. That one doesn't pass -i, so it aborts on insecure dirs, and it
# would run compinit twice. The shell loader in .zshrc runs it instead.
skip_global_compinit=1
