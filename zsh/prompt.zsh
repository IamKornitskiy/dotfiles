# Single-line Catppuccin prompt with git branch / venv / exit status.
autoload -Uz vcs_info

zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:*' check-for-changes true
zstyle ':vcs_info:git:*' stagedstr   ' %F{yellow}+%f'
zstyle ':vcs_info:git:*' unstagedstr ' %F{red}~%f'
zstyle ':vcs_info:git:*' formats     ' %F{magenta} %b%f%u%c'
zstyle ':vcs_info:git:*' actionformats ' %F{magenta} %b|%a%f%u%c'

function _update_prompt_info() {
    vcs_info
    if [[ -n "${VIRTUAL_ENV}" ]]; then
        venv_info=" %F{yellow} ${VIRTUAL_ENV:t}%f"
    elif [[ -n "${CONDA_DEFAULT_ENV}" ]]; then
        venv_info=" %F{yellow} ${CONDA_DEFAULT_ENV}%f"
    else
        venv_info=""
    fi
}
precmd_functions+=(_update_prompt_info)

PROMPT='%(?.%F{green}.%F{red})❯%f %F{magenta}%n%F{blue}@%m%f:%F{cyan}%~%f${vcs_info_msg_0_}${venv_info} '
RPROMPT='%(?..%F{red}[%?]%f)'
