# Installs Homebrew. ./install's brew phase sources this only when brew
# isn't found, then bundles every topic's Brewfile itself.

if plan; then
    say homebrew "would install Homebrew"
    return 0
fi

say homebrew "installing Homebrew"
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
