[[ "$(uname)" != "Linux" ]] && return

export XENVIRONMENT="${HOME}/.Xdefaults"

if command -v batcat &> /dev/null
then
    export MANROFFOPT="-c"
    export MANPAGER="sh -c 'col -bx | batcat -l man -p'"
fi

LS_COLORS=$LS_COLORS:'di=1;33:' ; export LS_COLORS

# eval `dircolors -b`
alias ls='ls --color'
alias free='free --wide --human'

# fzf via vim-plug
if [[ ! "$PATH" == *$HOME/.vim/plugged/fzf/bin* ]]; then
    export PATH="${PATH:+${PATH}:}$HOME/.vim/plugged/fzf/bin"
fi
[[ $- == *i* ]] && source "$HOME/.vim/plugged/fzf/shell/completion.bash" 2> /dev/null
source "$HOME/.vim/plugged/fzf/shell/key-bindings.bash"
