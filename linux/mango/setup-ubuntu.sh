#!/usr/bin/env bash
set -euo pipefail

dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
source "$dir/../../scripts/bootstrap-common.sh"
parse_setup_args "$@"
source /etc/os-release
[[ $ID == ubuntu && $(uname -m) == x86_64 && $EUID != 0 ]] && ! is_wsl || {
    echo 'Run as a normal Ubuntu x86_64 desktop user.' >&2
    exit 1
}

desktop="$HOME/.local/share/dotfiles-desktop"
target=mango-session.target
if [[ $SYMLINKS_ONLY == false ]]; then
    package=default
    if [[ $PROFILE == home ]]; then package=home; fi
    nix --extra-experimental-features 'nix-command flakes' build \
        "path:$(realpath "$dir/../nix")#$package" --out-link "$desktop"
    test -r "$desktop/lib/gbm/dri_gbm.so"
    test -r "$desktop/share/glvnd/egl_vendor.d/50_mesa.json"
    env -u DBUS_SESSION_BUS_ADDRESS "$desktop/bin/mango" -c "$dir/config.conf" -p
    "$desktop/bin/noctalia" --version
    command -v wezterm >/dev/null
    sudo apt-get install -y --no-remove rofi swaylock swayidle wdisplays wtype mate-polkit xdg-desktop-portal-wlr xdg-desktop-portal-gtk grim slurp desktop-file-utils xwayland wl-clipboard brightnessctl playerctl wireplumber nautilus
    test -x /usr/libexec/polkit-mate-authentication-agent-1
    # DesktopNames is a GDM session key outside the application entry spec.
    check_dir=$(mktemp -d)
    sed "/^DesktopNames=/d" "$dir/dotfiles-mango.desktop" > "$check_dir/session.desktop"
    desktop-file-validate "$check_dir/session.desktop"
    unlink "$check_dir/session.desktop"
    rmdir "$check_dir"
fi

# Share the backup and linking logic with Fedora without installing RPMs.
bash "$dir/setup-fedora.sh" "-$PROFILE" --symlinks-only
unit="${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user/$target"
if [[ -f "$desktop/share/systemd/user/$target" ]]; then
    link_config "$desktop/share/systemd/user/$target" "$unit"
fi
if [[ $SYMLINKS_ONLY == true ]]; then exit 0; fi

systemctl --user daemon-reload
systemctl --user cat "$target" >/dev/null
"$desktop/bin/noctalia" config validate "${NOCTALIA_CONFIG_HOME:-${XDG_CONFIG_HOME:-$HOME/.config}}/noctalia"
sudo install -D --backup=numbered -m 755 "$dir/dotfiles-mango-session" /usr/local/bin/dotfiles-mango-session
sudo install -D --backup=numbered -m 644 "$dir/dotfiles-mango.desktop" /usr/share/wayland-sessions/dotfiles-mango.desktop
echo "Ready for login testing. Select MangoWC + Noctalia in GDM."
