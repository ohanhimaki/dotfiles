#!/usr/bin/env bash
# Sourced by bootstrap.sh after installing curl and adding ~/.local/bin to PATH.
install_mise_nvim() {
    local shim=$1 target="$HOME/.local/bin/nvim"
    if ! has_linux_tool mise; then
        curl -fsSL https://mise.run -o "$INSTALL_TMP/mise-install.sh"
        sh "$INSTALL_TMP/mise-install.sh"
    fi
    # Ignore project-specific tool selections during the global installation.
    (
        cd "$HOME"
        if [[ $(readlink "$target" || :) != "$shim" ]]; then
            mise use --global neovim@latest
        elif [[ "$UPDATE" == true ]]; then
            mise upgrade neovim
        else
            mise install neovim
        fi
        mise reshim
        "$shim" --headless -u NONE -i NONE '+lua if not vim.pack then vim.cmd("cquit 1") end' +qa
    )
    if [[ -L "$target" && $(readlink "$target") != "$shim" ]]; then
        mv --backup=numbered -- "$target" "$target.backup"
    fi
    link_config "$shim" "$target"
}
