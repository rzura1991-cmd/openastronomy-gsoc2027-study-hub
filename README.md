# OpenAstronomy GSoC 2027 Curriculum & JT Defense Hub (v9 Unified 5-Stage Bundle)

Pre-configured with **`GSoC2027_Roadmap_v9_Unified_5Stage.xlsx`** and the auto-detecting **`scripts/Export-TrackerCsv.ps1`** script.

## Contents
* `tracking/GSoC2027_Roadmap_v9_Unified_5Stage.xlsx` — Unified 5-Stage v9 workbook (synced with the 5-Stage Cross-Walk and CSV exports in `tracking/csv_exports/`).
* `scripts/Export-TrackerCsv.ps1` — Auto-detects the newest `GSoC2027_Roadmap_v*_with_Methods*.xlsx` (ignoring `~$*` lock files) and exports each sheet to CSV.
* `tracking/jt_error_ledger.md` — Mentor panel error ledger template.
* `prompts/Gemini_Live_Voice_Prompts_Master_Aligned_v2.md` — Separated Parts I, II, and III voice prompts.
* `docs/methods/METH-01.md` – `METH-14.md` — Pre-filled 3-bullet trade-off templates.
* `GSoC2027_Master_5Stage_Blueprint_Aligned.md` & `How_Methodologies_Are_Evaluated.md` — Aligned curriculum and evaluation docs.

## Usage (PowerShell)
```powershell
.\scripts\Export-TrackerCsv.ps1
git add .
git commit -m "Sync v9 Unified 5-Stage roadmap workbook and CSV exports"
```

## 📚 Syllabus & Unified 5-Stage Cross-Walk
* **[Unified 5-Stage Cross-Walk (Markdown)](syllabus/Unified_5Stage_Crosswalk.md)** — 1-to-1 curriculum and methodology mapping across Stages 1–5 (PY-01–16 & JS-01–04).
* **[Unified 5-Stage Cross-Walk (PDF)](syllabus/Unified_5Stage_Crosswalk.pdf)** — Printable landscape reference table for end-of-stage defenses and weekly tracking.
