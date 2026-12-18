ssh() {
  if [[ "$TERM" == "xterm-ghostty" ]]; then
    local terminfo_b64
    terminfo_b64=$(infocmp -x xterm-ghostty 2>/dev/null | base64)
    if [[ -n "$terminfo_b64" ]]; then
      command ssh -t "$@" "echo '${terminfo_b64}' | base64 -d 2>/dev/null | tic -x - 2>/dev/null; exec \$SHELL -l"
      return
    fi
  fi
  command ssh "$@"
}
