#!/bin/bash
set -e
echo "Starting environment replication..."
# Essential dirs
TARGET_DIR="$HOME/.claude-env-replicate"
mkdir -p "$TARGET_DIR"

DIRS=("rules" "plugins" "skills" "teams" "tasks")
for dir in "${DIRS[@]}"; do
    if [ -d "$HOME/.claude/$dir" ]; then
        echo "Copying $dir..."
        cp -r "$HOME/.claude/$dir" "$TARGET_DIR/"
    fi
done
cp "$HOME/.claude/settings.json" "$TARGET_DIR/"
echo "Environment replicated to $TARGET_DIR"
