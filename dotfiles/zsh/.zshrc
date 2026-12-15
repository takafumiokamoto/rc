[[ -o interactive ]] || return

if command -v mise >/dev/null 2>&1; then
    eval "$(mise activate zsh)"
fi

HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt inc_append_history hist_ignore_dups hist_ignore_space

bindkey -e
source "$HOME/.aliases.zsh"

autoload -Uz compinit
compinit

if command -v fzf >/dev/null 2>&1; then
    source <(fzf --zsh)
fi

if command -v starship >/dev/null 2>&1; then
    eval "$(starship init zsh)"
fi

if autosuggestions_script=$(mise -C "$HOME" which --tool=http:zsh-autosuggestions zsh-autosuggestions.zsh 2>/dev/null); then
    ZSH_AUTOSUGGEST_STRATEGY=(history completion)
    source "$autosuggestions_script"
fi
unset autosuggestions_script

if [[ -r "$HOME/.zshrc.local" ]]; then
    source "$HOME/.zshrc.local"
fi

ask() (cd ~/ask && claude -n ask "$@")
askg() (cd ~/ask && agy "$@")
askx() (cd ~/ask && codex --search "$@")
