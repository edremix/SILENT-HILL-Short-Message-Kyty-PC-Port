Attempting to perform the InitializeDefaultDrives operation on the 'FileSystem' provider failed.
Add-Type -AssemblyName System.Windows.Forms

$ErrorActionPreference = 'Stop'
$productName = 'Silent Hill Short Message PC-Port by edremix'
$defaultInstall = Join-Path $env:LOCALAPPDATA 'Programs\Silent Hill Short Message PC-Port by edremix'
$payloadZip = Join-Path $PSScriptRoot 'SilentHill-Portable-1.0.0.zip'

function Show-Error([string]$message) {
    [System.Windows.Forms.MessageBox]::Show($message, $productName, 'OK', 'Error') | Out-Null
}

try {
    if (-not (Test-Path -LiteralPath $payloadZip)) {
        throw "The package file is missing: $payloadZip"
    }

    $gameDialog = New-Object System.Windows.Forms.FolderBrowserDialog
    $gameDialog.Description = 'Select your own extracted PS5 game folder. It must contain eboot.bin.'
    $gameDialog.ShowNewFolderButton = $false
    if ($gameDialog.ShowDialog() -ne [System.Windows.Forms.DialogResult]::OK) { exit 1 }

    $gameSource = (Resolve-Path -LiteralPath $gameDialog.SelectedPath).Path
    if (-not (Test-Path -LiteralPath (Join-Path $gameSource 'eboot.bin'))) {
        $nestedGame = Join-Path $gameSource 'PPSA10112-app'
        if (Test-Path -LiteralPath (Join-Path $nestedGame 'eboot.bin')) {
            $gameSource = (Resolve-Path -LiteralPath $nestedGame).Path
        } else {
            throw 'The selected folder does not contain eboot.bin. Select the extracted PPSA10112-app folder.'
        }
    }

    New-Item -ItemType Directory -Force -Path $defaultInstall | Out-Null
    $installDialog = New-Object System.Windows.Forms.FolderBrowserDialog
    $installDialog.Description = 'Choose where to install the port. The suggested per-user folder needs no administrator rights.'
    $installDialog.ShowNewFolderButton = $true
    $installDialog.SelectedPath = $defaultInstall
    if ($installDialog.ShowDialog() -ne [System.Windows.Forms.DialogResult]::OK) { exit 1 }
    $installDir = [IO.Path]::GetFullPath($installDialog.SelectedPath)

    if ((Test-Path -LiteralPath (Join-Path $installDir 'Kyty\kyty_emulator.exe')) -and
        [System.Windows.Forms.MessageBox]::Show('This folder already contains the port. Continue and update its program files?', $productName, 'YesNo', 'Question') -ne [System.Windows.Forms.DialogResult]::Yes) {
        exit 1
    }

    $installedGame = Join-Path $installDir 'PPSA10112-app'
    $skipGameCopy = $false
    if (Test-Path -LiteralPath $installedGame) {
        $existingFull = [IO.Path]::GetFullPath($installedGame).TrimEnd('\')
        $sourceFull = [IO.Path]::GetFullPath($gameSource).TrimEnd('\')
        if ($existingFull -eq $sourceFull) {
            $skipGameCopy = $true
        } else {
            throw "A game folder already exists at $installedGame. Move it out of the installation folder before choosing a different copy."
        }
    }

    Expand-Archive -LiteralPath $payloadZip -DestinationPath $installDir -Force
    if (-not $skipGameCopy) { Copy-Item -LiteralPath $gameSource -Destination $installedGame -Recurse }

    $config = "@echo off`r`nset `"KYTY_HOME=%~dp0Kyty`"`r`nset `"GAME_DIR=$installedGame`"`r`n"
    [IO.File]::WriteAllText((Join-Path $installDir 'config.local.cmd'), $config, [Text.Encoding]::ASCII)

    $shell = New-Object -ComObject WScript.Shell
    $desktopLink = $shell.CreateShortcut((Join-Path ([Environment]::GetFolderPath('Desktop')) "$productName.lnk"))
    $desktopLink.TargetPath = Join-Path $installDir 'Start-SilentHill.cmd'
    $desktopLink.WorkingDirectory = $installDir
    $desktopLink.IconLocation = Join-Path $installDir 'SilentHill-Icon.ico'
    $desktopLink.Save()

    $startMenu = Join-Path ([Environment]::GetFolderPath('Programs')) $productName
    New-Item -ItemType Directory -Force -Path $startMenu | Out-Null
    $menuLink = $shell.CreateShortcut((Join-Path $startMenu "$productName.lnk"))
    $menuLink.TargetPath = Join-Path $installDir 'Start-SilentHill.cmd'
    $menuLink.WorkingDirectory = $installDir
    $menuLink.IconLocation = Join-Path $installDir 'SilentHill-Icon.ico'
    $menuLink.Save()

    [System.Windows.Forms.MessageBox]::Show("Installation is complete.`r`n`r`nGame files were copied into:`r`n$installedGame`r`n`r`nLaunch from the desktop or Start menu.", $productName, 'OK', 'Information') | Out-Null
} catch {
    Show-Error $_.Exception.Message
    exit 1
}

