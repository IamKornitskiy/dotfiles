# Start tmux in a real interactive terminal only (not from scripts).
function _tmux_autostart() {
    local session="${PWD:t}"
    [[ -z "${session}" || "${session}" == "/" ]] && session="home"
    tmux new-session -s "${session}"
}

if command -v tmux >/dev/null 2>&1 \
   && [[ -z "${TMUX}" && -z "${VIM}" && -t 0 && -t 1 ]]; then
    tmux has-session 2>/dev/null || _tmux_autostart
fi
