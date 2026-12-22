#!/usr/bin/env bash
# Terra's 0.10.2-2 RPM lacks the tray icons, sounds and voice activity model.
set -eu
prefix="$HOME/.local/opt/handy-0.10.2"
if [[ -x "$prefix/bin/handy" && ! -f /usr/lib/Handy/resources/tray_idle.png ]] &&
    cmp -s /usr/bin/handy "$prefix/bin/handy"; then
    exec "$prefix/bin/handy" "$@"
fi
exec handy "$@"
