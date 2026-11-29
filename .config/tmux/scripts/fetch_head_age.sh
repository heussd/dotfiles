#!/bin/sh

file="$HOME/.dotfiles-bare-repo/FETCH_HEAD"

if [ ! -f "$file" ]; then
  printf '?\n'
  printf 'fetch_head_age.sh: file not found: %s\n' "$file" >&2
  exit 1
fi

case "$(uname -s 2>/dev/null)" in
  Darwin) mtime=$(stat -f '%m' "$file") ;;
  Linux)  mtime=$(stat -c '%Y' "$file") ;;
  *)
    printf '?\n'
    printf 'fetch_head_age.sh: unsupported operating system\n' >&2
    exit 1
    ;;
esac

now=$(date +%s)
case "$mtime" in
  '' | *[!0-9]*)
    printf '?\n'
    printf 'fetch_head_age.sh: unable to read file modification time\n' >&2
    exit 1
    ;;
esac
case "$now" in
  '' | *[!0-9]*)
    printf '?\n'
    printf 'fetch_head_age.sh: unable to read file modification time\n' >&2
    exit 1
    ;;
esac

days=$(((now - mtime) / 86400))
[ "$days" -lt 0 ] && days=0

if [ "$days" -ge 9 ]; then
  display='9d+'
else
  display="${days}d"
fi

if [ "$days" -gt 6 ]; then
  color='#ef476f'
elif [ "$days" -ge 3 ]; then
  color='#ffb145'
else
  color='default'
fi

printf '#[fg=%s]%s#[default]\n' "$color" "$display"
