#!/bin/sh

# Merge settings.json into VS Code and Cursor user settings
for dir in "$HOME/Library/Application Support/Code/User" "$HOME/Library/Application Support/Cursor/User"; do
  mkdir -p "$dir"
  [ -s "$dir/settings.json" ] || echo "{}" > "$dir/settings.json"
  jq -s add "$dir/settings.json" "$HOME/.config/vscode/settings.json" > "$dir/settings.json.tmp"
  mv "$dir/settings.json.tmp" "$dir/settings.json"
done
