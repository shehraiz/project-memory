#!/usr/bin/env bash
# ─────────────────────────────────────────────
# init-memory.sh
# Bootstrap a fresh .memory/ folder for any project
# Usage: ./init-memory.sh [project-name]
# ─────────────────────────────────────────────

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_NAME="${1:-$(basename "$(pwd)")}"
TARGET_DIR="$(pwd)/.memory"
TODAY="$(date +%Y-%m-%d)"

if [ -d "$TARGET_DIR" ]; then
  echo "⚠️  .memory/ already exists in this directory."
  read -rp "   Overwrite? (y/N): " confirm
  [[ "$confirm" =~ ^[Yy]$ ]] || { echo "Aborted."; exit 0; }
  rm -rf "$TARGET_DIR"
fi

cp -r "$SCRIPT_DIR/.memory" "$TARGET_DIR"

sed -i.bak \
  -e "s|<!-- Project name -->|$PROJECT_NAME|" \
  -e "s|<!-- YYYY-MM-DD -->|$TODAY|" \
  "$TARGET_DIR/INDEX.md"
rm -f "$TARGET_DIR/INDEX.md.bak"

echo ""
echo "✅  Memory initialized for: $PROJECT_NAME"
echo "📂  Location: $TARGET_DIR"
echo ""
echo "   Files created:"
for f in "$TARGET_DIR"/*.md; do
  echo "   · $(basename "$f")"
done
echo ""
echo "   Next: reference .memory/SKILL.md in your Antigravity session"
echo ""
