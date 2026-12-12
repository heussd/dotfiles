#!/bin/sh

#defaults write com.apple.Dock autohide -bool true
#defaults write com.apple.Dock autohide-delay -float 0.0001
#defaults write com.apple.dock autohide-time-modifier -float 0.25
#defaults write com.apple.dock magnification -bool false
#defaults write com.apple.dock tilesize -int 42
#defaults write com.apple.dock largesize -float 128
#defaults write com.apple.Dock size-immutable -bool true
#defaults write com.apple.Dock contents-immutable -bool true
#defaults write com.apple.dock show-recents -bool true
#defaults write com.apple.dock show-recent-count -int 3

defaults write com.apple.dock persistent-apps -array
while read -r package; do
  case "$package" in
    "~"*) app="$HOME${package#\~}" ;;
    *) app="$package" ;;
  esac
  if [ -d "$app.app" ]; then
    echo "$app.app"
    defaults write com.apple.dock persistent-apps -array-add "<dict><key>tile-data</key><dict><key>file-data</key><dict><key>_CFURLString</key><string>$app.app</string><key>_CFURLStringType</key><integer>0</integer></dict></dict></dict>"
  fi
done < dock.txt
killall Dock
