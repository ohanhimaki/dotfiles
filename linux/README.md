# Linux desktop setup

For routine updates, see [Linux maintenance](MAINTENANCE.md).

For a shorter WSL PATH, merge the following into `/etc/wsl.conf` and restart
the distribution after saving your work:

```ini
[interop]
appendWindowsPath=false
```

This disables Windows PATH import for the entire distribution. Interactive
Bash adds selected Windows directories from `bash/.bashrc` after Linux tools.
Other shells and non-interactive tasks may need absolute Windows tool paths.

The root `bootstrap.sh` installs shared CLI tools and links development configs on
Fedora, Mint/Ubuntu and WSL. The scripts in this directory add desktop applications.
Run commands from the repository root; exactly one of `-work` or `-home` is required.

```bash
# WSL or CLI-only Linux setup
bash bootstrap.sh -work

# Full native desktop setup (includes the shared bootstrap)
bash linux/go-fedora.sh -home
bash linux/go-mint.sh -home

# Optional gaming applications and desktop settings
bash linux/go-fedora.sh -home --gaming --desktop=gnome
bash linux/go-mint.sh -home --gaming --desktop=cinnamon

# Link shared and desktop configs without installing applications
bash linux/go-fedora.sh -work --symlinks-only
```

`go.sh` forwards to `go-mint.sh` for compatibility and also requires a profile.
The desktop scripts reject WSL. Install desktop applications on Windows when using WSL.
The work/home profile selects Git identity. Codex is installed only with `-home`.
Development SDKs and Spotify are installed with both profiles. `-work` does not remove an existing Codex.

## Shared CLI setup

Git, GitHub CLI, htop, ncdu, ripgrep, fd, fzf, zoxide, Bash completion,
Neovim, lazygit, Yazi, Starship, Node.js/npm, Python, Rust, tree-sitter CLI,
.NET SDK 10, LikeC4 CLI, and Codex for the home profile. Package dependencies are installed before standalone downloads.
Node.js uses the distro repository. A missing .NET 10 SDK is installed in `~/.dotnet`.
Existing compatible standalone tools are skipped by default. `--update` refreshes
standalone CLI tools, runs `rustup update`, refreshes tree-sitter CLI and the .NET
10 SDK, and updates standalone Codex only with `-home`. Desktop scripts also
update packaged WezTerm. No full distro/Flatpak upgrade is performed.
Neovim must provide `vim.pack`; older versions are replaced even in normal setup.
Existing `/opt/nvim-linux-<arch>` trees are backed up rather than merged.
See [the bootstrap review](BOOTSTRAP-REVIEW.md) for findings and test limits.
On Mint/Debian, bootstrap links `~/.local/bin/fd` to the installed `fdfind` when
`fd` is missing. Bash's fzf integration also accepts `fdfind` with config-only setup.
See [the backlog](../BACKLOG.md) for verification on an actual Mint machine.

Bash shortcuts: `Ctrl+T` inserts paths, `Alt+C` or `fcd` changes directories,
`Ctrl+R` searches history and `zi` searches visited directories. `Ctrl+/` toggles
previews. `fv` opens a file in Neovim, `fr 'pattern'` opens a ripgrep match at
its line, and `fp [root]` selects a project under `~/projects` or the given root.

LikeC4 CLI installs with npm into `~/.local` in both profiles; `--update`
refreshes it. An `EBADENGINE` error means Node must be updated first.
See the [Neovim guide](../nvim/README.md) for parsers and plugin updates with lazy.nvim.
Bash raises the soft open-file limit to 8192 when allowed;
open a new terminal to inherit it for Roslyn file watching.

Bash, Git, Neovim, Yazi, lazygit, Starship and shared AI instructions are linked.
Existing non-symlink configs are backed up beside the original before linking.
The scripts resolve the checkout location rather than requiring `~/dotfiles`.
Standalone CLI downloads support x86_64 and arm64.

## Disk usage with ncdu

`ncdu` is installed for both profiles on Fedora, Mint/Ubuntu and WSL.
Scan a directory with deletion disabled:

```bash
ncdu -r /path/to/directory
```

Use Up/Down to select, Enter/Right to open a directory, Left to go back,
and `q` to quit. To scan only the Linux root filesystem, use
`sudo ncdu -r -x /`; `-x` excludes other filesystems.
Other drives must be mounted before scanning. On native Mint, open the drive
in the file manager and scan its mount directory. On WSL, Windows drives
are usually available under `/mnt/c`, `/mnt/d`, etc.; for example,
`ncdu -r /mnt/c/Users`. Remove Windows applications through Windows tools.

## Desktop setup

- WezTerm, with config links
- JetBrains Mono Nerd Font (used by the WezTerm config)
- Native VS Code and Google Chrome (Chrome only on x86_64)
- Spotify via Flathub when no native or Flatpak installation exists
- playerctl, brightnessctl and wl-clipboard for Wayland; fastfetch on Fedora
- VS Code, Rofi and fastfetch configuration links

