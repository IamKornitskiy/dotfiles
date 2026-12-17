# ZDOTDIR must be set before .zshrc is read.
export ZDOTDIR="${XDG_CONFIG_HOME:-$HOME/.config}/zsh"

# OpenCode CLI (v2 TUI) lives outside the default PATH.
path+=( "$HOME/.opencode/bin" )
export PATH

# User-installed command-line tools
(( ${path[(Ie)$HOME/.local/bin]} )) || path=( "$HOME/.local/bin" $path )
