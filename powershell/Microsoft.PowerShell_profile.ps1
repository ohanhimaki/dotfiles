# Optimized PowerShell Profile with Lazy Loading
# This version loads modules only when needed for faster startup

# ============================================
# LOAD HELPER FUNCTIONS
# ============================================

# Load helper functions from dotfiles
. "$HOME\dotfiles\powershell\HelperFunctions.ps1"

# ============================================
# IMMEDIATE LOADS (Critical for prompt/basic functionality)
# ============================================

# Set UTF-8 encoding to fix Starship warnings with Finnish characters
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8

# Initialize Starship prompt (needed immediately for prompt display)
if (Get-Command starship -ErrorAction SilentlyContinue) {
    $env:STARSHIP_CONFIG = "$HOME\dotfiles\starship\starship.toml"
    Invoke-Expression (& starship init powershell)
}
$env:YAZI_FILE_ONE = "C:\Program Files\Git\usr\bin\file.exe"
$env:EDITOR = "nvim"
# Basic PSReadLine options (fast to set)
if ($Host.UI.SupportsVirtualTerminal -and -not [Console]::IsOutputRedirected) {
    Set-PSReadLineOption -PredictionSource History -PredictionViewStyle ListView
}
Set-PSReadLineOption -EditMode Windows
Set-PSReadLineKeyHandler -Key Ctrl+LeftArrow -Function BackwardWord
Set-PSReadLineKeyHandler -Key Ctrl+RightArrow -Function NextWord
Set-PSReadLineKeyHandler -Key Ctrl+Backspace -Function BackwardKillWord
# Windows mode already cycles with Tab/Shift+Tab and reuses the last argument with Alt+.
Set-PSReadLineKeyHandler -Chord 'Alt+?' -Function PossibleCompletions

# Use fd for file searches and include directories in the Ctrl+T picker.
if (Get-Command fd -ErrorAction SilentlyContinue) {
    $env:FZF_DEFAULT_COMMAND = 'fd --type f --hidden --exclude .git'
    $env:FZF_CTRL_T_COMMAND = 'fd --hidden --exclude .git'
    $env:FZF_ALT_C_COMMAND = 'fd --type d --hidden --exclude .git'
}

# PSFzf reads these per shortcut. Keep history searches free of previews.
$filePreview = 'bat --color=always --style=numbers --line-range=:300 -- {}'
$dirPreview = 'eza --color=always --tree --level=2 --git-ignore -- {}'
if (Get-Command eza -ErrorAction SilentlyContinue) {
    $env:FZF_ALT_C_OPTS = "--preview '$dirPreview' --bind=ctrl-/:toggle-preview"
    if (Get-Command bat -ErrorAction SilentlyContinue) {
        $env:FZF_CTRL_T_OPTS = "--preview 'if exist {}\. ($dirPreview) else ($filePreview)' --bind=ctrl-/:toggle-preview"
    }
}

# Gruvbox Black colors for fzf and PSFzf.
$env:BAT_THEME = "gruvbox-dark"
$env:FZF_DEFAULT_OPTS = @'
--color=bg+:#3c3836,bg:-1,preview-bg:-1,border:#665c54,spinner:#8ec07c,hl:#83a598
--color=fg:#ebdbb2,header:#83a598,info:#fabd2f,pointer:#fe8019
--color=marker:#b8bb26,fg+:#ebdbb2,prompt:#fe8019,hl+:#8ec07c
'@

# Fix directory colors for better contrast
Set-PSReadLineOption -Colors @{
    Command = 'Yellow'
    Parameter = 'Gray'
    Operator = 'Magenta'
    Variable = 'Green'
    String = 'Cyan'
    Number = 'White'
    Type = 'DarkCyan'
    Comment = 'DarkGreen'
}

# Fix directory listing colors (Get-ChildItem / ls)
$PSStyle.FileInfo.Directory = "`e[1;36m"  # Bright Cyan for directories

# ============================================
# LAZY LOADING (Deferred until first use)
# ============================================

# Lazy load posh-git (only when you enter a git repo or use git commands)
$Global:PoshGitLoaded = $false
function Import-PoshGitOnce {
    if (-not $Global:PoshGitLoaded) {
        Import-Module posh-git -ErrorAction SilentlyContinue
        $Global:PoshGitLoaded = $true
    }
}

function Import-PSFzfOnce {
    if (-not (Get-Module PSFzf)) {
        Import-Module PSFzf -Global -ErrorAction Stop
        Set-PsFzfOption -PSReadlineChordProvider 'Ctrl+t' -PSReadlineChordReverseHistory 'Ctrl+r' -PSReadlineChordSetLocation 'Alt+c'
    }
}

if ((Get-Command fzf -ErrorAction SilentlyContinue) -and (Get-Module -ListAvailable PSFzf)) {
    Set-PSReadLineKeyHandler -Key Ctrl+t -BriefDescription FzfFiles -ScriptBlock {
        Import-PSFzfOnce
        & (Get-Module PSFzf) { Invoke-FzfPsReadlineHandlerProvider }
    }
    Set-PSReadLineKeyHandler -Key Ctrl+r -BriefDescription FzfHistory -ScriptBlock {
        Import-PSFzfOnce
        & (Get-Module PSFzf) { Invoke-FzfPsReadlineHandlerHistory }
    }
    Set-PSReadLineKeyHandler -Key Alt+c -BriefDescription FzfDirectory -ScriptBlock {
        Import-PSFzfOnce
        & (Get-Module PSFzf) { Invoke-FzfPsReadlineHandlerSetLocation }
    }
}
# Auto-load posh-git when entering a directory with .git
$ExecutionContext.InvokeCommand.LocationChangedAction = {
    if (Test-Path .git) {
        Import-PoshGitOnce
    }
}

