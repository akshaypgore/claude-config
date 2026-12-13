#!/usr/bin/env bash
set -euo pipefail

REPO="$HOME/custom-settings/claude-config"
DEST="$HOME/.claude"
cd "$REPO"

# link <path-in-repo> <path-in-~/.claude>
link() {
  local src="$REPO/$1" dst="$DEST/$2"
  if [[ -e "$dst" && ! -L "$dst" ]]; then
    echo "skip: $dst exists and is not a symlink" >&2
    return
  fi
  ln -sfn "$src" "$dst"
}

for f in CLAUDE.md settings.json commands agents; do
  link "$f" "$f"
done

# skills: link each skill folder, so ~/.claude/skills stays a real directory (it also holds synced/)
mkdir -p "$DEST/skills"
for d in skills/*/; do
  [[ -d $d ]] || continue
  name=$(basename "$d")
  link "skills/$name" "skills/$name"
done
