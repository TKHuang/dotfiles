typeset -gU path fpath
export GOPATH="$HOME/go" BUN_INSTALL="$HOME/.bun"
# Keep Node available for tools without creating a new fnm shell on every launch.
path=(
  "$BUN_INSTALL"/bin(N-/) ~/.local/bin(N-/)
  ~/.local/share/fnm/aliases/default/bin(N-/)
  ~/.claude-code-router/bin(N-/) ~/.grok/bin(N-/) ~/.omlx/bin(N-/)
  ~/.browser-use/bin(N-/) ~/.dotfiles/bin(N-/) "$GOPATH"/bin(N-/)
  /opt/homebrew/opt/llvm/bin(N-/) /opt/homebrew/bin(N-/) /usr/local/bin(N-/)
  ${path:#*/fnm_multishells/*} ~/.fzf/bin(N-/)
)
