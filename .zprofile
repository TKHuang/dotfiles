export BROWSER=open EDITOR=vim VISUAL=vim PAGER=less
export LANG="${LANG:-en_US.UTF-8}" DO_NOT_TRACK=1
export LESS='-F -g -i -M -R -S -w -X -z-4'
typeset -gU cdpath fpath mailpath path
path=(/usr/local/{bin,sbin} $path)
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi
if (( $+commands[lesspipe] )); then
  export LESSOPEN="| /usr/bin/env $commands[lesspipe] %s 2>&-"
elif (( $+commands[lesspipe.sh] )); then
  export LESSOPEN="| /usr/bin/env $commands[lesspipe.sh] %s 2>&-"
fi
[[ ! -r ~/.orbstack/shell/init.zsh ]] || source ~/.orbstack/shell/init.zsh
path=(/opt/local/{bin,sbin}(N-/) $path /Applications/Obsidian.app/Contents/MacOS(N-/))
source "$HOME/.dotfiles/path.zsh"
