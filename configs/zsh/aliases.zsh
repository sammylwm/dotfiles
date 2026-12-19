alias pub="flutter pub"
alias c="clear"
(( $+commands[eza] )) && alias ls="eza"
alias aliascf="nvim ~/.config/zsh/aliases.zsh"
alias hs="fzf"
alias pc="podman compose"
alias dc="docker compose"
alias pcdev="podman compose -f compose.dev.yaml"
alias almrev="alembic revision --autogenerate -m"
alias almup="alembic upgrade head"
alias flutter_build="flutter pub run build_runner build --delete-conflicting-outputs"
alias dcdev="docker compose -f docker-compose.dev.yml"
alias logout="hyprshutdown"
alias nano="nvim"
alias yay="paru"
alias sshp="mosh root@lednevs.ru -- tmux new -A -s main"
alias dmr_run="uv run --env-file dev.env polytech_api/manage.py runserver"

birthday_publish() {
    command fastlane supply \
        --aab $HOME/it/birthday_calendar/build/app/outputs/bundle/release/app-release.aab \
        --json_key $HOME/Documents/birthday-calendar-a0913-589cfd7cf636.json \
        --package_name com.sammy.birthday_calendar \
        --track alpha \
        --release_status completed \
        --metadata_path $HOME/it/birthday_calendar/metadata \
        --skip_upload_metadata true \
        --skip_upload_images true \
        --skip_upload_screenshots true
}

nv() {
    nvim "${^@}.lua" "$@"
}

nvim() {
    if [[ -e $1 && ! -w $1 ]]; then
        sudoedit "$@"
    else
        command nvim "$@"
    fi
}

gac() {
    git add . && git commit -m "$*"
}

gcp() {
    local msg="${*:-$(date +%F)}"
    gac "$msg" && git push
}

setup_deploy() {
    command fish -c 'setup_deploy $argv' -- "$@"
}
