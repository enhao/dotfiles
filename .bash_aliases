alias bat='batcat'
alias fd='fdfind'

alias cat='bat'
alias ls='eza'

alias ag.rg='rg'
alias diff.delta='delta'
alias find.fd='fd'

alias df='df -h'
alias du='du -h'

alias vim.noplugin='vim --noplugin'

function mkcd() {
    mkdir -p -- "$1" && cd -P -- "$1"
}
