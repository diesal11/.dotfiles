# Helpers for macOS setup, sourced by macos/bootstrap.sh.
# (.sh, not .zsh, so the shell loader doesn't pick it up.)

# Plan mode: shadow every command defaults.sh uses to change the system, so
# sourcing it only prints what it would do. fd 9 survives `&> /dev/null`.
if plan; then
    exec 9>&1
    for cmd in defaults sudo mkdir chflags killall launchctl; do
        functions[$cmd]="say macos \"would run: $cmd \${(j: :)\${(q-)@}}\" >&9"
    done
    unset cmd
fi

# Let Touch ID authorise sudo. Uses /etc/pam.d/sudo_local (macOS 14+),
# which survives OS updates. Only writes when the line is missing.
enable_sudo_touchid() {
    local file=/etc/pam.d/sudo_local
    local line='auth       sufficient     pam_tid.so'

    if ! grep -q 'sudo_local' /etc/pam.d/sudo; then
        say macos "skipping Touch ID for sudo: needs macOS 14 or later"
        return 0
    fi
    grep -Eqs '^auth[[:space:]]+sufficient[[:space:]]+pam_tid\.so' $file && return 0

    plan || say macos "enabling Touch ID for sudo"
    print -r -- $line | sudo tee -a $file > /dev/null
}

# Print a Dock tile for `defaults write com.apple.dock persistent-apps -array`.
#   defaults write com.apple.dock persistent-apps -array \
#       "$(dock_item /Applications/Slack.app)"
dock_item() {
    printf '<dict><key>tile-data</key><dict><key>file-data</key><dict><key>_CFURLString</key><string>%s</string><key>_CFURLStringType</key><integer>0</integer></dict></dict></dict>' "$1"
}
