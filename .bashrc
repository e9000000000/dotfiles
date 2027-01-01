#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias nono-pi='nono run --profile pi --read /tmp --allow-gpu -- pi'
alias nono-codex='nono run --profile codex --read /tmp --allow-gpu -- codex --no-daemon'
alias nono-agy='nono run --profile agy --read /tmp --allow-gpu -- agy'
alias nono-opencode='nono run --profile opencode --read /tmp --allow-gpu -- opencode'
alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='\w :: '

export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.blood/bin:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"
export PATH="$HOME/go/bin:$PATH"
export PATH="$HOME/dotfiles/bin:$PATH"
