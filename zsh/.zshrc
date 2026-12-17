# Powerlevel10k instant prompt. Keep this close to the top of .zshrc:
# anything that prints or asks for input must come after this block.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
    source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Main zsh configuration (interactive shells).
autoload -Uz colors && colors

# XDG-ish dirs for history / completion / cache.
[[ -d "${HOME}/.cache/zsh" ]] || mkdir -p "${HOME}/.cache/zsh"

# ---- History ----
HISTFILE="${HOME}/.cache/zsh/zsh_history"
HISTSIZE=50000
SAVEHIST=20000
setopt extended_history
setopt share_history append_history inc_append_history
setopt hist_ignore_dups hist_ignore_all_dups hist_find_no_dups hist_verify
setopt hist_save_by_copy

# ---- Behaviour ----
setopt auto_cd auto_pushd pushd_ignore_dups
setopt prompt_subst
unsetopt beep

# ---- Completion init ----
fpath=("${ZDOTDIR}/plugins/completions" $fpath)
autoload -Uz compinit && compinit -d "${HOME}/.cache/zsh/compdump"

# ---- Modules ----
# prompt.zsh is kept as a lightweight fallback; Powerlevel10k owns the prompt.
for module in completion.zsh keybindings.zsh aliases.zsh plugins.zsh; do
    [[ -f "${ZDOTDIR}/${module}" ]] && source "${ZDOTDIR}/${module}"
done

# p10k only *writes* POWERLEVEL9K_CONFIG_FILE; the config must be sourced explicitly.
[[ -r "${ZDOTDIR}/.p10k.zsh" ]] && source "${ZDOTDIR}/.p10k.zsh"

# Heavy environment (nvm/pyenv) loads after the prompt is visible.
if (( $+functions[zsh-defer] )); then
    zsh-defer source "${ZDOTDIR}/environment.zsh"
else
    source "${ZDOTDIR}/environment.zsh"
fi
