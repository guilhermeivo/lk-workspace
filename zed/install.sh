#!/bin/sh

set -e

SOURCE="$(cd "$(dirname "$0")" && pwd)"
TARGET="$HOME/.config/zed"

mkdir -p "$HOME/.config"

if [ -L "$TARGET" ]; then
    echo "The symbolic link already exists: $TARGET"
    exit 0
fi

if [ -e "$TARGET" ]; then
    echo "Existing configuration found. Backing up content..."
    mv "$TARGET" "$TARGET.backup"
fi

ln -s "$SOURCE" "$TARGET"

echo "Zed configuration successfully linked!"
