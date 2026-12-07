#!/bin/sh

wallpaper="$HOME/.art002e000192.jpg"
[ -f "$wallpaper" ] || curl https://www.nasa.gov/wp-content/uploads/2026/04/art002e000192.jpg -o "$wallpaper"

osascript -e "tell application \"System Events\" to tell every desktop to set picture to POSIX file \"$wallpaper\""
