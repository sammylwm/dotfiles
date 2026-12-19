if [[ -r $HOME/.config/zsh-local/environment.zsh ]]; then
    source "$HOME/.config/zsh-local/environment.zsh"
fi
source "$HOME/.config/zsh/environment.zsh"

typeset -U path PATH
path=(
    "$HOME/flutter/bin"
    "$HOME/.local/bin"
    "$HOME/Android/Sdk/cmdline-tools/bin"
    "$HOME/it/flutter/bin"
    "$HOME/Android/Sdk/platform-tools"
    "$HOME/Android/Sdk/cmdline-tools/latest/bin"
    "$HOME/.cargo/bin"
    $path
    /var/lib/flatpak/exports/bin
    /usr/bin/{site,vendor,core}_perl
)

if [[ -S ${XDG_RUNTIME_DIR:-/run/user/$UID}/bitwarden-ssh.sock ]]; then
    export SSH_AUTH_SOCK="${XDG_RUNTIME_DIR:-/run/user/$UID}/bitwarden-ssh.sock"
elif [[ -S $HOME/.bitwarden-ssh-agent.sock || -z $SSH_AUTH_SOCK ]]; then
    export SSH_AUTH_SOCK="$HOME/.bitwarden-ssh-agent.sock"
fi
