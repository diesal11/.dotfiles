# macOS setup: Touch ID for sudo, then system defaults and the Dock.
# Sourced by ./install's bootstrap phase from inside macos/.
[[ $DOTFILES_OS == darwin ]] || return 0

source ./helpers.sh

# Not automated: `sudo softwareupdate -i -a`, `softwareupdate --install-rosetta`
# and `xcode-select --install` are left to run by hand.

enable_sudo_touchid
source ./defaults.sh
