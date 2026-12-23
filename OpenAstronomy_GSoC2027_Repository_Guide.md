# OpenAstronomy GSoC 2027 Study Hub — Repository Setup & CSV Automation Guide

> Canonical Markdown reference compiling the repository naming, initialization, file placement, Excel-to-CSV export automation, Git pre-commit hook, and starter bundle setup for `F:\openastronomy-gsoc2027-study-hub`.

---

## How the Three Prompts Are Separated

In `prompts/Gemini_Live_Voice_Prompts_Master_Aligned_v2.md`, the voice prompts are separated so each rehearsal mode has its own pacing, roles, and scoring rules while sharing the global spoken fallback commands:

- **Part I — Study Group & Mock TA Office Hours:** 4-role conversational warm-up (**Mateo**, **Elena**, **Tariq**, and **The TA**) across Stages 1–5 to build intuition and test core methodology trade-offs.
- **Part II — Part B.2 Teach-the-Class Presentation Rehearsal (Separated):** 6-classmate rehearsal (**Mateo**, **Sofía**, **Carlos**, **Valeria**, **Diego**, and **Camila**) enforcing the 2–3 minute uninterrupted lecture before Q&A and gentle coaching without strict JT scoring.
- **Part III — Part B.3 JT 3-Iteration Review Protocol with the 3-Persona Mentor Panel (Separated):** Scored defense with the 6 classmates followed by **Mentor 1** (Astropy / WCS Data Integrity Specialist, 30 pts), **Mentor 2** (`glue` UI/UX & Visualization Maintainer, 25 pts), and **Mentor 3** (Skeptical GSoC 2027 Program Administrator, 45 pts across edge-case defense and pacing), outputting the 0–100 JT Scorecard, 1 concrete fix per mentor, and 3-item Error Ledger.
- **Global Voice Commands:** *Give me a hint*, *I'm going to check on the references*, *Let's switch to the next question*, *Let's go to the TA*, *Switch focus to Python/JavaScript/Astrophysics*, *Let's adjourn for today*, and *Repeat that checkpoint slowly*.

---

## Top 3 Repository Name Options

1. **`openastronomy-gsoc2027-study-hub` (Recommended):** Clear, professional scope covering 5-stage study guides, Gemini Live prompts, methodology logs, slide outlines, and JT scorecards.
2. **`roman-pipeline-mastery-docs`:** Anchors directly to `roman_pixel_pipeline2.py` and `web_viewer/` learning tracks.
3. **`gsoc2027-jt-curriculum`:** Concise naming focused on the 5-stage Jóvenes Talento (JT) defense and methodology benchmarks.

---

## PowerShell Script to Initialize Your New Repository

On GitHub, create a new empty repository named `openastronomy-gsoc2027-study-hub` (leave **Add a README file** unchecked), then run:

```powershell
# 1. Create and enter the repository directory
$RepoName = "openastronomy-gsoc2027-study-hub"
New-Item -ItemType Directory -Path "F:\$RepoName" -Force | Out-Null
Set-Location "F:\$RepoName"

# 2. Create clean subdirectories for diff-friendly Markdown/CSV tracking
$Folders = @("syllabus", "prompts", "methods", "slides", "deliverables", "tracking", "scripts")
foreach ($Folder in $Folders) {
    New-Item -ItemType Directory -Path $Folder -Force | Out-Null
}

# 3. Create .gitignore (keep repo lightweight; store large videos/raw FITS in Google Drive)
@"
.DS_Store
Thumbs.db
*.tmp
~`$*.xlsx
*.mp4
*.mkv
"@ | Out-File -FilePath ".gitignore" -Encoding utf8

# 4. Create master README.md
@"
# OpenAstronomy GSoC 2027 Study Hub & Curriculum

**Companion Code Repo:** `roman-carina-cutout-pipeline`

## Repository Structure
- `syllabus/` — Master 5-Stage Blueprint & Methodology Evaluation Rules
- `prompts/` — Separated Gemini Live Voice Prompts
- `methods/` — 3-Bullet Trade-Off Logs (`METH-01` to `METH-14`)
- `slides/` — Part B.1 Asynchronous Video Slide Decks (`stage1`–`stage5`)
- `deliverables/` — Asymmetric Essays & 1-Page Lab Notes
- `tracking/` — Workbook, CSV exports, & JT Error Ledger
- `scripts/` — PowerShell export & hook installer utilities
"@ | Out-File -FilePath "README.md" -Encoding utf8

# 5. Create starter JT Error Ledger in tracking/
@"
# JT Mentor Defense Scorecard & Error Ledger

