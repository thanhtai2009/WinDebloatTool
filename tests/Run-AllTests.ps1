<#
.SYNOPSIS
    Runs all WinDebloat Tool test scripts and prints a summary.
#>
$ErrorActionPreference = 'Continue'
$testsDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$exe = if ($PSVersionTable.PSEdition -eq 'Core') { 'pwsh' } else { 'powershell.exe' }

$suites = @(
    'Test-Parse.ps1'
    'Test-PS2Compat.ps1'
    'Test-Offline.ps1'
    'Test-RulesUpdate.ps1'
    'Test-SimpleLocalIso.ps1'
    'Test-LatestIso.ps1'
)

$results = @()
$totalFail = 0

foreach ($s in $suites) {
    $path = Join-Path $testsDir $s
    Write-Host ''
    Write-Host "=== Running $s ===" -ForegroundColor Cyan
    & $exe -NoProfile -ExecutionPolicy Bypass -File $path
    $code = $LASTEXITCODE
    if ($code -ne 0) { $totalFail++ }
    $results += New-Object PSObject -Property @{ Suite = $s; ExitCode = $code; Status = $(if ($code -eq 0) { 'PASS' } else { 'FAIL' }) }
}

Write-Host ''
Write-Host '=== Summary ===' -ForegroundColor Cyan
foreach ($r in $results) {
    $color = if ($r.Status -eq 'PASS') { 'Green' } else { 'Red' }
    Write-Host ("{0,-4} {1} (exit {2})" -f $r.Status, $r.Suite, $r.ExitCode) -ForegroundColor $color
}

if ($totalFail -gt 0) { exit 1 }
exit 0
