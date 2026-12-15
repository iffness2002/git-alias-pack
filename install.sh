#!/bin/sh
set -eu

repo_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
target_dir="$HOME/.config/git"
target_config="$target_dir/gitconfig.inc"
target_guard="$target_dir/git-safe-push"
gitconfig="$HOME/.gitconfig"
marker="# managed by git-alias-pack"

mkdir -p "$target_dir"
cp "$repo_dir/gitconfig.inc" "$target_config"
cp "$repo_dir/bin/git-safe-push" "$target_guard"
chmod 0644 "$target_config"
chmod 0755 "$target_guard"

if [ ! -f "$gitconfig" ]; then
    : > "$gitconfig"
fi

if ! grep -Fq "$marker" "$gitconfig"; then
    {
        printf '\n%s\n' "$marker"
        printf '[include]\n'
        printf '    path = "%s"\n' "$target_config"
    } >> "$gitconfig"
fi

printf 'installed include in %s\n' "$gitconfig"
printf 'next: git aliases\n'
