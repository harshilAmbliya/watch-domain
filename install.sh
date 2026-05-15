#!/usr/bin/env bash
# watch-domain skill installer — Linux / macOS
set -e

SKILL_NAME="watch-domain"
SOURCE_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET_DIR="$HOME/.claude/skills/$SKILL_NAME"

echo "Installing $SKILL_NAME skill..."

# Create target directory
mkdir -p "$TARGET_DIR"

# Copy SKILL.md
cp "$SOURCE_DIR/SKILL.md" "$TARGET_DIR/"

# Copy reference folder (examples, dos/don'ts)
cp -r "$SOURCE_DIR/reference" "$TARGET_DIR/"

echo "✔ Skill installed to: $TARGET_DIR"
echo ""
echo "To use, start a prompt with: /$SKILL_NAME"
