<#
.SYNOPSIS
    Auto-detects the latest GSoC2027_Roadmap_v*_with_Methods*.xlsx workbook
    (ignoring Excel temp lock files ~$*) and exports its sheets to CSV files
    for clean Git diffs.
#>
param(
    [string]$TrackingDir = (Join-Path $PSScriptRoot "..\tracking"),
    [string]$OutputDir   = (Join-Path $PSScriptRoot "..\tracking\csv_exports")
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path $TrackingDir)) {
    throw "Tracking directory not found: $TrackingDir"
}

$candidates = Get-ChildItem -Path $TrackingDir -Filter "GSoC2027_Roadmap_v*_with_Methods*.xlsx" |
    Where-Object { -not $_.Name.StartsWith("~$") } |
    Sort-Object LastWriteTime -Descending

if (-not $candidates -or $candidates.Count -eq 0) {
    throw "No GSoC2027_Roadmap_v*_with_Methods*.xlsx workbook found in $TrackingDir"
}

$latest = $candidates[0]
Write-Host "Auto-detected workbook: $($latest.FullName)" -ForegroundColor Cyan

New-Item -ItemType Directory -Force -Path $OutputDir | Out-Null

# Try ImportExcel module first; fall back to Python openpyxl if available
if (Get-Module -ListAvailable -Name ImportExcel) {
    $excel = Open-ExcelPackage -Path $latest.FullName
    foreach ($sheetName in $excel.Workbook.Worksheets.Name) {
        $safeName = ($sheetName -replace '[^a-zA-Z0-9_-]', '_')
        $outCsv = Join-Path $OutputDir "$safeName.csv"
        Export-Excel -ExcelPackage $excel -WorksheetName $sheetName -NoHeader |
            Export-Csv -Path $outCsv -NoTypeInformation -Encoding UTF8
        Write-Host "Exported: $outCsv"
    }
    Close-ExcelPackage $excel -NoSave
}
elseif (Get-Command python -ErrorAction SilentlyContinue) {
    $pyCode = @"
import openpyxl, csv, os, re, sys
path, out_dir = sys.argv[1], sys.argv[2]
wb = openpyxl.load_workbook(path, data_only=False)
for name in wb.sheetnames:
    ws = wb[name]
    safe = re.sub(r'[^a-zA-Z0-9_-]', '_', name)
    out_csv = os.path.join(out_dir, f'{safe}.csv')
    with open(out_csv, 'w', newline='', encoding='utf-8') as f:
        w = csv.writer(f)
        for row in ws.iter_rows(values_only=True):
            w.writerow(['' if v is None else v for v in row])
    print(f'Exported: {out_csv}')
"@
    $tmpPy = Join-Path $env:TEMP "export_tracker_csv.py"
    Set-Content -Path $tmpPy -Value $pyCode -Encoding UTF8
    python $tmpPy $latest.FullName $OutputDir
}
else {
    Write-Warning "Neither ImportExcel PowerShell module nor python was found. Install ImportExcel or Python to auto-export CSVs."
}
