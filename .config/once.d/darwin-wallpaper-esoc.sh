#!/bin/sh

wallpaper="$HOME/.eso0932a.tif"
[ -f "$wallpaper" ] || curl "https://cdn.eso.org/images/original/eso0932a.tif" -o "$wallpaper"

osascript -e "tell application \"System Events\" to tell every desktop to set picture to POSIX file \"$wallpaper\""
