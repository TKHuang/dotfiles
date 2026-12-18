if [[ -o interactive && -t 2 ]] && (( $+commands[fortune] )); then
  fortune -s >&2
fi