Fedora uses WezTerm's documented `wezfurlong/wezterm-nightly` Copr repository;
Mint uses WezTerm's stable APT repository. See the [official WezTerm installation guide](https://wezterm.org/install/linux.html).
Flatpak apps are installed for the current user unless already installed system-wide.
Kitty, screen, tmux, GIMP and DBeaver are not installed by these setup scripts.
Historical config files remain in the repository; existing applications are not uninstalled.

## Optional setup

`--gaming` installs Steam, Discord and the MangoHud Flatpak extension, and links the
MangoHud config. For Steam games, add `MANGOHUD=1 %command%` to launch options.
The script chooses MangoHud's extension branch to match Steam's Flatpak runtime.

`--desktop=cinnamon` and `--desktop=gnome` restore the saved dconf settings.
`--desktop=awesome` links the saved Awesome configuration (install Awesome and its
dependencies separately). `--desktop=kde` calls the old interactive KDE setup, which has missing helpers
and outdated terminal settings; see [KDE limitations](kde/README.md) before using it.
Choose the desktop you are actually running. With `--symlinks-only`, restoration is skipped.

Service disabling and zram changes are no longer part of application installation.
Existing backup, update and desktop-specific scripts remain available separately;
`update.sh` is an older apt-based maintenance script, not a Fedora updater.

## After installation

Open a new terminal and run `gh auth login`. With the home profile, start `codex` to sign in.
Keep authentication files and tokens outside Git.

```bash
# Explicit standalone Codex update
bash scripts/install-codex.sh --update
```

## Ubuntu pilot with mise

On Ubuntu x86_64 with AMD graphics, set up Nix as described below first.
Run `bash linux/go-ubuntu.sh -home` for the full installation in GNOME.
Run directly in an interactive terminal. Piping through `tee` can interfere
with the VS Code package prompt for the Microsoft APT repository.
Use `--symlinks-only` for the shared CLI and desktop settings without installing
packages or changing GNOME preferences. Omit `--desktop=gnome` to preserve the
current GNOME settings. For CLI tools only,
use `DOTFILES_MISE_NVIM=true bash bootstrap.sh -home`. Both install packages.
The home desktop script builds WezTerm from the locked Nixpkgs revision,
including Mesa for EGL, and links its commands and GNOME launcher through
~/.local/share/dotfiles-wezterm. The work profile keeps the shared APT defaults.
Use --update to rebuild from the lock. Updating the lock is a separate step.

Ubuntu 26.04 provides Node 22.22.1, below LikeC4 1.62.0's minimum of
22.24.0. The Ubuntu home setup installs LikeC4 under ~/.local/share/likec4
and uses mise exec node@24 for that command only. The system Node remains
the default. Verify with `node --version` and `likec4 --version`.

The pilot installs mise from https://mise.run if missing and sets the user's
global Neovim selection to latest. It needs network access. After checking
vim.pack it backs up an existing ~/.local/bin/nvim and links the mise shim
there. Subsequent runs detect the link, including --update. No general shell
activation is needed. Check with `type -a nvim` and `nvim --version` in a new Bash.
Without opt-in or this link the original /opt installation path remains in use.

### Ubuntu 26.04 desktop pilot with Nix (x86_64)

The optional home pilot uses Nix for MangoWC and Noctalia. The locked Nixpkgs
revision supplies wlroots and SceneFX without replacing Ubuntu libraries.
The build alone leaves GDM unchanged. For the optional login entry, follow the
[Mango Ubuntu setup](mango/README.md). Never start Mango from inside GNOME.

An administrator installs the Ubuntu packages and grants the selected user
daemon access. Run from that user's terminal, then log out and back in.

```bash
sudo apt install nix-bin nix-setup-systemd
sudo adduser "$USER" nix-users
```

From the repository root, build the home desktop including Handy. Use #default instead of #home to omit Handy.
The flags enable flakes only for these commands. Nix fetches the locked source
from GitHub and normally downloads binaries from cache.nixos.org into /nix/store.

```bash
desktop="$HOME/.local/share/dotfiles-desktop"
mkdir -p "$HOME/.local/share"
nix --extra-experimental-features 'nix-command flakes' build "path:$PWD/linux/nix#home" --out-link "$desktop"
"$desktop/bin/mango" -c "$PWD/linux/mango/config.conf" -p
"$desktop/bin/noctalia" --version
"$desktop/bin/noctalia" config validate "$PWD/linux/noctalia"
```

To update, run `nix --extra-experimental-features 'nix-command flakes' flake update --flake "path:$PWD/linux/nix"`,
review flake.lock and rebuild. To roll back, restore the previous lock and rebuild.
To detach the pilot, unlink only the dotfiles-desktop symlink. This leaves the
shared Nix store and service intact. Administrators can revoke access with
`sudo deluser "$USER" nix-users` followed by a new login. For managed devices,
review daemon access, external sources and responsibility for lock updates first.
