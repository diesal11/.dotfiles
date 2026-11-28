alias cp='cp -i'

alias ls='lsd -al'
alias l='ls'

alias g=git
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gpf='git push --force-with-lease'
alias gl='git pull'
alias gw='git switch'

alias v=nvim

alias c='clear'
alias h='history'

alias t='tmux'
alias ta='tmux attach'
alias tl='tmux ls'

alias dc='docker compose'
alias dcb='docker compose build'
alias dcd='docker compose down'
alias dcl='docker compose logs'
alias dcp='docker compose ps'
alias dcr='docker compose run'
alias dcu='docker compose up'

# Public IP (https://unix.stackexchange.com/a/81699/37512)
alias wanip='dig @resolver4.opendns.com myip.opendns.com +short'
alias wanip4='dig @resolver4.opendns.com myip.opendns.com +short -4'
alias wanip6='dig @resolver1.ipv6-sandbox.opendns.com AAAA myip.opendns.com +short -6'
