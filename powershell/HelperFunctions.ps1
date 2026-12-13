# HelperFunctions.ps1
# Reusable helper functions for PowerShell scripts and bootstrap

function Write-StowError([string]$message) {
	[Console]::ForegroundColor = 'red'
	[Console]::Error.WriteLine($message)
	[Console]::ResetColor()
}

function Write-Warn([string]$message) {
	[Console]::ForegroundColor = 'yellow'
	[Console]::Error.WriteLine($message)
	[Console]::ResetColor()
}

function StowFile([String]$link, [String]$target) {
	$file = Get-Item $link -ErrorAction SilentlyContinue

	if ($file) {
		if ($file.LinkType -ne "SymbolicLink") {
			Write-StowError "$($file.FullName) already exists and is not a symbolic link"
			return
		}
		elseif ($file.Target -ne $target) {
			Write-StowError "$($file.FullName) already exists and points to '$($file.Target)', it should point to '$target'"
			return
		}
		else {
			Write-Verbose "$($file.FullName) already linked"
			return
		}
	}
	else {
		$folder = Split-Path $link
		if (-not (Test-Path $folder)) {
			Write-Verbose "Creating folder $folder"
			New-Item -Type Directory -Path $folder
		}
	}

	Write-Verbose "Creating link $link to $target"
	(New-Item -Path $link -ItemType SymbolicLink -Value $target -ErrorAction Continue).Target
}

function Stow([String]$package, [String]$target) {
	if (-not $target) {
		Write-StowError "Could not define the target link folder of $package"
	}

	ls $DotFilesPath\$package | % {
		if (-not $_.PSIsContainer) {
			StowFile (Join-Path -Path $target -ChildPath $_.Name) $_.FullName
		}
	}
}

function Install([String]$package) {
	if (-not ((choco list $package --exact --local-only --limitoutput) -like "$package*")) {
		Write-Verbose "Installing package $package"
		choco install $package -y
	}
	else {
		Write-Verbose "Package $package already installed"
	}
}

function WingetInstall([String]$packageId) {
	winget install --id $packageId --exact --no-upgrade --silent --accept-package-agreements --accept-source-agreements
}

function DownloadFile([string]$url, [string]$target, [string]$hash) {
	if (Test-Path $target) {
		Write-Verbose "$target already downloaded"
	}
	else {
		Write-Verbose "Downloading $url to $target"
		try {
			(New-Object System.Net.WebClient).DownloadFile($url, $target)
		}
		catch {
			Write-StowError $_
		}
		$targethash = Get-FileHash $target -Algorithm "SHA256"

		$diff = 0
		Compare-Object -Referenceobject $hash -Differenceobject $targethash.Hash | % { If ($_.Sideindicator -ne " ==") { $diff += 1 } }

		if ($diff -ne 0) {
			Write-StowError "Downloaded file '$target' from url '$url' does not match expected hash!`nExpected: $hash`nActual  : $($targethash.Hash)"
		}
	}
}

function SetEnvVariable([string]$target, [string]$name, [string]$value) {
	$existing = [Environment]::GetEnvironmentVariable($name, $target)
	if ($existing) {
		Write-Verbose "Environment variable $name already set to '$existing'"
	}
	else {
		Write-Verbose "Adding the $name environment variable to '$value'"
		[Environment]::SetEnvironmentVariable($name, $value, $target)
	}
}

