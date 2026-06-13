#!/usr/bin/env bash

set -euo pipefail

FZF_DIR="$HOME/.fzf"

if [[ ! -d "$FZF_DIR" ]]; then
    echo "Cloning fzf..."
    git clone --depth 1 https://github.com/junegunn/fzf.git "$FZF_DIR"
else
    echo "fzf repo already present at $FZF_DIR, skipping clone."
fi

echo "Running fzf installer (key bindings + fuzzy completion)..."
"$FZF_DIR/install" --key-bindings --completion --update-rc

source ~/.bashrc
