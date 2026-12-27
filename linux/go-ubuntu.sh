#!/usr/bin/env bash
set -euo pipefail

root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
source "$root/scripts/bootstrap-common.sh"
ALLOW_DESKTOP_ARGS=true
parse_setup_args "$@"
source /etc/os-release
[[ $ID == ubuntu ]] && ! is_wsl || { echo "Ubuntu desktop required." >&2; exit 1; }

# Keep work installations on the shared APT path.
if [[ $PROFILE == home ]]; then
    export DOTFILES_MISE_NVIM=true
    export DOTFILES_NIX_WEZTERM=true
    export DOTFILES_MISE_LIKEC4=true
fi
exec bash "$root/linux/go-mint.sh" "$@"
