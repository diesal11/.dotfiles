export HOMEBREW_NO_ANALYTICS=1

# Puts brew on PATH and sets HOMEBREW_PREFIX and its site-functions on fpath.
for brew_bin in /opt/homebrew/bin/brew /usr/local/bin/brew /home/linuxbrew/.linuxbrew/bin/brew; do
    if [[ -x $brew_bin ]]; then
        eval "$($brew_bin shellenv)"
        break
    fi
done
unset brew_bin

if [[ -n ${HOMEBREW_PREFIX:-} ]]; then
    # Use GNU coreutils over the BSD ones macOS ships
    [[ $OSTYPE == darwin* ]] && export PATH="$HOMEBREW_PREFIX/opt/coreutils/libexec/gnubin:$PATH"

    export LDFLAGS="-L$HOMEBREW_PREFIX/lib"
    export CPPFLAGS="-I$HOMEBREW_PREFIX/include"
    export LIBRARY_PATH="${LIBRARY_PATH:+$LIBRARY_PATH:}$HOMEBREW_PREFIX/lib"
fi
