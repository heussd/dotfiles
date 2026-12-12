#!/bin/sh
# Set default apps for file types with utiluti (https://github.com/scriptingosx/utiluti).
set -eu

command -v utiluti > /dev/null 2>&1 || brew install utiluti

# openwith <bundle-id> <ext>...
openwith() {
  app=$1
  shift
  for ext in "$@"; do
    utiluti type set --extension "$ext" "$app"
  done
}

openwith com.microsoft.VSCode xml yml yaml Dockerfile Makefile java kt js jsx log tex txt json cls sh md
utiluti type set public.plain-text com.microsoft.VSCode
utiluti type set public.text com.microsoft.VSCode
