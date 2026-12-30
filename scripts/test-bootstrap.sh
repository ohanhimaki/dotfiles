#!/usr/bin/env bash
# Offline behavior checks; all installs use a temporary HOME and mocked commands.
set -euo pipefail
REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
TEST_TMP=$(mktemp -d)
trap 'rm -rf -- "$TEST_TMP"' EXIT
export HOME="$TEST_TMP/home" TEST_LOG="$TEST_TMP/log" NVIM_LOG_FILE="$TEST_TMP/nvim.log" REPO
mkdir -p "$HOME"
source "$REPO/scripts/bootstrap-common.sh"

parse_setup_args -home --update
[[ "$PROFILE" == home && "$UPDATE" == true ]]
for args in '' '-home -work' '-home -home' '--symlinks-only' '-home --update --symlinks-only'; do
    if (parse_setup_args $args) >/dev/null 2>&1; then
        echo "Unexpected valid arguments: $args" >&2; exit 1
    fi
done

mkdir -p "$TEST_TMP/source/bin" "$TEST_TMP/target"
printf '#!/bin/sh\nexit 0\n' > "$TEST_TMP/source/bin/nvim"
chmod +x "$TEST_TMP/source/bin/nvim"
echo old > "$TEST_TMP/target/stale"
sudo() { "$@"; }
install_nvim_tree "$TEST_TMP/source" "$TEST_TMP/target"
[[ -x "$TEST_TMP/target/bin/nvim" && ! -e "$TEST_TMP/target/stale" ]]
compgen -G "$TEST_TMP/target.backup.*/stale" >/dev/null
sudo() {
    if [[ "$1" == cp ]]; then mkdir -p "${@: -1}"; return 1; fi
    "$@"
}
if install_nvim_tree "$TEST_TMP/source" "$TEST_TMP/target"; then exit 1; fi
[[ -x "$TEST_TMP/target/bin/nvim" ]]
compgen -G "$TEST_TMP/target.failed.*" >/dev/null
printf '#!/bin/sh\nexit 1\n' > "$TEST_TMP/source/bin/nvim"
if install_nvim_tree "$TEST_TMP/source" "$TEST_TMP/target"; then exit 1; fi
[[ -x "$TEST_TMP/target/bin/nvim" ]]

# Config-only runs must back up existing files and stay idempotent.
echo original > "$HOME/.bashrc"
AI_TARGETS=(.codex/AGENTS.md .copilot/copilot-instructions.md .claude/CLAUDE.md)
for target in "${AI_TARGETS[@]}"; do
    mkdir -p "$HOME/$(dirname "$target")"
    printf 'original %s\n' "$target" > "$HOME/$target"
