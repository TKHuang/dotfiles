if (( $+commands[kubectl] )); then
  source <(kubectl completion zsh)
  compdef k=kubectl
fi
(( $+commands[orbctl] )) && source <(orbctl completion zsh)
