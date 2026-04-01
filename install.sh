#!/usr/bin/env bash
set -euo pipefail

SKILL_DIR="${OPENCLAW_SKILLS_DIR:-$HOME/.openclaw/skills}"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Installing OpenClaw skills to: $SKILL_DIR"
mkdir -p "$SKILL_DIR"

installed=0
for skill_path in "$SCRIPT_DIR"/skills/*/; do
  [ -f "$skill_path/SKILL.md" ] || continue
  name="$(basename "$skill_path")"
  target="$SKILL_DIR/$name"
  
  if [ -d "$target" ]; then
    echo "  ↻ $name (updating)"
    rm -rf "$target"
  else
    echo "  + $name"
  fi
  
  cp -r "$skill_path" "$target"
  installed=$((installed + 1))
done

echo ""
echo "✅ Installed $installed skills."
echo ""
echo "Verify with: openclaw skills check"
