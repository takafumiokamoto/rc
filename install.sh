#!/bin/bash
set -euo pipefail

main() {
    local repo=https://github.com/takafumiokamoto/rc.git
    local project_root="${DOTFILES_DIR:-$HOME/rc}"
    local mise_bin

    if [[ "$(uname -s)" == "Darwin" ]]; then
        local clt_git=/Library/Developer/CommandLineTools/usr/bin/git
        if [[ ! -e "$clt_git" ]]; then
            xcode-select --install
            until [[ -e "$clt_git" ]]; do
                sleep 5
            done
        fi
    fi

    if [[ ! -d "$project_root/.git" ]]; then
        git clone "$repo" "$project_root"
    fi

    cd "$project_root"

    if [[ "$(uname -s)" == "Darwin" ]]; then
        local brew_bin=/opt/homebrew/bin/brew
        if [[ ! -x "$brew_bin" ]]; then
            /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
        fi
        eval "$("$brew_bin" shellenv)"
        brew bundle --verbose --file="$project_root/pkgs/Brewfile"
    elif command -v apt >/dev/null 2>&1; then
        sudo apt -y update
        sudo apt -y upgrade
    fi

    if command -v mise >/dev/null 2>&1; then
        mise_bin="$(command -v mise)"
    elif [[ -x "${HOME}/.local/bin/mise" ]]; then
        # miseがPATHにないが、インストールされている場合
        mise_bin="${HOME}/.local/bin/mise"
    else
        curl -fsSL https://mise.run | sh
        mise_bin="${HOME}/.local/bin/mise"
    fi

    # ~/.config/mise のリンクはまだ無いので、conf.d/ ごとリポジトリから読ませる。
    # MISE_GLOBAL_CONFIG_FILE だと conf.d/ の [bootstrap] が無視される。
    export MISE_CONFIG_DIR="$project_root/dotfiles/mise"

    "$mise_bin" bootstrap --yes --force-dotfiles

    "$mise_bin" exec -- nvim --headless "+Lazy! restore" +qa
}

if [[ ! -t 0 ]] && (: </dev/tty) 2>/dev/null; then
    main "$@" </dev/tty
else
    main "$@"
fi
