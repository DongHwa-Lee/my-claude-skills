#!/usr/bin/env bash
# Install every skill in ./skills into the Claude Code user skills folder.
# Usage: bash install.sh            (default target: ~/.claude/skills)
#        CLAUDE_SKILLS_DIR=/path bash install.sh
#        SKIP_SKILLS="skill-creator other" bash install.sh   (space-separated names to skip)
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/skills"
DEST="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
SKIP=" ${SKIP_SKILLS:-} "

log() { printf '%s %s\n' "[$(date '+%H:%M:%S')]" "$*"; }

if [ ! -d "$SRC" ]; then
  log "[ERROR] skills folder not found: $SRC" >&2
  exit 1
fi

mkdir -p "$DEST"
ok=0; fail=0; skip=0

for dir in "$SRC"/*/; do
  [ -d "$dir" ] || continue
  dir="${dir%/}"
  name="$(basename "$dir")"
  if [[ "$SKIP" == *" $name "* ]]; then
    log "[SKIP] $name (SKIP_SKILLS)"; skip=$((skip + 1)); continue
  fi
  if [ ! -f "$dir/SKILL.md" ]; then
    log "[SKIP] $name (no SKILL.md)"; skip=$((skip + 1)); continue
  fi
  # Copy to a temp folder first, then swap, so a failed copy never leaves a half-installed skill.
  tmp="$DEST/.${name}.tmp.$$"
  rm -rf "$tmp"
  if cp -R "$dir" "$tmp"; then
    rm -rf "${DEST:?}/$name"          # removes an old folder, or only the link if it is a symlink
    mv "$tmp" "$DEST/$name"
    log "[OK]   $name"; ok=$((ok + 1))
  else
    rm -rf "$tmp"
    log "[FAIL] $name"; fail=$((fail + 1))
  fi
done

log "Done: $ok installed, $fail failed, $skip skipped -> $DEST"
[ "$fail" -eq 0 ]
