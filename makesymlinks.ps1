#Requires -Version 7.2
# NOTE: To create symlinks WITHOUT Administrator rights, enable Developer Mode:
# Settings > Privacy & security > For developers > Developer Mode: On

$ErrorActionPreference = "Stop"

$dotfilesRoot = $PSScriptRoot

function Create-SymlinkSafe {
    param (
        [string]$Source, # Polku dotfiles-kansiossa
        [string]$Target  # Polku minne linkki luodaan
    )

    # Korvataan paikkamerkit oikeilla poluilla
    $Target = $Target -replace "{HOME}", $HOME # ~
    $Target = $Target -replace "{LOCALAPPDATA}", $env:LOCALAPPDATA # ~/AppData/Local
    $Target = $Target -replace "{APPDATA}", $env:APPDATA # ~/AppData/Roaming

    # Varmistetaan, että lähdetiedosto on olemassa
    $fullSource = Join-Path $dotfilesRoot $Source
    if (-not (Test-Path $fullSource)) {
        Write-Warning "Source not found: $fullSource"
        return
    }

    # Jos kohde on jo olemassa
    if (Test-Path $Target) {
        $item = Get-Item -LiteralPath $Target -Force
        if ($item.LinkType -eq 'SymbolicLink' -and $item.LinkTarget -eq $fullSource) {
            return
        }
        # Jos se EI ole symlinkki, otetaan backup
        if ($item.LinkType -ne 'SymbolicLink') {
            $backup = $Target + "_" + (Get-Date -Format "yyyyMMddHHmmss") + ".bak"
            Write-Host "  ➔ Renaming existing real item to: $(Split-Path $backup -Leaf)" -ForegroundColor Cyan
            Rename-Item -Path $Target -NewName (Split-Path $backup -Leaf)
        } else {
            # Jos se ON jo symlinkki, poistetaan vanha alta
            Write-Host "  ➔ Removing old symlink: $Target" -ForegroundColor Gray
            Remove-Item $Target
        }
    }

    # Varmistetaan että kohdekansio on olemassa
    $targetDir = Split-Path $Target
    if (-not (Test-Path $targetDir)) {
        New-Item -ItemType Directory -Path $targetDir -Force | Out-Null
    }

    # Luodaan uusi symlinkki
    # New-Item osaa käyttää unprivileged-lippua automaattisesti, jos Dev Mode on päällä
    Write-Host "  √ Linking: $Target -> $Source" -ForegroundColor Green
    New-Item -ItemType SymbolicLink -Path $Target -Value $fullSource -Force | Out-Null
}

# Junction reaalikansioon (ei dotfiles-tiedosto), esim. ~/projects -> C:\projects
function Create-JunctionSafe {
    param (
        [string]$Target,   # oikea kansio, minne osoitetaan
        [string]$LinkPath  # linkin sijainti, esim. {HOME}/projects
    )

    $LinkPath = $LinkPath -replace "{HOME}", $HOME
    $LinkPath = $LinkPath -replace "{LOCALAPPDATA}", $env:LOCALAPPDATA
    $LinkPath = $LinkPath -replace "{APPDATA}", $env:APPDATA

    if (-not (Test-Path $Target)) {
        New-Item -ItemType Directory -Path $Target -Force | Out-Null
    }

    if (Test-Path $LinkPath) {
        $item = Get-Item $LinkPath -Force
        if ($item.Attributes -like "*ReparsePoint*") {
            if ($item.Target -eq $Target) {
                Write-Host "  = Junction jo kohdallaan: $LinkPath -> $Target" -ForegroundColor Gray
                return
            }
            Write-Host "  ➔ Poistetaan vanha junction: $LinkPath" -ForegroundColor Gray
            Remove-Item $LinkPath -Force
        } else {
            Write-Warning "  $LinkPath on olemassa oleva oikea kansio/tiedosto - ei ylikirjoiteta. Siirrä/poista manuaalisesti."
            return
        }
    }

    New-Item -ItemType Junction -Path $LinkPath -Target $Target -Force | Out-Null
    Write-Host "  √ Junction: $LinkPath -> $Target" -ForegroundColor Green
}

Write-Host "--- MUODOSTETAAN SYMLINKIT ---" -ForegroundColor Yellow

# Jaettu Git-config XDG-polkuun; ~/.gitconfig jää koneelle, koska
# `git config --global` (esim. Git Credential Manager) kirjoittaa siihen
$gitConfigDir = if ($env:XDG_CONFIG_HOME) { "$env:XDG_CONFIG_HOME/git" } else { "{HOME}/.config/git" }
Create-SymlinkSafe "git/.gitconfig" "$gitConfigDir/config"
$localGitConfig = "$HOME/.gitconfig"
$localGitHeader = "# Konekohtaiset Git-asetukset, ei dotfilesissa. Ohittaa jaetun ~/.config/git/config-tiedoston."
$localItem = Get-Item -LiteralPath $localGitConfig -Force -ErrorAction SilentlyContinue
if ($localItem -and $localItem.LinkType -eq 'SymbolicLink') {
    Write-Host "  ➔ Removing old symlink: $localGitConfig" -ForegroundColor Gray
    Remove-Item -LiteralPath $localGitConfig
    $localItem = $null
}
if ($localItem) {
    if ((Get-Content -LiteralPath $localGitConfig -TotalCount 1) -ne $localGitHeader) {
        Write-Host "  = Säilytetään $localGitConfig; sen asetukset ohittavat jaetut" -ForegroundColor Gray
    }
} else {
    Set-Content -LiteralPath $localGitConfig -Value $localGitHeader
    Write-Host "  √ Luotu konekohtainen $localGitConfig" -ForegroundColor Green
}
# Sähköposti riippuu koneesta (työ vai koti), joten se kuuluu paikalliseen tiedostoon
if ((Get-Command git -ErrorAction SilentlyContinue) -and -not (git config --global user.email)) {
    $gitEmail = (Read-Host "Gitin sähköposti tälle koneelle (tyhjä = ohita)").Trim()
    if ($gitEmail) { git config --global user.email $gitEmail }
}

