<#
.SYNOPSIS
    One-click installer for the repository's Git pre-commit hook.
.DESCRIPTION
    Configures .git/hooks/pre-commit so every 'git commit' automatically runs
    scripts/Export-TrackerCsv.ps1 and stages updated CSV snapshots in tracking/csv/.
    Writes UTF-8 (without BOM) and Unix LF line endings for POSIX sh compatibility on Windows.
.EXAMPLE
    .\scripts\Install-GitHooks.ps1
#>

[CmdletBinding()]
param(
    [string]$ExportScriptRelativePath = "scripts/Export-TrackerCsv.ps1",
    [string]$CsvGlobRelativePath      = "tracking/csv/*.csv",
    [switch]$Force
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# Resolve repository root relative to this script (expected in <repo>/scripts/)
$RepoRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
$GitDir   = Join-Path $RepoRoot ".git"

if (-not (Test-Path $GitDir)) {
    throw "No .git directory found at '$RepoRoot'. Run 'git init' in the repository root first."
}

$HooksDir = Join-Path $GitDir "hooks"
New-Item -ItemType Directory -Path $HooksDir -Force | Out-Null

$PreCommitPath = Join-Path $HooksDir "pre-commit"

if ((Test-Path $PreCommitPath) -and (-not $Force)) {
    $BackupPath = "$PreCommitPath.bak.$(Get-Date -Format 'yyyyMMddHHmmss')"
    Copy-Item -Path $PreCommitPath -Destination $BackupPath -Force
    Write-Host "Backed up existing pre-commit hook to: $BackupPath" -ForegroundColor Yellow
}

$HookScript = @"
#!/bin/sh
# Auto-installed by scripts/Install-GitHooks.ps1
# Exports Excel roadmap/methodology sheets to diff-friendly UTF-8 CSVs before commit.

if [ -f "$ExportScriptRelativePath" ]; then
    powershell.exe -NoProfile -ExecutionPolicy Bypass -File "$ExportScriptRelativePath"
    if [ `$? -ne 0 ]; then
        echo "[pre-commit] CSV export failed. Aborting commit."
        exit 1
    fi
    git add "$CsvGlobRelativePath" 2>/dev/null || true
fi
"@

# Normalize to Unix LF and write UTF-8 without BOM so Git Bash / sh executes cleanly
$LfContent = ($HookScript -replace "`r`n", "`n")
$Utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText($PreCommitPath, $LfContent, $Utf8NoBom)

# Set executable bit if git/chmod is available (useful on WSL/macOS/Linux and Git for Windows)
if (Get-Command git -ErrorAction SilentlyContinue) {
    Push-Location $RepoRoot
    try {
        git config core.hooksPath .git/hooks | Out-Null
    } finally {
        Pop-Location
    }
}

Write-Host "Successfully installed Git pre-commit hook at: $PreCommitPath" -ForegroundColor Green
Write-Host "Every 'git commit' will now run '$ExportScriptRelativePath' and stage '$CsvGlobRelativePath'." -ForegroundColor Cyan
