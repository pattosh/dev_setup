#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> Setting up tmux..."
bash "$SCRIPT_DIR/tmux/install.sh"

echo ""
echo "==> Setting up fzf..."
bash "$SCRIPT_DIR/fzf/install.sh"
