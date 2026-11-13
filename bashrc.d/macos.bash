[[ "$(uname)" != "Darwin" ]] && return

export LSCOLORS="Gxfxcxdxbxegedabagacad"

if command -v bat &> /dev/null
then
    export MANROFFOPT="-c"
    export MANPAGER="sh -c 'col -bx | bat -l man -p'"
fi

alias ls='ls -G'

# Convert Markdown file to HTML and open in Vivaldi
openmarkdown() {
    local filename htmlfile
    filename=$(basename -- "${1%.*}")
    htmlfile="/tmp/${filename}_${RANDOM}.html"
    pandoc --from markdown --to html5 "$1" --css "$HOME/.config/pandoc/css/md.css" \
        --standalone --embed-resources > "$htmlfile"
    open -a Vivaldi "$htmlfile"
}

if type brew &>/dev/null
then
  HOMEBREW_PREFIX="$(brew --prefix)"
  if [[ -r "${HOMEBREW_PREFIX}/etc/profile.d/bash_completion.sh" ]]
  then
    source "${HOMEBREW_PREFIX}/etc/profile.d/bash_completion.sh"
  else
    for COMPLETION in "${HOMEBREW_PREFIX}/etc/bash_completion.d/"*
    do
      [[ -r "${COMPLETION}" ]] && source "${COMPLETION}"
    done
  fi
fi

# fzf via Homebrew
if [[ ! "$PATH" == */opt/homebrew/opt/fzf/bin* ]]; then
    PATH="${PATH:+${PATH}:}/opt/homebrew/opt/fzf/bin"
fi
[[ $- == *i* ]] && source "/opt/homebrew/opt/fzf/shell/completion.bash" 2> /dev/null
source "/opt/homebrew/opt/fzf/shell/key-bindings.bash"
