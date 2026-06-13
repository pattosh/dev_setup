#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$SCRIPT_DIR/.tmux.conf"
DEST="$HOME/.tmux.conf"

if ! command -v tmux &>/dev/null; then
    echo "tmux not found. Installing..."
    sudo apt-get install -y tmux
fi

if [[ ! -f "$SRC" ]]; then
    echo "Error: $SRC not found." >&2
    exit 1
fi

if [[ -f "$DEST" ]]; then
    read -rp "$DEST already exists. Overwrite? (Y/n) " answer
    answer="${answer:-Y}"
    if [[ ! "$answer" =~ ^[Yy]$ ]]; then
        echo "Skipping copy."
        exit 0
    fi
fi

cp "$SRC" "$DEST"
echo "Copied $SRC -> $DEST"

tmux source-file "$DEST"
echo "Sourced $DEST"
