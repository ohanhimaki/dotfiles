# Easier Navigation: .., ..., ...., ....., and ~
${function:~} = { Set-Location ~ }
# PoSh won't allow ${function:..} because of an invalid path error, so...
${function:Set-ParentLocation} = { Set-Location .. }; Set-Alias ".." Set-ParentLocation
${function:...} = { Set-Location ..\.. }
${function:....} = { Set-Location ..\..\.. }
${function:.....} = { Set-Location ..\..\..\.. }
${function:......} = { Set-Location ..\..\..\..\.. }


${function:lg} = { lazygit }
function lgd {
    $overlay = "$HOME/dotfiles/experiments/diffbandit/lazygit.yml"
    if ((Test-Path -LiteralPath $overlay -PathType Leaf) -and
        (Get-Command diffbandit -CommandType Application -ErrorAction SilentlyContinue)) {
        lazygit --override-config-file $overlay @args
    } else {
        lazygit @args
    }
}
${function:ocm} = { opencode mini @args }

function dots {
    $previousEncoding = [Console]::OutputEncoding
    try {
        [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
        python "$HOME/dotfiles/scripts/dots.py" @args
    } finally {
        [Console]::OutputEncoding = $previousEncoding
    }
}

# Open a file from the current directory tree.
function fv {
    $file = fd --type f --hidden --exclude .git | fzf --preview $filePreview --bind=ctrl-/:toggle-preview
    if ($file) { nvim -- $file }
}

# Search relative paths so the first two colons delimit the file and line.
function fr {
    param([Parameter(Mandatory)][string]$Pattern)

    $hit = rg --line-number --no-heading --no-column --color=never --smart-case -- $Pattern . |
        fzf --delimiter=: --bind=ctrl-/:toggle-preview --preview-window='right:50%:+{2}-/2' `
            --preview 'bat --color=always --style=numbers --highlight-line {2} -- {1}'
    if ($hit -match '^([^:]+):(\d+):') {
        nvim "+$($Matches[2])" -- $Matches[1]
    }
}

# Pick a project without scanning its contents.
function fp {
    param([string]$Root = 'C:\projects')

    $dir = fd --type d --max-depth 1 --absolute-path . $Root |
        fzf --preview $dirPreview --bind=ctrl-/:toggle-preview
    if ($dir) { Set-Location -LiteralPath $dir }
}

${function:zz} = {
    $result = zoxide query -i
    if ($result) {
        Set-Location $result
    }
}

# Navigation Shortcuts
${function:drop} = { Set-Location ~\Documents\Dropbox }
${function:dt} = { Set-Location ~\Desktop }
${function:docs} = { Set-Location ~\Documents }
${function:dl} = { Set-Location ~\Downloads }
${function:dotf} = { Set-Location ~\dotfiles }

# Directory Listing: Use `ls.exe` if available
if (Get-Command ls.exe -ErrorAction SilentlyContinue) {
    rm alias:ls -ErrorAction SilentlyContinue
    # Set `ls` to call `ls.exe` and always use --color
    ${function:ls} = { ls.exe --color @args }
    # List all files in long format
    ${function:l} = { ls -lF @args }
    # List all files in long format, including hidden files
    ${function:la} = { ls -laF @args }
    # List only directories
    ${function:lsd} = { Get-ChildItem -Directory -Force @args }
} else {
    # List all files, including hidden files
    ${function:la} = { ls -Force @args }
    # List only directories
    ${function:lsd} = { Get-ChildItem -Directory -Force @args }
}


# eza aliases (if eza is installed)
if (Get-Command eza -ErrorAction SilentlyContinue) {
    rm alias:ls -ErrorAction SilentlyContinue
# Peruslistaukset (kansiot aina ensin)
    function ls  { eza --icons --group-directories-first @args }
    function la  { eza -la --icons --git --group-directories-first --header @args }

# Puunäkymät eri syvyyksillä
    function ll  { eza --tree --icons --git-ignore --group-directories-first @args }
    function ll1 { eza --tree --level=1 --icons --group-directories-first @args }
    function ll2 { eza --tree --level=2 --icons --git-ignore --group-directories-first @args }
    ${function:lsd} = { eza -lF --directories-only @args }
}

 # Lisää PowerShell profiiliisi
 function which($name) {
   Get-Command $name -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Source
 }

# nvim
${function:v} = { nvim @args }

${function:h} = { herdr @args }

${function:oo} = { cd ~/life/; nvim .\00_Inbox\skratch.md  }
# G:\My Drive\Obsidian\Testi
#
function New-Note {
    # 1. Määrittele polut (Vaihda nämä omiisi)
    $basePath = "G:\My Drive\Obsidian\Testi"
    $inboxPath = "$basePath\0. Inbox"
    
    # 2. Luo tiedostonimi aikaleimalla (esim. note_20240318_0945.md)
    $timestamp = Get-Date -Format "yyyyMMdd_HHmm"
    $fileName = "note_$timestamp.md"
    $fullPath = Join-Path $inboxPath $fileName

    # 3. Navigoi kansioon
    Set-Location $inboxPath

    # 4. Luo tiedosto jos sitä ei ole, ja avaa Neovimillä
    if (-not (Test-Path $fullPath)) {
        New-Item -Path $fullPath -ItemType File | Out-Null
      $template = @"
---
date: $(Get-Date -Format "yyyy-MM-dd HH:mm")
tags: [inbox]
project: 
---
# Otsikko

"@
        $template | Out-File $fullPath -Encoding utf8
    }
    
    nvim $fullPath
}

# Luo lyhyt alias funktiolle, esim. 'nn' (New Note)
Set-Alias oww New-Note

# open worknotes folder 
${function:ow} = {
    Set-Location "G:\My Drive\Obsidian\Testi";
    nvim
}

function y {
	$tmp = (New-TemporaryFile).FullName
	yazi.exe $args --cwd-file="$tmp"
	$cwd = Get-Content -Path $tmp -Encoding UTF8
	if ($cwd -and $cwd -ne $PWD.Path -and (Test-Path -LiteralPath $cwd -PathType Container)) {
		Set-Location -LiteralPath (Resolve-Path -LiteralPath $cwd).Path
	}
	Remove-Item -Path $tmp
}
