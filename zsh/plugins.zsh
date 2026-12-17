source "${ZDOTDIR}/plugins/loader.zsh"

# Powerlevel10k reads its config from here (Catppuccin-recoloured rainbow).
export POWERLEVEL9K_CONFIG_FILE="${ZDOTDIR}/.p10k.zsh"

PLUGINS_LIST=(
    github@romkatv/zsh-defer
    github@zsh-users/zsh-autosuggestions
    github@zsh-users/zsh-syntax-highlighting
    github@Aloxaf/fzf-tab
    local@ls-colors
    local@man-colors
    local@ssh-agent-autostart
    local@tmux-autostart
    github@romkatv/powerlevel10k
)

load-plugins $PLUGINS_LIST
