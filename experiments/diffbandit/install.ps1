#requires -Version 7.0
[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
if (-not $IsWindows -or [Runtime.InteropServices.RuntimeInformation]::OSArchitecture -ne 'X64') {
    throw 'DiffBandit experiment requires Windows x64.'
}

$version = 'v0.3.0'
$sha256 = '91cc4963d56532e598c16b75d78c35f7ceba23554907f1c66bfdddf6982c69d5'
$package = "diffbandit-$version-x86_64-pc-windows-msvc"
$url = "https://github.com/CoreyKaylor/diffbandit/releases/download/$version/$package.zip"
$dir = Join-Path $env:LOCALAPPDATA "dotfiles-experiments/diffbandit/$version"
$target = Join-Path $dir 'diffbandit.exe'
$temp = New-Item -ItemType Directory -Path (Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString()))
try {
    $zip = Join-Path $temp.FullName "$package.zip"
    Invoke-WebRequest -Uri $url -OutFile $zip
    if ((Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash -ne $sha256) {
        throw 'DiffBandit ZIP checksum mismatch.'
    }
    Expand-Archive -LiteralPath $zip -DestinationPath $temp.FullName
    $source = Join-Path $temp.FullName "$package/diffbandit.exe"
    if (Test-Path -LiteralPath $target) {
        if ((Get-FileHash -LiteralPath $target).Hash -ne (Get-FileHash -LiteralPath $source).Hash) {
            throw "Existing file differs: $target"
        }
    } else {
        New-Item -ItemType Directory -Force -Path $dir | Out-Null
        [IO.File]::Copy($source, $target)
    }
    $target
} finally {
    Remove-Item -LiteralPath $temp.FullName -Recurse -Force
}
