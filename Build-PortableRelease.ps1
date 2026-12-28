param(
    [Parameter()]
    [ValidatePattern('^\d+\.\d+\.\d+$')]
    [string]$Version = '1.0.1'
)

$ErrorActionPreference = 'Stop'
$projectRoot = [System.IO.Path]::GetFullPath($PSScriptRoot)
$stage = Join-Path ([System.IO.Path]::GetTempPath()) ("SilentHill-release-" + [guid]::NewGuid().ToString('N'))
$archiveName = "silent-hill-short-message-pc-port-by-edremix-v$Version-windows-x64.zip"
$archivePath = Join-Path $projectRoot $archiveName
$include = @(
    'Kyty',
    'docs',
    'CHANGELOG.md',
    'README.md',
    'RELEASE_NOTES.md',
    'SilentHill-Icon.ico',
    'SilentHill-Icon.png',
    'Start-SilentHill.cmd',
    'config.example.cmd',
    'recomplauncher.json'
)

if (Test-Path -LiteralPath $archivePath) {
    throw "Refusing to overwrite an existing release archive: $archivePath"
}

New-Item -ItemType Directory -Path $stage | Out-Null
try {
    foreach ($relativePath in $include) {
        $source = Join-Path $projectRoot $relativePath
        if (-not (Test-Path -LiteralPath $source)) {
            throw "Required release input is missing: $relativePath"
        }
        Copy-Item -LiteralPath $source -Destination $stage -Recurse
    }

    # Kyty creates these data folders beside its executable during normal runs.
    # They are per-user caches/state and must never enter a public package.
    foreach ($runtimeDataName in @('_DownloadData', '_PipelineCache', '_SaveData', '_Trophies')) {
        $runtimeDataPath = Join-Path $stage (Join-Path 'Kyty' $runtimeDataName)
        if (Test-Path -LiteralPath $runtimeDataPath) {
            Remove-Item -LiteralPath $runtimeDataPath -Recurse -Force
        }
    }

    if (-not (Test-Path -LiteralPath (Join-Path $stage 'recomplauncher.json'))) {
        throw 'recomplauncher.json must be at the root of the release ZIP.'
    }
    if (-not (Test-Path -LiteralPath (Join-Path $stage 'Start-SilentHill.cmd'))) {
        throw 'Start-SilentHill.cmd must be at the root of the release ZIP.'
    }
    $startScript = Join-Path $stage 'Start-SilentHill.cmd'
    $startScriptInfo = Get-Item -LiteralPath $startScript
    if ($startScriptInfo.Length -eq 0 -or [string]::IsNullOrWhiteSpace((Get-Content -LiteralPath $startScript -Raw))) {
        throw 'Start-SilentHill.cmd is empty. Refusing to build a release without a usable launcher.'
    }

    Compress-Archive -Path (Join-Path $stage '*') -DestinationPath $archivePath -CompressionLevel Optimal

    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $archive = [System.IO.Compression.ZipFile]::OpenRead($archivePath)
    try {
        $entries = @($archive.Entries | ForEach-Object { $_.FullName })
        $forbidden = @($entries | Where-Object {
            $_ -match '(^|/)(PPSA10112-app|eboot\.bin|sce_sys|savedata|config\.local\.cmd|logs)(/|$)' -or
            $_ -match '(^|/)Kyty/(_DownloadData|_PipelineCache|_SaveData|_Trophies)(/|$)' -or
            $_ -match '\.(pkg|elf|self)$'
        })
        if ($entries -notcontains 'recomplauncher.json') {
            throw 'The packaged ZIP does not contain recomplauncher.json at its root.'
        }
        $packagedStart = $archive.GetEntry('Start-SilentHill.cmd')
        if ($null -eq $packagedStart -or $packagedStart.Length -eq 0) {
            throw 'The packaged ZIP does not contain a non-empty Start-SilentHill.cmd at its root.'
        }
        if ($forbidden.Count -gt 0) {
            throw "The package includes game or user data: $($forbidden -join ', ')"
        }
        [PSCustomObject]@{
            Archive = $archivePath
            Files = $entries.Count
            GameOrUserFiles = $forbidden.Count
            SHA256 = (Get-FileHash -LiteralPath $archivePath -Algorithm SHA256).Hash
        } | Format-List
    }
    finally {
        $archive.Dispose()
    }
}
finally {
    $tempRoot = [System.IO.Path]::GetFullPath([System.IO.Path]::GetTempPath()).TrimEnd([System.IO.Path]::DirectorySeparatorChar) + [System.IO.Path]::DirectorySeparatorChar
    $stageFull = [System.IO.Path]::GetFullPath($stage)
    if ($stageFull.StartsWith($tempRoot, [System.StringComparison]::OrdinalIgnoreCase) -and (Test-Path -LiteralPath $stageFull)) {
        Remove-Item -LiteralPath $stageFull -Recurse -Force
    }
}