done
printf 'keep settings\n' > "$HOME/.claude/settings.json"
mkdir -p "$HOME/.claude/skills/implement-ohan" "$HOME/.claude/skills/synced"
printf 'old copy\n' > "$HOME/.claude/skills/implement-ohan/SKILL.md"
ln -s "$REPO/ai-hommat/.agents/skills/removed-ohan" "$HOME/.claude/skills/removed-ohan"
mkdir -p "$HOME/.config/herdr"
printf 'original herdr\n' > "$HOME/.config/herdr/config.toml"
printf 'keep session\n' > "$HOME/.config/herdr/session.json"
ln -s "$REPO/git/.gitconfig_linux" "$HOME/.gitconfig"
bash "$REPO/bootstrap.sh" -work --symlinks-only >/dev/null
bash "$REPO/bootstrap.sh" -work --symlinks-only >/dev/null
bash "$REPO/bootstrap.sh" -home --symlinks-only >/dev/null
[[ -L "$HOME/.bashrc" && -L "$HOME/.config/nvim" ]]
# The old shared-config symlink becomes a machine-local file for `git config --global`.
[[ -L "${XDG_CONFIG_HOME:-$HOME/.config}/git/config" && -f "$HOME/.gitconfig" && ! -L "$HOME/.gitconfig" ]]
[[ $(cat "$HOME"/.bashrc.backup.*) == original ]]
for target in "${AI_TARGETS[@]}"; do
    [[ -L "$HOME/$target" ]]
    [[ $(readlink "$HOME/$target") == "$REPO/ai-hommat/shared-instructions.md" ]]
    cmp "$HOME/$target" "$REPO/ai-hommat/shared-instructions.md"
    backups=("$HOME/$target".backup.*)
    [[ ${#backups[@]} == 1 ]]
    [[ $(cat "${backups[0]}") == "original $target" ]]
done
[[ $(cat "$HOME/.claude/settings.json") == 'keep settings' ]]
# Claude skills: per-skill links, copies moved out of the skills dir, Claude's own entries kept.
[[ $(readlink "$HOME/.claude/skills/implement-ohan") == "$REPO/ai-hommat/.agents/skills/implement-ohan" ]]
[[ $(cat "$HOME"/.claude/skills-backup-*/implement-ohan/SKILL.md) == 'old copy' ]]
[[ -d "$HOME/.claude/skills/synced" && ! -L "$HOME/.claude/skills/removed-ohan" ]]
[[ $(readlink "$HOME/.config/herdr/config.toml") == "$REPO/herdr/config.toml" ]]
cmp "$HOME/.config/herdr/config.toml" "$REPO/herdr/config.toml"
herdr_backups=("$HOME/.config/herdr/config.toml".backup.*)
[[ ${#herdr_backups[@]} == 1 ]]
[[ $(cat "${herdr_backups[0]}") == 'original herdr' ]]
[[ $(cat "$HOME/.config/herdr/session.json") == 'keep session' ]]

# Mock downloads, package managers and privileged writes for full CLI branches.
sudo() {
    echo "sudo $*" >> "$TEST_LOG"
    # Model NodeSource's conflict with a separately requested npm package.
    if [[ "$1" == apt-get && " $* " == *' nodejs '* && " $* " == *' npm '* ]]; then return 1; fi
}
curl() {
    echo "curl $*" >> "$TEST_LOG"
    local out= arg
    while [[ $# -gt 0 ]]; do
        arg=$1; shift
        if [[ "$arg" == -o ]]; then out=$1; shift; fi
    done
    if [[ -n "$out" ]]; then
        printf '#!/bin/sh\nexit 0\n' > "$out"
    else
        echo '{"tag_name":"v1.0.0"}'
    fi
}
tar() {
    local dest= arg
    while [[ $# -gt 0 ]]; do
        arg=$1; shift
        if [[ "$arg" == -C ]]; then dest=$1; shift; fi
    done
    mkdir -p "$dest/nvim-linux-${MOCK_ARCH}/bin"
    printf '#!/bin/sh\nexit 0\n' > "$dest/nvim-linux-${MOCK_ARCH}/bin/nvim"
    chmod +x "$dest/nvim-linux-${MOCK_ARCH}/bin/nvim"
}
jq() { echo 1.0.0; }
unzip() { :; }
install() { echo "install $*" >> "$TEST_LOG"; }
rustup() { echo "rustup $*" >> "$TEST_LOG"; }
cargo() { echo "cargo $*" >> "$TEST_LOG"; }
nvim() { [[ "${MOCK_OLD_NVIM:-false}" == false ]]; }
dotnet() { echo '10.0.101 [mock/sdk]'; }
lazygit() { :; }
starship() { :; }
tree-sitter() { :; }
yazi() { :; }
ya() { :; }
dnf() { :; }
apt-get() { :; }
npm() {
    echo "npm $*" >> "$TEST_LOG"
    if [[ "$1" == --version ]]; then [[ "${MOCK_NPM_MISSING:-false}" == false ]]; return; fi
    return 0
}
likec4() { :; }
uname() { if [[ "$1" == -m ]]; then echo "$MOCK_ARCH"; else echo Linux; fi; }
export -f sudo curl tar jq unzip install rustup cargo nvim dotnet lazygit starship tree-sitter yazi ya dnf apt-get uname npm likec4
export MOCK_ARCH=x86_64
: > "$TEST_LOG"
bash "$REPO/bootstrap.sh" -work >/dev/null
! rg -q 'curl|cargo|rustup|npm install' "$TEST_LOG"
rg -q '^sudo dnf install .* fzf eza bat ' "$TEST_LOG"
# Mint's alternate executable name must work for subprocesses, without
# replacing an existing bat. Package installs remain mocked.
mkdir -p "$TEST_TMP/bin"
printf '#!/bin/sh\necho mock-batcat\n' > "$TEST_TMP/bin/batcat"
chmod +x "$TEST_TMP/bin/batcat"
command() {
    case "$*" in
        '-v bat') [[ -x "$HOME/.local/bin/bat" ]] && echo "$HOME/.local/bin/bat" ;;
        '-v batcat') echo "$TEST_TMP/bin/batcat" ;;
        *) builtin command "$@" ;;
    esac
}
export TEST_TMP
export -f command
bash "$REPO/bootstrap.sh" -work >/dev/null
[[ $(readlink "$HOME/.local/bin/bat") == "$TEST_TMP/bin/batcat" ]]
[[ $("$HOME/.local/bin/bat") == mock-batcat ]]
bash "$REPO/bootstrap.sh" -work >/dev/null
[[ $(readlink "$HOME/.local/bin/bat") == "$TEST_TMP/bin/batcat" ]]
unset -f command
# Simulate a missing CLI even if the maintenance machine has it installed.
command() { if [[ "$*" == '-v likec4' ]]; then return 1; else builtin command "$@"; fi; }
export -f command
: > "$TEST_LOG"
bash "$REPO/bootstrap.sh" -work >/dev/null
rg -Fq "npm install --global --prefix $HOME/.local --engine-strict likec4" "$TEST_LOG"
# Ubuntu home isolates LikeC4 from the distro Node version.
mise() { echo "mise $*" >> "$TEST_LOG"; }
export -f mise
: > "$TEST_LOG"
DOTFILES_MISE_LIKEC4=true bash "$REPO/bootstrap.sh" -work >/dev/null
rg -Fxq 'mise install node@24' "$TEST_LOG"
rg -Fxq "mise exec node@24 -- npm install --global --prefix $HOME/.local/share/likec4 --engine-strict likec4" "$TEST_LOG"
[[ $(readlink "$HOME/.local/bin/likec4") == "$REPO/scripts/likec4" ]]
unlink "$HOME/.local/bin/likec4"
unset -f mise command
for arch in x86_64 arm64; do
    export MOCK_ARCH=$arch
    : > "$TEST_LOG"
    bash "$REPO/bootstrap.sh" -work --update >/dev/null
    rg -q "nvim-linux-$arch.tar.gz" "$TEST_LOG"
    rg -q "Linux_$arch.tar.gz" "$TEST_LOG"
    rg -q 'rustup update' "$TEST_LOG"
    rg -Fq "npm install --global --prefix $HOME/.local --engine-strict likec4" "$TEST_LOG"
    rg -q 'cargo install tree-sitter-cli --locked' "$TEST_LOG"
    rg -q 'dotnet-install.sh' "$TEST_LOG"
    ! rg -q 'codex/install.sh' "$TEST_LOG"
done
unset -f dnf
# Hide a real host dnf as well, so the APT simulation works on Fedora.
command() { if [[ "$*" == '-v dnf' ]]; then return 1; else builtin command "$@"; fi; }
export -f command
: > "$TEST_LOG"
bash "$REPO/bootstrap.sh" -work --update >/dev/null
rg -q 'sudo apt-get update' "$TEST_LOG"
rg -q 'sudo apt-get install' "$TEST_LOG"
rg -q '^sudo apt-get install .* fzf eza bat ' "$TEST_LOG"
! rg -q '^sudo apt-get install .*\bnpm\b' "$TEST_LOG"
export MOCK_NPM_MISSING=true
: > "$TEST_LOG"
bash "$REPO/bootstrap.sh" -work >/dev/null
rg -q '^sudo apt-get install -y npm$' "$TEST_LOG"
export MOCK_NPM_MISSING=false
unset -f command
export MOCK_OLD_NVIM=true MOCK_ARCH=x86_64
: > "$TEST_LOG"
bash "$REPO/bootstrap.sh" -work >/dev/null
rg -q 'nvim-linux-x86_64.tar.gz' "$TEST_LOG"
export MOCK_OLD_NVIM=false
unset -f ya
command() { if [[ "$*" == '-v ya' ]]; then return 1; else builtin command "$@"; fi; }
export -f command
: > "$TEST_LOG"
bash "$REPO/bootstrap.sh" -work >/dev/null
rg -q 'yazi-x86_64-unknown-linux-gnu.zip' "$TEST_LOG"
unset -f command

# Home installs a missing Codex; an existing one updates itself, even with --update.
: > "$TEST_LOG"
bash "$REPO/bootstrap.sh" -home >/dev/null
rg -q 'codex/install.sh' "$TEST_LOG"
mkdir -p "$HOME/.local/bin"
printf '#!/bin/sh\necho mock-codex\n' > "$HOME/.local/bin/codex"
chmod +x "$HOME/.local/bin/codex"
: > "$TEST_LOG"
bash "$REPO/bootstrap.sh" -home --update >/dev/null
! rg -q 'codex/install.sh' "$TEST_LOG"

# Exercise Windows launcher rejection without writing under /mnt.
command() { if [[ "$*" == '-v codex' ]]; then echo /mnt/c/npm/codex; else builtin command "$@"; fi; }
if has_linux_tool codex; then exit 1; fi
unset -f command
for script in go-mint.sh go-fedora.sh; do
    if WSL_DISTRO_NAME=Test bash "$REPO/linux/$script" -home --update >"$TEST_TMP/go.out" 2>&1; then exit 1; fi
    rg -q 'Use bootstrap.sh inside WSL' "$TEST_TMP/go.out"
done
echo 'Bootstrap offline behavior checks passed.'
