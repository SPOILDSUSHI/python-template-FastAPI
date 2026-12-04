#!/usr/bin/env bash

set -euo pipefail

ssh_init() {
    local email=""
    local password=""
    local option
    while getopts ":e:p:" option; do
        case "$option" in
            e)
                email="$OPTARG"
                ;;
            p)
                password="$OPTARG"
                ;;
            \?)
                echo "Error: Invalid option -$OPTARG" >&2
                return 1
                ;;
        esac
    done

    if [[ ! -f ~/.ssh/id_ed25519-github ]]; then
        ssh-keygen -t ed25519 -C "$email" -N "$password" -f ~/.ssh/id_ed25519-github -q
    else
        echo "SSH key already exists"
    fi
}

uv_init() {
    if ! command -v uv >/dev/null 2>&1; then
        curl -LsSf https://astral.sh/uv/install.sh | sh
        export PATH="$HOME/.local/bin:$PATH"
    else
        echo "uv is already installed"
    fi

    if ! grep -q 'uv generate-shell-completion zsh' ~/.zshrc 2>/dev/null; then
        echo 'eval "$(uv generate-shell-completion zsh)"' >> ~/.zshrc
    fi

    uv python install 3.12
}

install_omz() {
    if [[ ! -d ~/.oh-my-zsh ]]; then
        sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh) --unattended"
        sed -i -e 's/ZSH_THEME=.*/ZSH_THEME="af-magic"/' ~/.zshrc
        sed -i -e 's/plugins=.*/plugins=(git python)/' ~/.zshrc
    else
        echo "Oh My Zsh is already installed"
    fi
}

if [[ $# -gt 0 ]]; then
    "$@"
else
    install_omz
    uv_init
fi