| Date | Stage | JT Iteration | Math/Units (30) | Feynman Clarity (25) | Edge-Cases (25) | Pacing (20) | Total (100) | JT Rank | 3 Error Ledger Items |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| TBD | Stage 1 | Iter 1 | 0 | 0 | 0 | 0 | 0 | Novice | Pending first run |
"@ | Out-File -FilePath "tracking\jt_error_ledger.md" -Encoding utf8

# 6. Initialize Git, commit, and push to GitHub
git init -b main
git add .
git commit -m "Initialize OpenAstronomy GSoC 2027 curriculum and evaluation hub"
git remote add origin "https://github.com/<your-username>/openastronomy-gsoc2027-study-hub.git"
git push -u origin main
```

---

## Where to Drop the Files We Just Generated

Place each generated artifact into its matching repository folder before committing:

| Generated File | Destination Folder |
| :--- | :--- |
| `GSoC2027_Master_5Stage_Blueprint_Aligned.md` | `syllabus/` |
| `How_Methodologies_Are_Evaluated.md` | `syllabus/` |
| `Gemini_Live_Voice_Prompts_Master_Aligned_v2.md` | `prompts/` |
| `GSoC2027_Stage5_Video_Slide_Outline.pdf` (and Stages 1–4 outlines) | `slides/` |
| `GSoC2027_Roadmap_v8_with_Methods.xlsx` (or `_Styled.xlsx`) | `tracking/` |
| `METH-01.md` – `METH-14.md` | `methods/` |
| `Export-TrackerCsv.ps1`, `Install-GitHooks.ps1` | `scripts/` |

---

## 1. Create the Export Script (scripts/Export-TrackerCsv.ps1)

Save the following script at `F:\openastronomy-gsoc2027-study-hub\scripts\Export-TrackerCsv.ps1`:

```powershell
[CmdletBinding()]
param(
    [string]$WorkbookPath = "tracking\GSoC2027_Roadmap_v8_with_Methods_Styled.xlsx",
    [string]$OutputDir    = "tracking\csv",
    [string]$PythonExe    = "python"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# Fallback: if exact path isn't found, automatically pick the most recently modified .xlsx in trackingif (-not (Test-Path $WorkbookPath)) {
    $LatestXlsx = Get-ChildItem -Path "tracking\*.xlsx" -ErrorAction SilentlyContinue |
                  Where-Object { $_.Name -notlike "~$*" } |
                  Sort-Object LastWriteTime -Descending |
                  Select-Object -First 1
    if ($LatestXlsx) {
        $WorkbookPath = $LatestXlsx.FullName
        Write-Host "Auto-selected latest workbook: $($LatestXlsx.Name)"
    } else {
        Write-Warning "No .xlsx workbook found in tracking\. Skipping CSV export."
        exit 0
    }
}

New-Item -ItemType Directory -Path $OutputDir -Force | Out-Null

$PyCode = @"
import csv, os, re, sys, openpyxl

wb_path, out_dir = sys.argv[1], sys.argv[2]
wb = openpyxl.load_workbook(wb_path, data_only=True)

for name in wb.sheetnames:
    ws = wb[name]
    safe_name = re.sub(r'[^A-Za-z0-9_-]+', '_', name.strip()).strip('_')
    out_path = os.path.join(out_dir, f'{safe_name}.csv')
    with open(out_path, 'w', newline='', encoding='utf-8') as f:
        writer = csv.writer(f)
        for row in ws.iter_rows(values_only=True):
            if any(cell is not None for cell in row):
                writer.writerow(['' if c is None else str(c).replace('\r\n', ' ').replace('\n', ' ') for c in row])
    print(f'Exported: {out_path}')
"@

& $PythonExe -c $PyCode $WorkbookPath $OutputDir
if ($LASTEXITCODE -ne 0) {
    throw "CSV export failed. Ensure openpyxl is available in '$PythonExe'."
}
```

---

## 2. Wire It to Run Automatically Before Every git

Create `.git/hooks/pre-commit` with Unix LF line endings (no BOM) so Git runs `scripts/Export-TrackerCsv.ps1` and stages the generated CSV files automatically before every `git commit`:

```powershell
New-Item -ItemType Directory -Path "scripts" -Force | Out-Null

$HookContent = @'
#!/bin/sh
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "scripts/Export-TrackerCsv.ps1"
if [ $? -ne 0 ]; then
  echo "Pre-commit CSV export failed. Aborting commit."
  exit 1
