# Load interactive integrations only after paths and completion providers are ready.
export DOTFILES="$HOME/.dotfiles"
export LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8 EDITOR=vim COPYFILE_DISABLE=1
[[ ! -s ~/.config/envman/load.sh ]] || source ~/.config/envman/load.sh
source "$DOTFILES/path.zsh"

HIST_STAMPS="dd/mm/yyyy"
export ZSH="$HOME/.antigen/bundles/robbyrussell/oh-my-zsh"
ZSH_CUSTOM="$DOTFILES"
fpath=("$DOTFILES/completions" ~/.grok/completions/zsh(N-/) /opt/homebrew/share/zsh/site-functions(N-/) $fpath)
if [[ -r ~/antigen/antigen.zsh ]]; then
  source ~/antigen/antigen.zsh
  antigen init ~/.antigenrc
  # Cached Antigen normally defers compinit until the first prompt.
  if (( ${precmd_functions[(I)_antigen_compinit]} )); then
    _antigen_compinit
  fi
fi
if (( ! $+functions[compdef] )); then
  autoload -Uz compinit && compinit -i
fi

source "$DOTFILES/functions.zsh"
source "$DOTFILES/aliases.zsh"
source "$DOTFILES/kubectl_aliases.zsh"
source "$DOTFILES/completions.zsh"

if (( $+commands[fzf] )); then
  [[ -t 0 && -z ${ZSH_EXECUTION_STRING:-} ]] && source <(fzf --zsh)
  export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
  export FZF_DEFAULT_OPTS="--height=70% --tmux=70% --style=full --preview 'fzf-preview.sh {}' --bind 'focus:transform-header:file --brief {}'"
fi
(( $+commands[zoxide] )) && eval "$(zoxide init --cmd j zsh)"
(( $+commands[starship] )) && eval "$(starship init zsh)"
