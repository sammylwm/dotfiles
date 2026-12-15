function setup_deploy
    if set -q argv[1]
        echo 'setup_deploy не принимает аргументы' >&2
        return 2
    end
    for tool in gh ssh-keygen
        type -q $tool; or begin
            echo "Не найден $tool" >&2
            return 1
        end
    end
    set -l repo (gh repo view --json nameWithOwner -q .nameWithOwner); or return 1
    set -l deploy_path /root/(path basename -- "$repo"); or return 1
    set -l target envs
    set -l config ~/.config/github-deploy.env
    if not test -r "$config"
        echo "Не удалось открыть $config" >&2
        return 1
    end
    set -l key (string match -rg -- '(?m)^DEPLOY_SSH_KEY="(-----BEGIN OPENSSH PRIVATE KEY-----\n[A-Za-z0-9+/=\n]+\n-----END OPENSSH PRIVATE KEY-----)\n?"[ \t]*$' (string collect < "$config") | string collect)
    if test -z "$key"; or not printf '%s\n' "$key" | ssh-keygen -y -P '' -f /dev/stdin >/dev/null
        echo "Проверь DEPLOY_SSH_KEY в $config. Нужен многострочный ключ OpenSSH без пароля в двойных кавычках" >&2
        return 1
    end
    set -l host
    set -l port 22
    set -l user
    while read -l line
        switch "$line"
            case 'DEPLOY_HOST=*'
                set host (string replace 'DEPLOY_HOST=' '' -- "$line")
            case 'DEPLOY_PORT=*'
                set port (string replace 'DEPLOY_PORT=' '' -- "$line")
            case 'DEPLOY_USER=*'
                set user (string replace 'DEPLOY_USER=' '' -- "$line")
        end
    end <"$config"
    if test -z "$host"; or test -z "$user"; or not string match -qr '^[0-9]+$' -- "$port"
        echo "Проверь DEPLOY_HOST, DEPLOY_USER и DEPLOY_PORT в $config" >&2
        return 1
    end
    set -l lookup "$host"
    if test "$port" != 22
        set lookup "[$host]:$port"
    end
    set -l known (ssh-keygen -F "$lookup" -f ~/.ssh/known_hosts | string match -rv '^#')
    if not set -q known[1]
        echo "Нет проверенного ключа $lookup в ~/.ssh/known_hosts" >&2
        return 1
    end
    set -l endpoint "repos/$repo/environments/$target"
    set -l names (gh api "repos/$repo/environments" --paginate --jq ".environments[].name | ascii_downcase"); or return 1
    if not contains "$target" $names
        gh api -X PUT "$endpoint" --silent; or return 1
    end
    set -l args -R "$repo" -e "$target"
    gh variable set DEPLOY_HOST $args -b "$host"; or return 1
    gh variable set DEPLOY_PORT $args -b "$port"; or return 1
    gh variable set DEPLOY_USER $args -b "$user"; or return 1
    gh variable set DEPLOY_PATH $args -b "$deploy_path"; or return 1
    printf '%s\n' $known | gh secret set DEPLOY_KNOWN_HOSTS $args; or return 1
    printf '%s\n' "$key" | gh secret set DEPLOY_SSH_KEY $args; or return 1
    echo "https://github.com/$repo/settings/environments"
end
