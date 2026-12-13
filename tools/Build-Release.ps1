<#
.SYNOPSIS
    Creates a clean release ZIP of WinDebloat Tool (excludes logs, settings.psd1, work folders, and test/runtime artifacts).
.EXAMPLE
    .\tools\Build-Release.ps1
.EXAMPLE
    .\tools\Build-Release.ps1 -Version 1.2.1 -IncludeTests
#>
param(
    [string]$Version,
    [string]$OutDir,
    [switch]$IncludeTests
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)

if (-not $Version) {
    $changelog = Join-Path $root 'CHANGELOG.md'
    if (Test-Path -LiteralPath $changelog) {
        $m = [regex]::Match([IO.File]::ReadAllText($changelog), '(?m)^##\s+(\d+\.\d+\.\d+)')
        if ($m.Success) { $Version = $m.Groups[1].Value }
    }
    if (-not $Version) { $Version = 'dev' }
}

if (-not $OutDir) { $OutDir = $root }
$zipName = "WinDebloatTool_v$Version.zip"
$zipPath = Join-Path $OutDir $zipName
if (Test-Path -LiteralPath $zipPath) { Remove-Item -LiteralPath $zipPath -Force }

$excludeDirs = @('.git', 'logs', 'rules', 'downloads', 'mount', 'WinDebloat_work', 'W11Debloat_work', 'assets\alt')
if (-not $IncludeTests) { $excludeDirs += 'tests' }

$excludeExts = @('.iso', '.wim', '.esd', '.partial', '.log', '.sha256', '.zip')
$excludeFiles = @('settings.psd1')

$stage = Join-Path ([IO.Path]::GetTempPath()) ("wdt-rel-" + [guid]::NewGuid().ToString('N').Substring(0, 8))
New-Item -ItemType Directory -Path $stage -Force | Out-Null

try {
    $items = Get-ChildItem -LiteralPath $root -Recurse -Force
    foreach ($it in $items) {
        if ($it.PSIsContainer) { continue }
        $rel = $it.FullName.Substring($root.Length + 1)
        $relSlash = $rel -replace '/', '\'

        $skip = $false
        foreach ($d in $excludeDirs) {
            if ($relSlash -eq $d -or $relSlash.StartsWith($d + '\', [StringComparison]::OrdinalIgnoreCase)) { $skip = $true; break }
        }
        if ($skip) { continue }
        if ($excludeFiles -contains $it.Name) { continue }
        if ($excludeExts -contains $it.Extension.ToLowerInvariant()) { continue }
        if ($relSlash -like 'tools\Oscdimg\*' -or ($relSlash -like 'tools\*' -and (@('.exe', '.dll') -contains $it.Extension) -and $relSlash -notlike 'tools\aria2\*')) { continue }

        $dest = Join-Path $stage $rel
        $destDir = Split-Path -Parent $dest
        if (-not (Test-Path -LiteralPath $destDir)) { New-Item -ItemType Directory -Path $destDir -Force | Out-Null }
        Copy-Item -LiteralPath $it.FullName -Destination $dest -Force
    }

    Add-Type -AssemblyName System.IO.Compression.FileSystem
    [IO.Compression.ZipFile]::CreateFromDirectory($stage, $zipPath, [IO.Compression.CompressionLevel]::Optimal, $false)
    Write-Host "Release package created: $zipPath" -ForegroundColor Green
} finally {
    if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage -Recurse -Force -ErrorAction SilentlyContinue }
}
