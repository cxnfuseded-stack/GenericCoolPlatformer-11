#!/bin/sh
printf '\033c\033]0;%s\a' Platformer speed
base_path="$(dirname "$(realpath "$0")")"
"$base_path/Platformer speed.x86_64" "$@"
