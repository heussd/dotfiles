#!/bin/sh

open "$HOME/.config/macos/Timm.terminal"

# Profile must have been opened before
defaults write com.apple.Terminal "Default Window Settings" "Timm"
defaults write com.apple.Terminal "Startup Window Settings" "Timm"

# Do not restore previous sessions
defaults write com.apple.Terminal NSQuitAlwaysKeepsWindows -bool false
defaults write com.apple.TextEdit RichText -int 0
