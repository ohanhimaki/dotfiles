#!/usr/bin/env bash
# Restore the missing resources for the affected Terra RPM without changing /usr.
set -euo pipefail
[[ $(rpm -q --qf '%{VERSION}-%{RELEASE}' handy) == 0.10.2-2.fc44 ]] || {
    echo 'Korjaus koskee vain Handy-versiota 0.10.2-2.fc44.' >&2
    exit 1
}
prefix="$HOME/.local/opt/handy-0.10.2"
if [[ -f "$prefix/lib/Handy/resources/tray_idle.png" ]] && cmp -s /usr/bin/handy "$prefix/bin/handy"; then
    exit 0
fi
mkdir -p "$HOME/.local/opt"
tmp=$(mktemp -d "$HOME/.local/opt/handy.XXXXXXXX")
trap 'rm -rf -- "$tmp"' EXIT
cd "$tmp"
curl -fsSL https://codeload.github.com/cjpais/Handy/tar.gz/refs/tags/v0.10.2 -o handy.tar.gz
echo '9cc52dcbd16e6c4a71855b435b1196fb6a5da394c7d23aac81b33e31dd3ea69b  handy.tar.gz' | sha256sum -c -
mkdir -p app/bin app/lib/Handy
tar -xzf handy.tar.gz -C app/lib/Handy --strip-components=2 Handy-0.10.2/src-tauri/resources
cp /usr/bin/handy app/bin/
ln -s /usr/lib/Handy/*.so* app/lib/Handy/
[[ -s app/lib/Handy/resources/models/silero-vad-v6.2-F32.gguf ]]
if [[ -e "$prefix" || -L "$prefix" ]]; then
    mv -T "$prefix" "$prefix.backup-$(date +%Y%m%d-%H%M%S)-$$"
fi
mv -T app "$prefix"
