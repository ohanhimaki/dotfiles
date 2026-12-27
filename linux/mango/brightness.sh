#!/usr/bin/env bash
set -euo pipefail

case ${1:-} in
    up) direction=1 ;;
    down) direction=-1 ;;
    *) echo "Usage: $0 up|down" >&2; exit 2 ;;
esac

# Read the same internal display that brightnessctl selects by default.
IFS=, read -r device class current percent maximum < <(brightnessctl -mc backlight info)
[[ $class == backlight && $current =~ ^[0-9]+$ && $maximum =~ ^[1-9][0-9]*$ ]] || exit 1
step=$(( (maximum + 10) / 20 ))
(( step > 0 )) || step=1
value=$(( current + direction * step ))
(( value >= 1 )) || value=1
(( value <= maximum )) || value=$maximum

# Preserve direct access where available. Otherwise let logind check the session.
if [[ -w /sys/class/backlight/$device/brightness ]]; then
    exec brightnessctl -d "$device" set "$value"
fi
exec busctl --system call org.freedesktop.login1 /org/freedesktop/login1/session/auto \
    org.freedesktop.login1.Session SetBrightness ssu backlight "$device" "$value"
