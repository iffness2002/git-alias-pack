#!/bin/sh
set -eu

repo_dir=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' 0 1 2 15

HOME="$tmp/home"
export HOME
mkdir -p "$HOME"

sh "$repo_dir/install.sh" >/dev/null
guard="$HOME/.config/git/git-safe-push"
gitconfig="$HOME/.gitconfig"

grep -Fq "# managed by git-alias-pack" "$gitconfig"
grep -Fq "gitconfig.inc" "$gitconfig"

set +e
sh "$guard" --force >"$tmp/force.out" 2>"$tmp/force.err"
force_code=$?
set -e
[ "$force_code" -eq 2 ]
grep -Fq "refusing --force" "$tmp/force.err"

git init -q "$tmp/repo"
git -C "$tmp/repo" symbolic-ref HEAD refs/heads/main
cd "$tmp/repo"

set +e
sh "$guard" --dry-run >"$tmp/main.out" 2>"$tmp/main.err"
main_code=$?
set -e
[ "$main_code" -eq 3 ]
grep -Fq "protected branch main" "$tmp/main.err"

git symbolic-ref HEAD refs/heads/release/notes
sh "$guard" --dry-run origin release/notes >"$tmp/dry.out"
grep -Fq "dry run: git push --force-with-lease origin release/notes" "$tmp/dry.out"

printf 'smoke tests passed\n'