fi
git add tracking/csv/*.csv
'@

[System.IO.File]::WriteAllText("$PWD\.git\hooks\pre-commit", ($HookContent -replace "`r`n", "`n"))
```

---

## 3. What Happens on Every Commit

1. You edit `tracking\GSoC2027_Roadmap_v8_with_Methods_Styled.xlsx` (updating statuses, milestones, or JT scores) and save it.
2. You stage the workbook and run `git commit -m "Update Stage 1 milestones and JT score"`.
3. Git's `pre-commit` hook runs `scripts/Export-TrackerCsv.ps1` using `openpyxl` (`data_only=True`), regenerating UTF-8 CSVs under `tracking/csv/` (such as `Roadmap_Dashboard.csv`, `Methodology_Tracker.csv`, and `Stage_Evaluations_Matrix.csv`) and staging them in the same commit.
4. You can inspect exact line-by-line changes with `git diff HEAD~1 tracking/csv/`.

---

## 1. Update scripts/Export-TrackerCsv.ps1

Point the default `$WorkbookPath` parameter to `tracking\GSoC2027_Roadmap_v8_with_Methods_Styled.xlsx` while keeping the `Get-ChildItem` newest-workbook fallback block in place so future renames (`_v9`, `_Final`) continue exporting without manual hook edits.

---

## 2. Why That Auto-Fallback Is Worth Adding

- **Zero broken hooks:** Future workbook renames automatically resolve to the latest non-lock `.xlsx` file in `tracking\`.
- **Temp-file safety:** Filtering out `~$*` prevents Excel lock files from interrupting commits if the workbook is left open.

---

## 3. What Happens on Every Commit

With the auto-fallback active, renaming or iterating the workbook still produces atomic commits containing both the `.xlsx` file and its refreshed `tracking/csv/*.csv` snapshots for `git diff` auditing.

---

## What Is Inside the Starter ZIP

The `openastronomy-gsoc2027-study-hub-starter.zip` bundle provides the core repository layout:

- `README.md` and `.gitignore`
- `syllabus/GSoC2027_Master_5Stage_Blueprint_Aligned.md` and `syllabus/How_Methodologies_Are_Evaluated.md`
- `prompts/Gemini_Live_Voice_Prompts_Master_Aligned_v2.md`
- `methods/METH-01.md` – `METH-14.md` (3-bullet trade-off log templates)
- `tracking/methodology_tracker.csv` and `tracking/jt_error_ledger.md`
- `scripts/Export-TrackerCsv.ps1` (and `scripts/Install-GitHooks.ps1` when present)

---

## Quick Setup After Unzipping

1. Extract the starter ZIP into `F:\openastronomy-gsoc2027-study-hub`.
2. Move your workbook into `tracking\` and your presentation PDFs into `slides\`.
3. Run:

```powershell
.\scripts\Install-GitHooks.ps1
git add .
git commit -m "Initialize OpenAstronomy GSoC 2027 study hub"
```

---

## What Is Packaged Inside the ZIP

The pre-configured bundle includes `tracking/GSoC2027_Roadmap_v8_with_Methods_Styled.xlsx`, pre-exported `tracking/csv/*.csv` files, `scripts/Export-TrackerCsv.ps1` (with auto-fallback), `methods/METH-01.md`–`METH-14.md`, `tracking/jt_error_ledger.md`, and scaffolding READMEs for `slides/` and `deliverables/`.

---

## Quick Setup After Unzipping to F:\openastronomy-gsoc2027-study-hub

1. Copy aligned Markdown guides into `syllabus\` and `Gemini_Live_Voice_Prompts_Master_Aligned_v2.md` into `prompts\`.
2. Copy `stage1`–`stage5` slide PDFs into `slides\`.
3. Initialize Git (if not already initialized), install the pre-commit hook, and make the initial commit:

```powershell
git init -b main
.\scripts\Install-GitHooks.ps1
git add .
git commit -m "Initialize OpenAstronomy GSoC 2027 study hub"
```

---

## How to use the PowerShell installer script

1. Save `Install-GitHooks.ps1` at `F:\openastronomy-gsoc2027-study-hub\scripts\Install-GitHooks.ps1`.
2. Ensure `git init` has already been executed in the repository root.
3. Run `.\scripts\Install-GitHooks.ps1` in PowerShell.
4. The script resolves the repository root from `$PSScriptRoot`, verifies `.git\hooks`, and writes `.git\hooks\pre-commit` with UTF-8 (no BOM) and LF line endings so Git executes `scripts/Export-TrackerCsv.ps1` and stages `tracking/csv/*.csv` on every commit.
