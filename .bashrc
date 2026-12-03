#
# ~/.bashrc
#


# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='lsd'
alias ll='lsd -lS'
alias lt='lsd --tree --depth 2'
alias grep='grep --color=auto'
alias cat='bat -n'
alias fastfetch='~/.config/fastfetch/neko-fetch.sh'
alias print='notify-send'
#PS1='[\u@\h \W]\$ '
PS1='[\[\e[1;32m\]\u\[\e[0m\]@\[\e[1;34m\]\h\[\e[0m\] \[\e[1;36m\]\w\[\e[0m\]]\$ '

if [ "$TERM" = "xterm-kitty" ]; then
    fastfetch
fi

export EDITOR="vim"
# 仅当本地代理端口在监听时才设置代理
if (exec 3<>/dev/tcp/127.0.0.1/7890) 2>/dev/null; then
    export http_proxy="http://127.0.0.1:7890"
    export https_proxy="http://127.0.0.1:7890"
    export all_proxy="socks5://127.0.0.1:7890"
fi

if [ -d "$HOME/.bashrc.d" ]; then
    for f in "$HOME"/.bashrc.d/*.sh; do
        [ -r "$f" ] && . "$f"
    done
fi

export PATH="$PATH:$HOME/Projects/shell"
