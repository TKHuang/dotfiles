#!/bin/bash
set -eu

dotfiles_dir="$(cd "$(dirname "$0")" && pwd)"
mode=shell
if [[ ${1:-} == --upstream ]]; then
    mode=upstream
    shift
fi
config_home="${1:-$HOME}"

if [[ "$config_home" != /* ]]; then
    echo "The configuration home must be an absolute path." >&2
    exit 1
fi

link_config() {
    local config_source="$1"
    local config_target="$2"
    local config_backup

    if [[ -L "$config_target" && "$(readlink "$config_target")" == "$config_source" ]]; then
        return
    fi

    if [[ -d "$config_target" ]]; then
        echo "Refusing to replace a directory: $config_target" >&2
        exit 1
    fi

    if [[ -e "$config_target" || -L "$config_target" ]]; then
        config_backup="$(mktemp "${config_target}.before-dotfiles.XXXXXX")"
        if [[ -e "$config_target" ]]; then
            cp -pL "$config_target" "$config_backup"
            chmod 600 "$config_backup"
            rm "$config_target"
        else
            mv "$config_target" "$config_backup"
        fi
        echo "Preserved existing configuration: $config_backup"
    fi

    ln -s "$config_source" "$config_target"
}

if [[ $mode == shell ]]; then
    # Rebuild pre-migration compiled scripts and completion caches on next startup.
    for cache in .zshrc.zwc .antigenrc.zwc .antigen/init.zsh .antigen/init.zsh.zwc .antigen/.zcompdump .antigen/.zcompdump.zwc; do
        if [[ -f "$config_home/$cache" && ! -L "$config_home/$cache" ]]; then
            rm -f "$config_home/$cache"
        fi
    done
    mkdir -p "$config_home/.config/git" "$config_home/.config/btop" "$config_home/.ssh"
    chmod 700 "$config_home/.ssh"
    for name in .zshenv .zprofile .zshrc .zlogin .zlogout .antigenrc .tmux.conf .tmux.conf.local .vimrc .tarignore; do
        link_config "$dotfiles_dir/$name" "$config_home/$name"
    done
    link_config "$dotfiles_dir/config/starship.toml" "$config_home/.config/starship.toml"
    link_config "$dotfiles_dir/config/git/global-ignore" "$config_home/.gitignore"
    link_config "$dotfiles_dir/config/git/ignore" "$config_home/.config/git/ignore"
    link_config "$dotfiles_dir/config/btop/btop.conf" "$config_home/.config/btop/btop.conf"
    cursor="$config_home/Library/Application Support/Cursor/User"
    bar="$config_home/.config/sketchybar"
    mkdir -p "$cursor/snippets" "$bar/plugins"
    link_config "$dotfiles_dir/config/cursor/keybindings.json" "$cursor/keybindings.json"
    for file in "$dotfiles_dir"/config/cursor/snippets/*.json; do
        link_config "$file" "$cursor/snippets/${file##*/}"
    done
    link_config "$dotfiles_dir/config/sketchybar/sketchybarrc" "$bar/sketchybarrc"
    for file in "$dotfiles_dir"/config/sketchybar/plugins/*.sh; do
        link_config "$file" "$bar/plugins/${file##*/}"
    done

    # Keep private hosts and Git identity local, including future edits.
    if [[ ! -e "$config_home/.gitconfig" && ! -L "$config_home/.gitconfig" ]]; then
        (umask 077; printf '[include]\n    path = ~/.dotfiles/config/git/config\n' > "$config_home/.gitconfig")
    fi
    if [[ ! -e "$config_home/.ssh/config" && ! -L "$config_home/.ssh/config" ]]; then
        (umask 077; echo 'Include ~/.dotfiles/ssh/common' > "$config_home/.ssh/config")
    fi
    exit 0
fi

mkdir -p "$config_home/.ssh"
chmod 700 "$config_home/.ssh"

link_config "$dotfiles_dir/.gitconfig" "$config_home/.gitconfig"
link_config "$dotfiles_dir/ssh/config" "$config_home/.ssh/config"
chmod 600 "$config_home/.ssh/config"

# Share instructions with local fallback agents without discarding their files.
for instruction_path in .claude/CLAUDE.md .codex/AGENTS.md .config/amp/AGENTS.md; do
    instruction_target="$config_home/$instruction_path"
    mkdir -p "$(dirname "$instruction_target")"
    link_config "$dotfiles_dir/ai/AGENTS.md" "$instruction_target"
done

# Keep personal identity outside the repository and preserve existing overrides.
local_git_config="$config_home/.gitconfig.local"
if [[ ! -e "$local_git_config" ]]; then
    (umask 077; touch "$local_git_config")
fi
for identity_key in user.name user.email user.signingkey; do
    if ! git config --file "$local_git_config" --get "$identity_key" >/dev/null; then
        printf 'Configure your local Git identity: git config --file "%s" %s "VALUE"\n' "$local_git_config" "$identity_key"
    fi
done
