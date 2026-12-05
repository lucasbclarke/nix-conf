#!/usr/bin/env bash
set -euo pipefail

dir="$HOME/Pictures"
mkdir -p "$dir"

geometry=$(slurp) || exit 0
file="$dir/screenshot-$(date +'%Y-%m-%d-%H-%M-%S').png"

grim -g "$geometry" "$file"
wl-copy --type image/png < "$file"
