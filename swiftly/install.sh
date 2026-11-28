# Install swiftly (the Swift toolchain manager). swiftly/path.zsh loads it,
# so don't let it edit profiles.
[[ -x $HOME/.swiftly/bin/swiftly || -n ${commands[swiftly]:-} ]] && return 0

if plan; then
    say swiftly "would install swiftly"
    return 0
fi

tmp=$(mktemp -d)
cd $tmp || return 1
case $DOTFILES_OS in
    darwin)
        curl -fsSLO https://download.swift.org/swiftly/darwin/swiftly.pkg &&
            installer -pkg swiftly.pkg -target CurrentUserHomeDirectory &&
            ~/.swiftly/bin/swiftly init --quiet-shell-followup --no-modify-profile
        ;;
    linux)
        curl -fsSLO https://download.swift.org/swiftly/linux/swiftly-$(uname -m).tar.gz &&
            tar zxf swiftly-$(uname -m).tar.gz &&
            ./swiftly init --quiet-shell-followup --no-modify-profile
        ;;
esac
rc=$?
rm -rf $tmp
return $rc
