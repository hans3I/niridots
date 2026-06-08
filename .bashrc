#interactive mode idk how this works
[[ $- != *i* ]] && return
# /usr/bin/fish

#Prompt
PS1='\033[1;32m\w\033[0;0m '

#Exports 
export XKB_DEFAULT_OPTIONS=caps:escape
export BROWSER=/usr/bin/zen
export TERMINAL=/bin/alacritty
export EDITOR=/usr/bin/hx
export PATH="$HOME/Bin/:~/.npm-global/bin:$PATH"
export MICRO_TRUECOLOR=1
export USER=hansel
export start="/home/$USER/.config/niri/start.sh"
export niriscripts="/home/$USER/.config/niri/scripts"

if [ -f /home/$USER/.env ]; then
  while IFS= read -r line || [ -n "$line" ]; do
    [[ "$line" =~ ^#.*$ ]] || [ -z "$line" ] && continue
    export "$line"
  done < /home/$USER/.env
fi


# Aliases
alias rescan='nmcli d wifi rescan'
alias xinit='$start'
alias l='clear'
alias gl='git clone --depth 1 -v'
alias gp='git push -v'
alias ga='git add -v .'
alias gc='git commit -vm "updates"'
alias ls='exa --icons --color=auto -ta'
alias la='exa --icons --color=auto -laG'
alias le='exa --icons --color=auto --tree'
alias open='xdg-open'
alias sudo='sudo -p "$(printf "\033[1;31mPassword: \033[0;0m" )"'
alias rm='printf "\033[1;31m" && rm -rv'
alias cp='printf "\033[1;32m" && cp -r'
alias mv='printf "\033[1;34m" && mv -v'
alias mkdir='printf "\033[1;33m" && mkdir -v'
alias rmdir='printf "\033[1;35m" && rmdir -v'
alias vpm='vpm --color=yes'

panes
eval "$(starship init bash)"
export STARSHIP_CONFIG=$HOME/.config/starship/starship.toml
eval "$(zoxide init --cmd cd bash)"

