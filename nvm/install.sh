# Install nvm. nvm/path.zsh loads it, so stop the installer editing profiles.
[[ -d $HOME/.nvm ]] && return 0

if plan; then
    say nvm "would install nvm v0.39.7"
    return 0
fi
curl -fsSL https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | PROFILE=/dev/null bash