# ============================================
# ALIASES
# ============================================

Set-Alias -Name vim -Value nvim

# ============================================
# CHOCOLATEY (Lazy load)
# ============================================

$Global:ChocolateyLoaded = $false
function Import-ChocolateyOnce {
    if (-not $Global:ChocolateyLoaded) {
        $ChocolateyProfile = "$env:ChocolateyInstall\helpers\chocolateyProfile.psm1"
        if (Test-Path($ChocolateyProfile)) {
            Import-Module "$ChocolateyProfile"
        }
        $Global:ChocolateyLoaded = $true
    }
}

# Override common choco commands to trigger lazy load
function choco { Import-ChocolateyOnce; & choco.exe $args }
function cinst { Import-ChocolateyOnce; & choco.exe install $args }
function cup { Import-ChocolateyOnce; & choco.exe upgrade $args }

# ============================================
# CUSTOM ALIASES FILE
# ============================================

. "$PSScriptRoot\aliases.ps1"

# ============================================
# CUSTOM FUNCTIONS
# ============================================

function printmylogs {
    $today = Get-Date -Format "yyyy-MM-dd"
    git log --all --branches --since="$today 00:00" --author="Olli Hanhimäki" --no-merges --pretty=format:"%s"
}

function nvimconfdir {
    cd $env:LOCALAPPDATA\nvim\
    nvim .
}
Set-Alias nconf nvimconfdir

function dotfiles-neovim {
    cd ~\dotfiles\
    nvim .
}
Set-Alias dconf dotfiles-neovim

# StowFile function is now loaded from HelperFunctions.ps1

Set-PSReadLineKeyHandler -Key Ctrl+Shift+s `
    -BriefDescription StartCurrentDirectory `
    -LongDescription "Start the current directory" `
    -ScriptBlock {
        [Microsoft.PowerShell.PSConsoleReadLine]::RevertLine()
        if(Test-Path -Path ".\package.json") {
            [Microsoft.PowerShell.PSConsoleReadLine]::Insert("npm start")
        }else {
            [Microsoft.PowerShell.PSConsoleReadLine]::Insert("dotnet watch run")
        }
        [Microsoft.PowerShell.PSConsoleReadLine]::AcceptLine()
    }

function ned {
    $NED_FILE = "c:\projects\Notes\Drawings\$($args -join '-').excalidraw.png"

    if (Test-Path -Path $NED_FILE) {
        echo "File already exists: $NED_FILE"
    } else {
        echo "Created $NED_FILE"
        New-Item -Path $NED_FILE -ItemType File -Force
        code $NED_FILE
    }
}

function MakeSymlink {
    param (
        [string]$sourceFile,
        [string]$category
    )

    # Define dotfiles directory
    $dotfilesDir = "$HOME/dotfiles/$category"
    if (!(Test-Path $dotfilesDir)) {
        New-Item -ItemType Directory -Path $dotfilesDir -Force | Out-Null
    }

    # Extract filename
    $fileName = [System.IO.Path]::GetFileName($sourceFile)
    $destinationFile = "$dotfilesDir\$fileName"

    if (Test-Path $sourceFile) {
        # If source file exists, move it
        if (Test-Path $destinationFile) {
            $timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
            $backupFile = "$dotfilesDir\$fileName-$timestamp"
            Move-Item -Path $sourceFile -Destination $backupFile -Force
            Write-Host "Existing file found. Renaming moved file to: $backupFile"
        } else {
            Move-Item -Path $sourceFile -Destination $destinationFile -Force
        }
    } elseif (!(Test-Path $destinationFile)) {
        Write-Host "Error: Neither the source file nor a backup exists in dotfiles." -ForegroundColor Red
        return
    }

    # Create symlink
    try {
        New-Item -ItemType SymbolicLink -Path $sourceFile -Target $destinationFile -Force | Out-Null
        Write-Host "Symlink created: $sourceFile -> $destinationFile"
    } catch {
        Write-Host "Failed to create symlink. Try running PowerShell as Administrator." -ForegroundColor Red
    }
}

# ============================================
# OPTIONAL: Uncomment to see startup time
# ============================================
# Write-Host "Profile loaded in $($MyInvocation.MyCommand.ScriptBlock.Ast.Extent.EndLineNumber) lines" -ForegroundColor Green

if (Get-Command zoxide -ErrorAction SilentlyContinue) {
    Invoke-Expression (& zoxide init powershell | Out-String)
}

$promptScript = (Get-Item function:prompt).ScriptBlock

function Prompt {
    # 1. Haetaan sijainti (käytetään $pwd joka on aina olemassa)
    $currentPath = $pwd.Path
    
    # 2. Päivitetään ikkunan otsikko
    $host.ui.RawUI.WindowTitle = $currentPath
    
    # 3. Lähetetään OSC 9;9 Windows Terminalille (käytetään heittomerkkejä polun ympärillä)
    Write-Host -NoNewline "$([char]27)]9;9;`"$currentPath`"$([char]7)"

    # 4. Kutsutaan Starship-skriptiä
    & $promptScript
}
