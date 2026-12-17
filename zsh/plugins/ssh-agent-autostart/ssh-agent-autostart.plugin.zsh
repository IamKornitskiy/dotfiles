SSH_AGENT_ENV="${HOME}/.ssh/agent_env"

[[ -d "${HOME}/.ssh" ]] || mkdir -p "${HOME}/.ssh"

if [[ -f "${SSH_AGENT_ENV}" ]]; then
    source "${SSH_AGENT_ENV}" >/dev/null
fi

if [[ -z "${SSH_AGENT_PID}" ]] || ! kill -0 "${SSH_AGENT_PID}" 2>/dev/null; then
    ssh-agent -s >| "${SSH_AGENT_ENV}"
    source "${SSH_AGENT_ENV}" >/dev/null
fi
