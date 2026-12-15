typeset -U path PATH

export STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"
export XDG_CONFIG_HOME="$HOME/.config"
export EDITOR=nvim

if [[ -r "$HOME/.zshenv.local" ]]; then
    source "$HOME/.zshenv.local"
fi
