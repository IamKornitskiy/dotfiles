alias l="lsd --date '+%d.%m.%Y %H:%M' -lah"
alias ls='ls --color=auto --human-readable --group-directories-first'
alias la='ls -A'
alias ll='ls -l'
alias grep='grep --color=auto'
alias tree='tree -C'
alias less='less -R'
alias hist='fc -l 1'

alias gs='git status --short'
alias gd='git diff'
alias glog='git log --oneline --graph --decorate'

alias lgit='lazygit'
alias ldock='lazydocker'
alias yz='yazi'

# Interactive cd into a directory chosen with fzf.
function cdf() {
    local dir
    dir=$(find . \( -path '*/.git' -o -path '*/node_modules' -o -path '*/.cache' \) -prune -o -type d -print 2>/dev/null \
        | fzf --height 50% --reverse) || return 1
    cd -- "$dir"
}
