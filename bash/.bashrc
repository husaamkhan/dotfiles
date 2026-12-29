# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
elif [ -f /etc/bash.bashrc ]; then
    . /etc/bash.bashrc
fi

# Coloured prompt
PS1='\[\e[1;32m\]\u@\h\[\e[0m\]:\[\e[1;34m\]\w\[\e[0m\]\$ '

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc

export EDITOR="nvim"

alias ls='ls --color=auto'
alias grep='grep --color=auto'

alias c='clear'
alias gt='cat ~/gittoken | xclip -sel clip'

alias dots='cd ~/.dotfiles'
alias dev='cd ~/dev'
alias gb='cd ~/dev/gb-emu'
alias web='cd ~/dev/website'

alias editvim='cd ~/.dotfiles && nvim ~/.config/nvim/init.lua; cd -'
alias editdf='cd ~/.dotfiles && nvim .'

alias so='source ~/.bashrc'
alias vactivate='source ./.venv/bin/activate'

alias meshlab='meshlab -platform xcb'
alias vi='nvim'
