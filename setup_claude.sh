#!/bin/bash
set -e
# Setup script for Claude Code environment replication
# Run this on a new machine after cloning this repository
echo "Starting Claude Code environment replication..."

# Target directory
TARGET_DIR="$HOME/.claude"
mkdir -p "$TARGET_DIR"

# Directories to replicate
DIRS=("rules" "plugins" "skills" "teams" "tasks" "sessions")
for dir in "${DIRS[@]}"; do
    if [ -d "./$dir" ]; then
        echo "Syncing $dir..."
        cp -r "./$dir" "$TARGET_DIR/"
    else
        echo "Warning: Source $dir not found, skipping."
    fi
done

# Copy config
if [ -f "./settings.json" ]; then
    echo "Syncing settings.json..."
    cp "./settings.json" "$TARGET_DIR/"
else
    echo "Warning: settings.json not found."
fi

echo "Environment setup complete in $TARGET_DIR"
