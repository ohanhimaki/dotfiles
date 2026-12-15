#Requires -Version 7.2
# NOTE: To create symlinks WITHOUT Administrator rights, enable Developer Mode:
# Settings > Privacy & security > For developers > Developer Mode: On

$ErrorActionPreference = "Stop"

function Confirm-Choice($question) {
    do {
        $answer = (Read-Host "$question (y/n)").Trim()
    } until ($answer -in 'y', 'n')
    return $answer -eq 'y'
}

$gitConfig = if (Confirm-Choice "Onko tämä työkone? (y = työ-Git, n = oma Git)") {
    "git/.gitconfig"
} else {
    "git/.gitconfig_personal"
}
$linkGlazeWM = Confirm-Choice "Linkitetäänkö myös GlazeWM:n ja Zebarin asetukset?"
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

Create-SymlinkSafe $gitConfig "{HOME}/.gitconfig"

# PowerShell Profile
$profileDir = Split-Path $PROFILE.CurrentUserCurrentHost
Create-SymlinkSafe "powershell/Microsoft.PowerShell_profile.ps1" "$profileDir/Microsoft.PowerShell_profile.ps1"
Create-SymlinkSafe "powershell/aliases.ps1" "$profileDir/aliases.ps1"

# WezTerm
Create-SymlinkSafe "wezterm" "{HOME}/.config/wezterm"

if ($linkGlazeWM) {
    Create-SymlinkSafe "glazewm/config.yaml" "{HOME}/.glzr/glazewm/config.yaml"
    Create-SymlinkSafe "glazewm/zebar/settings.json" "{HOME}/.glzr/zebar/settings.json"
    Create-SymlinkSafe "glazewm/zebar/glzr-io.starter@0.0.0" "{HOME}/.glzr/zebar/glzr-io.starter@0.0.0"
}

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
# OpenCode CLI
Create-SymlinkSafe "opencode/cli.json" "{HOME}/.config/opencode/cli.json"
Create-SymlinkSafe "opencode/themes/gruvbox-transparent.json" "{HOME}/.config/opencode/themes/gruvbox-transparent.json"

Create-SymlinkSafe "herdr/config.toml" "{APPDATA}/herdr/config.toml"

Create-SymlinkSafe "ai-hommat\.agents" "{HOME}/.agents"
Create-SymlinkSafe "ai-hommat\shared-instructions.md" "{HOME}/.codex/AGENTS.md"
Create-SymlinkSafe "ai-hommat\shared-instructions.md" "{HOME}/.copilot/copilot-instructions.md"
Create-SymlinkSafe "ai-hommat\shared-instructions.md" "{HOME}/.claude/CLAUDE.md"

Create-SymlinkSafe "yazi" "{APPDATA}/yazi"

# Projects-kansio: yazin "gp" (cd ~/projects) toimii samoin ku Linuxilla
Create-JunctionSafe "C:\projects" "{HOME}/projects"

Write-Host "`nValmis!" -ForegroundColor Green
