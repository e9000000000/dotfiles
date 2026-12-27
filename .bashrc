#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias nono-pi='nono run --profile pi --read /tmp --allow-gpu -- pi'
alias nono-codex='nono run --profile codex --read /tmp --allow-gpu -- codex --no-daemon'
alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '

# User applications including Blender
case ":$PATH:" in
    *":$HOME/.local/bin:"*) ;;
    *) export PATH="$PATH:$HOME/.local/bin" ;;
esac

export PATH="$HOME/.blood/bin:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"
export PATH="$HOME/go/bin:$PATH"
export PATH="$HOME/dotfiles/bin:$PATH"
