# OpenAstronomy GSoC 2027 Curriculum & JT Defense Hub (v8 Bundle)

Pre-configured with **`GSoC2027_Roadmap_v8_with_Methods_Styled.xlsx`** and the auto-detecting **`scripts/Export-TrackerCsv.ps1`** script.

## Contents
* `tracking/GSoC2027_Roadmap_v8_with_Methods_Styled.xlsx` — Styled v8 workbook (includes `METH-13`, `METH-14`, and Stage 5 evaluation/video/oral rows).
* `scripts/Export-TrackerCsv.ps1` — Auto-detects the newest `GSoC2027_Roadmap_v*_with_Methods*.xlsx` (ignoring `~$*` lock files) and exports each sheet to CSV.
* `tracking/jt_error_ledger.md` — Mentor panel error ledger template.
* `prompts/Gemini_Live_Voice_Prompts_Master_Aligned_v2.md` — Separated Parts I, II, and III voice prompts.
* `docs/methods/METH-01.md` – `METH-14.md` — Pre-filled 3-bullet trade-off templates.
* `GSoC2027_Master_5Stage_Blueprint_Aligned.md` & `How_Methodologies_Are_Evaluated.md` — Aligned curriculum and evaluation docs.

## Usage (PowerShell)
```powershell
.\scripts\Export-TrackerCsv.ps1
git add .
git commit -m "Sync v8 roadmap workbook and CSV exports"
```
