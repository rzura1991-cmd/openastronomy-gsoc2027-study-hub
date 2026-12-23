# OpenAstronomy GSoC 2027 Study Hub & Curriculum

**Author:** Raul Zura (ORCID: 0009-0007-8806-8710)  
**Companion Code Repo:** `roman-carina-cutout-pipeline`

## Overview

This repository serves as the version-controlled documentation, prompt suite, methodology trade-off log, and JT mentor scorecard hub for preparing the **OpenAstronomy GSoC 2027** Roman Space Telescope pipeline and browser viewer curriculum. Binary handouts (PDF slide decks, screencast recordings, and raw FITS/ASDF files) remain in Google Drive or local storage while Markdown (`.md`) and CSV (`.csv`) files serve as the single source of truth for clean `git diff` auditing.

## Repository Structure

- `syllabus/` — Master 5-Stage Blueprint (`PY-01`–`PY-14`, `JS-01`–`JS-04`, `Deploy`) and 4-gate methodology evaluation rules.
- `prompts/` — Separated Gemini Live voice prompts (Part I Study Group & TA, Part II 6-Classmate Teach-the-Class Rehearsal, Part III 3-Persona JT Mentor Panel + global voice fallbacks).
- `methods/` — 3-bullet trade-off logs (`METH-01.md` through `METH-14.md`).
- `slides/` — Part B.1 asynchronous video slide outlines and presentation notes (`stage1`–`stage5`).
- `deliverables/` — Asymmetric essays (`ESS-PY-01`–`04`, `JS-ESS-01`–`02`), archival benchmark notes, and 1-page lab summaries.
- `tracking/` — Styled Excel roadmap (`GSoC2027_Roadmap_v8_with_Methods_Styled.xlsx`), auto-exported UTF-8 CSVs (`tracking/csv/`), and `jt_error_ledger.md`.
- `scripts/` — PowerShell CSV export (`Export-TrackerCsv.ps1`) and Git pre-commit hook installer (`Install-GitHooks.ps1`).

## Quick Start

```powershell
git init -b main
.\scripts\Install-GitHooks.ps1
git add .
git commit -m "Initialize OpenAstronomy GSoC 2027 study hub"
```
