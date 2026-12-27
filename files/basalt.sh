# Basalt Server terminal theme: orange prompt and coloured
# ls/grep output for interactive bash shells. Nothing runs
# automatically at login.
case $- in
    *i*) ;;
    *) return ;;
esac
[ -n "$BASH_VERSION" ] || return

PS1='\[\e[38;5;202m\]\u@\h\[\e[0m\]:\[\e[1m\]\w\[\e[0m\]\$ '
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias egrep='egrep --color=auto'
alias fgrep='fgrep --color=auto'
export LS_COLORS="${LS_COLORS:-}di=38;5;202:ln=36:ex=32"
