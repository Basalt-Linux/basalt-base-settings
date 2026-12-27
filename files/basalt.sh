# Basalt Server terminal theme: orange prompt and coloured
# ls/grep output for interactive bash shells. Nothing runs
# automatically at login.
case $- in
    *i*) ;;
    *) return ;;
esac
[ -n "$BASH_VERSION" ] || return

PS1='\[\e[33m\]\u@\h\[\e[0m\]:\[\e[1m\]\w\[\e[0m\]\$ '
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias egrep='egrep --color=auto'
alias fgrep='fgrep --color=auto'
export LS_COLORS="${LS_COLORS:-}di=33:ln=36:ex=32"

# The Linux console has only 16 colours and no orange. Redefine
# its yellow palette slot to Basalt orange so the prompt, ls and
# fastfetch (all colour 33) show orange on the tty, not yellow.
if [ "$TERM" = "linux" ]; then
    printf '\033]P3ff5a00\033]Pbff7a33'
fi
