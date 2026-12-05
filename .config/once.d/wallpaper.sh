#!/bin/sh

wallpaper="$HOME/.art002e000192.jpg"
[ -f "$wallpaper" ] || curl https://www.nasa.gov/wp-content/uploads/2026/04/art002e000192.jpg -o "$wallpaper"
#[ -f "$HOME/.esoc0932a.jpg" ] || curl https://cdn.eso.org/images/large/eso0932a.jpg -o "$HOME/.esoc0932a.jpg"

case "$(uname -s)" in
	Darwin) osascript -e "tell application \"System Events\" to tell every desktop to set picture to POSIX file \"$wallpaper\"" ;;
	Linux) feh --bg-scale "$wallpaper" ;;
esac
