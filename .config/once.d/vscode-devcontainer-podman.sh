#!/bin/sh

settings="$HOME/Library/Application Support/Code/User/settings.json"

mkdir -p "${settings%/*}"
[ -s "$settings" ] || echo "{}" > "$settings"

updated=$(jq -e '
	. + {
		"dev.containers.dockerPath": "podman",
		"dev.containers.dockerComposePath": "podman compose"
	}
' "$settings") \
  && printf '%s\n' "$updated" > "$settings"
