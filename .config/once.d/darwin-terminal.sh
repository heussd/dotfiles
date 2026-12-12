#!/usr/bin/env bash
# Imports the embedded Terminal.app profile "Timm" and makes it the
# default and startup profile. Self-contained: the profile XML is embedded
# below, no external .terminal file is needed.
set -euo pipefail

[[ "$(uname -s)" == "Darwin" ]] || exit 0

PROFILE_NAME="Timm"
COLUMNS_COUNT=170
ROWS_COUNT=50

tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT
profile_file="$tmp_dir/$PROFILE_NAME.terminal"

cat > "$profile_file" << 'PROFILE'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
	<key>Font</key>
	<data>
	YnBsaXN0MDDUAQIDBAUGBwpYJHZlcnNpb25ZJGFyY2hpdmVyVCR0b3BYJG9iamVjdHMS
	AAGGoF8QD05TS2V5ZWRBcmNoaXZlctEICVRyb290gAGkCwwVFlUkbnVsbNQNDg8QERIT
	FFZOU1NpemVYTlNmRmxhZ3NWTlNOYW1lViRjbGFzcyNALAAAAAAAABAQgAKAA18QD1Nh
	dWNlQ29kZVByb05GUNIXGBkaWiRjbGFzc25hbWVYJGNsYXNzZXNWTlNGb250ohkbWE5T
	T2JqZWN0CBEaJCkyN0lMUVNYXmdud36FjpCSlKartr/GyQAAAAAAAAEBAAAAAAAAABwA
	AAAAAAAAAAAAAAAAAADS
	</data>
	<key>FontAntialias</key>
	<true/>
	<key>FontWidthSpacing</key>
	<integer>1</integer>
	<key>columnCount</key>
	<integer>COLUMNS_PLACEHOLDER</integer>
	<key>rowCount</key>
	<integer>ROWS_PLACEHOLDER</integer>
	<key>ProfileCurrentVersion</key>
	<real>2.0899999999999999</real>
	<key>shellExitAction</key>
	<integer>1</integer>
	<key>UseBoldFonts</key>
	<false/>
	<key>name</key>
	<string>Timm</string>
	<key>type</key>
	<string>Window Settings</string>
	<key>useOptionAsMetaKey</key>
	<integer>2</integer>
</dict>
</plist>
PROFILE

sed -i '' \
  -e "s/COLUMNS_PLACEHOLDER/$COLUMNS_COUNT/" \
  -e "s/ROWS_PLACEHOLDER/$ROWS_COUNT/" \
  "$profile_file"

# Opening a .terminal file imports the profile (replacing one with the same
# name) and opens a window with it. Close that extra window afterwards and
# apply the profile to all windows that were already open.
osascript - "$PROFILE_NAME" "$profile_file" << 'APPLESCRIPT'
on run argv
	set profileName to item 1 of argv
	set profilePath to item 2 of argv
	tell application "Terminal"
		set initialWindows to id of every window
		do shell script "open " & quoted form of profilePath
		delay 1
		set default settings to settings set profileName
		set startup settings to settings set profileName
		set currentWindows to id of every window
		repeat with windowRef in currentWindows
			set windowID to contents of windowRef
			if initialWindows does not contain {windowID} then
				close window id windowID
			else
				set current settings of every tab of window id windowID to settings set profileName
			end if
		end repeat
	end tell
end run
APPLESCRIPT

# Do not restore previous sessions
defaults write com.apple.Terminal NSQuitAlwaysKeepsWindows -bool false

# Profile must have been opened before
#defaults write com.apple.Terminal "Default Window Settings" "Timm"
#defaults write com.apple.Terminal "Startup Window Settings" "Timm"
