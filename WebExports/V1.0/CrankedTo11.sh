#!/bin/sh
printf '\033c\033]0;%s\a' CrankTo11
base_path="$(dirname "$(realpath "$0")")"
"$base_path/CrankedTo11.x86_64" "$@"
