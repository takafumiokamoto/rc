alias ls='ls --color=auto'
alias ll='ls -la'
alias up='"$HOME/rc/up.sh"'

# Neovide
if [[ "$OSTYPE" == darwin* ]]; then
    alias neovide='/Applications/Neovide.app/Contents/MacOS/neovide --fork'
    alias v='neovide'
fi
