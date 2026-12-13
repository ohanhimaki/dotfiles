$ErrorActionPreference = "Stop"

function Confirm-Install($apps) {
    do {
        $answer = (Read-Host "Asennetaanko $apps? (y/n)").Trim()
    } until ($answer -in 'y', 'n')
    return $answer -eq 'y'
}

if (Confirm-Install "Git, PowerShell, zoxide, fd, bat, eza, fzf, jq, ripgrep, Starship, Neovim, lazygit ja Yazi") {
    winget install --id Git.Git --exact --no-upgrade
    winget install --id Microsoft.PowerShell --exact --no-upgrade
    winget install --id ajeetdsouza.zoxide --exact --no-upgrade
    winget install --id sharkdp.fd --exact --no-upgrade
    winget install --id sharkdp.bat --exact --no-upgrade
    winget install --id eza-community.eza --exact --no-upgrade
    winget install --id junegunn.fzf --exact --no-upgrade
    winget install --id jqlang.jq --exact --no-upgrade
    winget install --id BurntSushi.ripgrep.MSVC --exact --no-upgrade
    winget install --id Starship.Starship --exact --no-upgrade
    winget install --id Neovim.Neovim --exact --no-upgrade
    winget install --id JesseDuffield.lazygit --exact --no-upgrade
    winget install --id sxyazi.yazi --exact --no-upgrade
}

if (Confirm-Install "WezTerm, VS Code, tree-sitter ja WinLibs") {
    winget install --id wez.wezterm --exact --no-upgrade
    winget install --id Microsoft.VisualStudioCode --exact --no-upgrade
    winget install --id tree-sitter.tree-sitter-cli --exact --no-upgrade
    winget install --id BrechtSanders.WinLibs.POSIX.UCRT --exact --no-upgrade
}

if (Confirm-Install "Python 3.14, Node.js, .NET SDK 10 ja Rustup") {
    winget install --id Python.Python.3.14 --exact --no-upgrade
    winget install --id OpenJS.NodeJS --exact --no-upgrade
    winget install --id Microsoft.DotNet.SDK.10 --exact --no-upgrade
    winget install --id Rustlang.Rustup --exact --no-upgrade
}

if (Confirm-Install "Pandoc ja Typst") {
    winget install --id JohnMacFarlane.Pandoc --exact --no-upgrade
    winget install --id Typst.Typst --exact --no-upgrade
}

if (Confirm-Install "WinDirStat, PowerToys, Logitech Options+ ja Obsidian") {
    winget install --id WinDirStat.WinDirStat --exact --no-upgrade
    winget install --id Microsoft.PowerToys --exact --no-upgrade
    winget install --id Logitech.OptionsPlus --exact --no-upgrade
    winget install --id Obsidian.Obsidian --exact --no-upgrade
}

if (Confirm-Install "GitHub Copilot ja Microsoft Teams") {
    winget install --id GitHub.Copilot --exact --no-upgrade
    winget install --id Microsoft.Teams --exact --no-upgrade
}

if (Confirm-Install "Google Drive, VLC, Spotify ja Discord") {
    winget install --id Google.GoogleDrive --exact --no-upgrade
    winget install --id VideoLAN.VLC --exact --no-upgrade
    winget install --id Spotify.Spotify --exact --no-upgrade
    winget install --id Discord.Discord --exact --no-upgrade
}
