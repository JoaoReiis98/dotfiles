#!/bin/bash

DOTFILES_DIR="$HOME/dotfiles"
CONFIG_DIR="$HOME/.config"

APPS=(
  hypr
  nvim
  ghostty
  rofi
  tmux
  lazygit
  btop
  opencode
  quickshell
)

for app in "${APPS[@]}"; do
  target="$CONFIG_DIR/$app"
  source="$DOTFILES_DIR/$app"

  if [ -L "$target" ]; then
    echo "[skip] $app -> symlink already exists"
  elif [ -d "$target" ]; then
    echo "[warn] $app -> directory exists, replacing with symlink"
    rm -rf "$target"
    ln -s "$source" "$target"
    echo "[done] $app -> $source"
  else
    ln -s "$source" "$target"
    echo "[done] $app -> $source"
  fi
done

echo ""
echo "All dotfiles linked."