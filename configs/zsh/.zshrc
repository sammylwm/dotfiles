PROMPT='%n@%m %1~ %# '
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
setopt appendhistory histignoredups histignorespace
bindkey -e
bindkey '^[[3~' delete-char
bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line

autoload -Uz compinit add-zsh-hook
mkdir -p "$HOME/.cache/zsh"
compinit -d "$HOME/.cache/zsh/.zcompdump"
(( $+commands[mise] )) && eval "$(mise activate zsh)"
(( $+commands[zoxide] )) && eval "$(zoxide init --cmd cd zsh)"

_auto_venv() {
    local root candidate
    root=$(git rev-parse --show-toplevel 2>/dev/null) || root=$PWD
    for candidate in "$root"/{env,.env,venv,.venv}; do
        if [[ -f $candidate/bin/activate ]]; then
            if [[ $VIRTUAL_ENV != "$candidate" ]]; then
                VIRTUAL_ENV_DISABLE_PROMPT=1 source "$candidate/bin/activate"
            fi
            return 0
        fi
    done
    if (( $+functions[deactivate] )); then
        deactivate
    fi
}

add-zsh-hook chpwd _auto_venv
_auto_venv
source "$HOME/.config/zsh/aliases.zsh"
