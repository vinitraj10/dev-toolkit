#!/bin/bash
# dev-toolkit installer
# Symlinks oh-my-zsh plugins into your local oh-my-zsh custom directory

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
OMZ_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

echo "Installing dev-toolkit plugins..."

# Install oh-my-zsh plugins
for plugin_dir in "$SCRIPT_DIR"/oh-my-zsh/plugins/*/; do
  plugin_name=$(basename "$plugin_dir")
  target="$OMZ_CUSTOM/plugins/$plugin_name"

  if [ -e "$target" ]; then
    echo "  ⏭  $plugin_name — already exists, skipping"
  else
    ln -s "$plugin_dir" "$target"
    echo "  ✅ $plugin_name — installed"
  fi
done

echo ""
echo "Done! Add the following to your plugins=() in ~/.zshrc:"
echo ""
for plugin_dir in "$SCRIPT_DIR"/oh-my-zsh/plugins/*/; do
  echo "  $(basename "$plugin_dir")"
done
echo ""
echo "Then run: source ~/.zshrc"
