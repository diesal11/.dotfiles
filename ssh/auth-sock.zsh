# Use Secretive's SSH agent socket on macOS
if [[ $OSTYPE == darwin* ]]; then
    export SSH_AUTH_SOCK=~/Library/Containers/com.maxgoedjen.Secretive.SecretAgent/Data/socket.ssh
fi
