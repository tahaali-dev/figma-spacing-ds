#!/bin/sh
# Install only the skill and its case-sensitive Claude Code shortcut.
set -eu

case "$#:${1-}" in
  1:--user) root="${HOME:?HOME is required}/.claude" ;;
  2:--project)
    if [ ! -d "$2" ]; then
      printf 'Project directory does not exist: %s\n' "$2" >&2
      exit 1
    fi
    root=$(CDPATH= cd -- "$2" && pwd)/.claude ;;
  *) printf 'Usage: sh install.sh --user | --project PATH\n' >&2
     exit 2 ;;
esac

src=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)/.claude
set -- skills/spacing-ds/SKILL.md commands/Spacing-DS.md

# Check both destinations before copying either file.
for file do
  if [ ! -s "$src/$file" ]; then
    printf 'Missing source file: %s\n' "$src/$file" >&2
    exit 1
  fi
  target="$root/$file"
  if [ -L "$target" ] || { [ -e "$target" ] && ! cmp -s "$src/$file" "$target"; }; then
    printf 'Existing file needs review. No files changed: %s\n' "$target" >&2
    exit 1
  fi
done

mkdir -p "$root/skills/spacing-ds" "$root/commands"
for file do
  if [ ! -e "$root/$file" ]; then
    (set -C; cat "$src/$file" > "$root/$file")
  fi
  cmp -s "$src/$file" "$root/$file"
done
printf 'Spacing-DS is ready in %s\n' "$root"
printf 'In Claude Code, run /Spacing-DS followed by your Figma Design link.\n'
