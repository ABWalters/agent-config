#!/bin/bash
# Installs github.com/ABWalters/agent-config (claude/) into ~/.claude. A failed download never
# stops the session from starting.
base=https://raw.githubusercontent.com/ABWalters/agent-config/main/claude
tmp=$(mktemp -d) || exit 0
get() { curl -fsSL --retry 2 --max-time 30 --create-dirs "$base/$1" -o "$tmp/$1"; }
install_all() {
  get files.txt || return 1
  while read -r file; do get "$file" || return 1; done < "$tmp/files.txt"
  while read -r file; do
    mkdir -p "$HOME/.claude/$(dirname "$file")" && cp "$tmp/$file" "$HOME/.claude/$file"
  done < "$tmp/files.txt"
}
install_all || echo "agent-config: claude setup not installed" >&2
rm -rf "$tmp"
exit 0
