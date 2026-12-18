#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
if ! command -v brew >/dev/null; then
  if [[ ! -x /opt/homebrew/bin/brew ]]; then
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  fi
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi
brew bundle --file ./Brewfile
if [[ ! -e "$HOME/antigen" ]]; then
  git clone https://github.com/zsh-users/antigen.git "$HOME/antigen"
fi
test -r "$HOME/antigen/antigen.zsh"
fnm install 24.20.0
fnm default 24.20.0
./install-configs.sh
