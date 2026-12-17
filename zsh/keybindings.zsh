# Emacs-style editing (default) + fzf history search.
bindkey -e

fzf-history-widget() {
    local cmd
    cmd=$(fc -ln 1 \
        | sed 's/^[[:space:]]*//' \
        | awk '!seen[$0]++' \
        | fzf --height 40% --reverse --query "$LBUFFER") || return 1
    LBUFFER="$cmd"
    zle reset-prompt
}
zle -N fzf-history-widget
bindkey '^R' fzf-history-widget

# Prefix search with arrows instead of plain history navigation.
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