# PowerShell Profile
$profileDir = Split-Path $PROFILE.CurrentUserCurrentHost
Create-SymlinkSafe "powershell/Microsoft.PowerShell_profile.ps1" "$profileDir/Microsoft.PowerShell_profile.ps1"
Create-SymlinkSafe "powershell/aliases.ps1" "$profileDir/aliases.ps1"

# WezTerm
Create-SymlinkSafe "wezterm" "{HOME}/.config/wezterm"

# GlazeWM ja Zebar
Create-SymlinkSafe "glazewm/config.yaml" "{HOME}/.glzr/glazewm/config.yaml"
Create-SymlinkSafe "glazewm/zebar/settings.json" "{HOME}/.glzr/zebar/settings.json"
Create-SymlinkSafe "glazewm/zebar/glzr-io.starter@0.0.0" "{HOME}/.glzr/zebar/glzr-io.starter@0.0.0"

# PowerToys
Create-SymlinkSafe "powertoys/settings.json" "{LOCALAPPDATA}/Microsoft/PowerToys/settings.json"
Create-SymlinkSafe "powertoys/fancyzones/settings.json" "{LOCALAPPDATA}/Microsoft/PowerToys/fancyzones/settings.json"
Create-SymlinkSafe "powertoys/fancyzones/zones-settings.json" "{LOCALAPPDATA}/Microsoft/PowerToys/fancyzones/zones-settings.json"

# Windows Terminal
Create-SymlinkSafe "windowsterminal/settings.json" "{LOCALAPPDATA}/Packages/Microsoft.WindowsTerminal_8wekyb3d8bbwe/LocalState/settings.json"

# Jetbrains Rider
Create-SymlinkSafe "idea/.ideavimrc" "{HOME}/.ideavimrc"
Create-SymlinkSafe "idea/.intellimacs" "{HOME}/.intellimacs"

# Neovim
Create-SymlinkSafe "nvim" "{LOCALAPPDATA}/nvim"

# VS Code
Create-SymlinkSafe "vscode/settings.json" "{APPDATA}/Code/User/settings.json"
Create-SymlinkSafe "vscode/keybindings.json" "{APPDATA}/Code/User/keybindings.json"

Create-SymlinkSafe "lazygit\config.yml" "{LOCALAPPDATA}/lazygit\config.yml"

# herdr
Create-SymlinkSafe "herdr/config.toml" "{APPDATA}/herdr/config.toml"

# OpenCode CLI
Create-SymlinkSafe "opencode/cli.json" "{HOME}/.config/opencode/cli.json"
Create-SymlinkSafe "opencode/themes/gruvbox-transparent.json" "{HOME}/.config/opencode/themes/gruvbox-transparent.json"

Create-SymlinkSafe "ai-hommat\.agents" "{HOME}/.agents"
Create-SymlinkSafe "ai-hommat\shared-instructions.md" "{HOME}/.codex/AGENTS.md"
Create-SymlinkSafe "ai-hommat\shared-instructions.md" "{HOME}/.copilot/copilot-instructions.md"
Create-SymlinkSafe "ai-hommat\shared-instructions.md" "{HOME}/.claude/CLAUDE.md"

# Claude Code ei lue ~/.agents/skills-polkua. Linkitetään jokainen skilli erikseen,
# koska ~/.claude/skills sisältää myös Clauden omat synced- ja .trash-hakemistot.
# Vanhat kopiot siirretään skillihakemiston ulkopuolelle, ettei Claude lataa niitä kahdesti.
$claudeSkills = "$HOME/.claude/skills"
$skillBackup = "$HOME/.claude/skills-backup-" + (Get-Date -Format "yyyyMMddHHmmss")
foreach ($skill in Get-ChildItem -Directory "$dotfilesRoot/ai-hommat/.agents/skills") {
    $target = Join-Path $claudeSkills $skill.Name
    $item = Get-Item -LiteralPath $target -Force -ErrorAction SilentlyContinue
    if ($item -and $item.LinkType -ne 'SymbolicLink') {
        New-Item -ItemType Directory -Force $skillBackup | Out-Null
        Write-Host "  ➔ Moving existing $($skill.Name) to $skillBackup" -ForegroundColor Cyan
        Move-Item -LiteralPath $target -Destination $skillBackup
    }
    Create-SymlinkSafe "ai-hommat/.agents/skills/$($skill.Name)" $target
}
# Reposta poistettujen skillien rikkinäiset linkit pois
Get-ChildItem -Force $claudeSkills -ErrorAction SilentlyContinue | Where-Object {
    $_.LinkType -eq 'SymbolicLink' -and $_.LinkTarget -like "$dotfilesRoot*" -and -not (Test-Path -LiteralPath $_.LinkTarget)
} | ForEach-Object {
    Write-Host "  ➔ Removing stale skill link: $($_.Name)" -ForegroundColor Gray
    Remove-Item -LiteralPath $_.FullName
}

Create-SymlinkSafe "yazi" "{APPDATA}/yazi"

# Projects-kansio: yazin "gp" (cd ~/projects) toimii samoin ku Linuxilla
Create-JunctionSafe "C:\projects" "{HOME}/projects"

Write-Host "`nValmis!" -ForegroundColor Green
