
# Kiro CLI pre block. Keep at the top of this file.
[[ -f "${HOME}/.local/share/kiro-cli/shell/bashrc.pre.bash" ]] && builtin source "${HOME}/.local/share/kiro-cli/shell/bashrc.pre.bash"

# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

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

export EDITOR="vi"

alias ls='ls --color=auto'
alias grep='grep --color=auto'

alias c='clear'
alias gt='cat ~/gittoken | xclip -sel clip'

alias df='cd ~/.dotfiles'
alias dev='cd ~/dev'
alias gb='cd ~/dev/gb-emu'
alias web='cd ~/dev/website'

alias editvim='cd ~/.dotfiles && vi ~/.config/nvim/init.lua && wait && cd -'

alias so='source ~/.bashrc'

alias vactivate='source ./.venv/bin/activate'

alias vi='nvim'
alias kiro-cli='kiro-cli --classic'

alias meshlab='meshlab -platform xcb'

# Kiro CLI post block. Keep at the bottom of this file.
[[ -f "${HOME}/.local/share/kiro-cli/shell/bashrc.post.bash" ]] && builtin source "${HOME}/.local/share/kiro-cli/shell/bashrc.post.bash"


# opencode
export PATH=/home/husaamkhan/.opencode/bin:$PATH
export PATH="$HOME/.cargo/bin:$PATH"
