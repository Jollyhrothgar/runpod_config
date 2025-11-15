#!/usr/bin/env bash

# Setup script for minimal CLI environment
# Run this on a fresh runpod instance to get up and running quickly

set -e

echo "=========================================="
echo "Setting up minimal CLI environment"
echo "=========================================="
echo ""

# Function to backup existing files
backup_if_exists() {
    if [ -f "$HOME/$1" ]; then
        echo "  → Backing up existing $1 to $1.backup"
        cp "$HOME/$1" "$HOME/$1.backup"
    fi
}

# Backup existing configs
echo "Checking for existing configs..."
backup_if_exists .vimrc
backup_if_exists .tmux.conf
backup_if_exists .bashrc
echo ""

# Install configs
echo "Installing configs..."
cp .vimrc "$HOME/.vimrc"
echo "  ✓ Installed .vimrc"

cp .tmux.conf "$HOME/.tmux.conf"
echo "  ✓ Installed .tmux.conf"

# For bashrc, append if it exists, otherwise copy
if [ -f "$HOME/.bashrc" ]; then
    echo "" >> "$HOME/.bashrc"
    echo "# Minimal config from runpod-config" >> "$HOME/.bashrc"
    cat .bashrc >> "$HOME/.bashrc"
    echo "  ✓ Appended to .bashrc"
else
    cp .bashrc "$HOME/.bashrc"
    echo "  ✓ Installed .bashrc"
fi
echo ""

echo "=========================================="
echo "✓ Setup complete!"
echo "=========================================="
echo ""
echo "Next steps:"
echo "  1. Start new shell: exec bash"
echo "  2. Launch tmux: tmux"
echo "  3. Start coding!"
echo ""
echo "Optional: Install dependencies if not present:"
echo "  Ubuntu/Debian: apt-get update && apt-get install -y vim tmux git"
echo "  RHEL/CentOS:   yum install -y vim tmux git"
echo ""
