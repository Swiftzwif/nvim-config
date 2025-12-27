#!/bin/bash
# Neovim Configuration Installation Script

set -e

echo "🚀 Installing Neovim configuration..."

# Backup existing config
if [ -d "$HOME/.config/nvim" ]; then
    echo "📦 Backing up existing Neovim config"
    mv "$HOME/.config/nvim" "$HOME/.config/nvim.backup-$(date +%Y%m%d-%H%M%S)"
fi

# Create symlink
mkdir -p "$HOME/.config"
ln -sf "$(pwd)" "$HOME/.config/nvim"

echo "✅ Neovim config installed"
echo "📦 Installing plugins (first launch will take time)..."
echo "Run 'nvim' to complete setup"
