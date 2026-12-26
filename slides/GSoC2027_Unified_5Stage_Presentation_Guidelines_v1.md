# OpenAstronomy GSoC 2027 — Unified 5-Stage Asynchronous Presentation Guidelines & Slide Outlines

**Consolidated Screencast Blueprints, Stage Realignment Updates, Equation & Visual Specs, and GitHub/Repo Workflow**  
*Sources:* `GSoC Stage 1 Asynchronous Video Presentation Outline.pdf`, `GSoC2027_Stages2_to_4_Video_Slide_Outlines.pdf`, `GSoC2027_Stage5_Video Slide Outline.pdf` | *Realignment Basis:* Unified 5-Stage Cross-Walk (`v9` Roadmap & `methods/METH-01`–`METH-14`)

---

## 1. Stage Realignment Audit & Slide File Update Summary

| Unified Stage | Linked Modules & Methods | Source Outline File(s) | Realignment Status | Required Slide File Updates |
| :--- | :--- | :--- | :--- | :--- |
| **Stage 1** | `PY-01–PY-05`, `JS-01`, `METH-01/02` | `GSoC Stage 1 Asynchronous Video Presentation Outline.pdf` | **Aligned** (1:1 match) | Keep 5-slide outline; update output path note from `docs/` to `syllabus/` or `presentations/` as desired. |
| **Stage 2** | `PY-06–PY-09`, `JS-02`, `METH-03/04`, `JS-METH-03–06` | `GSoC2027_Stages2_to_4_Video_Slide_Outlines.pdf` (Stage 2) | **Aligned** (2A+2B merged) | Confirm `conserve_flux=True`, `Background2D`, `1/σ²` stack, and 60 fps `asinh`/`ZScale` canvas rendering. |
| **Stage 3** | `PY-10`, `JS-03`, `METH-05/06`, `JS-METH-07/08` | `GSoC2027_Stages2_to_4_Video_Slide_Outlines.pdf` (Stage 3) | **Updated** (was split 2B/3) | Fix PDF typo `108 sup6` → `10^6`, `o_m` → `σ_m`, and align Kron AB photometry + `< 0.5 px` overlay. |
| **Stage 4** | `PY-11`, `JS-04`, `METH-07/08`, `JS-METH-09/10` | `GSoC2027_Stages2_to_4_Video_Slide_Outlines.pdf` (Stage 4–5) | **Updated** (decoupled from Stage 5) | Remove Stage 5 distance-modulus/CI slides from Stage 4 deck; focus on `F106 - F213`, extinction, YSO cuts & linked brushing. |
| **Stage 5** | `PY-12–PY-14` (+ bonus `PY-15–16`), Deploy, `METH-09/10`, `METH-13/14` | `GSoC2027_Stage5_Video Slide Outline.pdf` | **Updated** (isolated & reconciled) | Fix `docs/methods/` → `methods/`; verify `μ = 11.99 mag`, offline `pytest` fixtures, and GitHub Pages/Actions CI. |

---

## 2. Stage-by-Stage Presentation Guidelines & Slide Blueprints

### Stage 1: Celestial Coordinates, WCS Projections & Browser Coordinate Mapping (7–10 Min, 5 Slides)
* **Slide 1 (1.5 Min):** Curved sky `(RA, Dec)` vs. flat `200×200` cutout (`Gum 31`, Pixel 586797); Feynman orange-peel analogy.
* **Slide 2 (2.0 Min):** Roman WFI pixel scale `θ = 0.11"`, `θ_rad ≈ 5.333×10^-7 rad`, solid angle `Ω_px ≈ 2.844×10^-13 sr`.
* **Slide 3 (2.0 Min):** `gwcs` boundary slicing vs. `RA---TAN` shared tangent plane in `roman_pixel_pipeline2.py`.
* **Slide 4 (2.0 Min):** FITS bottom-left vs. HTML5 `<canvas>` top-left (`y_canvas = H - 1 - y_fits`), 0- vs. 1-based indexing, CSP/CORS.
* **Slide 5 (1.0 Min):** Verification checklist (`pixelarea_steradians` parity, `< 0.5 px` alignment) and bridge to Stage 2.

### Stage 2: Flux Conservation, Resampling & Noise-Weighted Stacking (7–10 Min, 5 Slides)
* **Slide 1 (1.5 Min):** Surface brightness (`MJy/sr`) vs. total flux; Gum 31 H II nebula contamination; water-in-glass analogy.
* **Slide 2 (2.0 Min):** Inverse-variance stacking `I_stacked = Σ(I_i / σ_i^2) / Σ(1 / σ_i^2)` and `asinh` non-linear quantization.
* **Slide 3 (2.0 Min):** `reproject_adaptive(..., conserve_flux=True)` and `Background2D` (`24×24` px sigma-clipped mesh).
* **Slide 4 (2.0 Min):** `Float32Array` → `ImageData.data` (`Uint8ClampedArray`) and `Number.isNaN` alpha masking (`A = 0`).
* **Slide 5 (1.0 Min):** `< 1%` aperture flux drift check and bridge to Stage 3 Kron photometry.

### Stage 3: Dimensional Analysis, Aperture Photometry & AB Magnitudes (7–10 Min, 5 Slides)
* **Slide 1 (1.5 Min):** Kron elliptical apertures on Gum 31 + `pixel_586797_source_catalog.csv`; golf-score magnitude analogy.
* **Slide 2 (2.0 Min):** `F_ν [Jy] = (Σ I_k) · Ω_px · 10^6`, `m_AB = -2.5 log10(F_ν / 3631 Jy)`, and `σ_m = (2.5 / ln 10)(σ_F / F_ν)`.
* **Slide 3 (2.0 Min):** `detect_sources` / `deblend_sources` and forced Kron apertures across `F106`, `F184`, and `F213`.
* **Slide 4 (2.0 Min):** 1-based FITS/DS9 → 0-based canvas (`x_js = x_fits - 1`), `< 0.5 px` overlay check, hover readout.
* **Slide 5 (1.0 Min):** 3-decimal `m_AB` & `σ_m` verification and bridge to Stage 4 color indices.

### Stage 4: Dust Extinction, YSO Selection & Linked Brushing (7–10 Min, 5 Slides)
* **Slide 1 (1.5 Min):** Infrared CMD isolating Class I/II YSOs in Gum 31; sunset scattering analogy.
* **Slide 2 (2.0 Min):** Color index `C_106-213 = m_AB,F106 - m_AB,F213`, power-law extinction `A_λ ∝ λ^-1.7`, `+1.5 mag` cut.
* **Slide 3 (2.0 Min):** Reddening vectors, Lupton RGB / DS9 region export, and false-positive rejection.
* **Slide 4 (2.0 Min):** `js_lab_05.js` Pub/Sub `CustomEvent` linked brushing across canvas, CMD, and catalog table.
* **Slide 5 (1.0 Min):** Stage 4 readiness gate and handoff to Stage 5 cross-matching & CI.

### Stage 5: Cross-Matching, Distance Modulus, Offline CI & Proposal Bridge (7–10 Min, 6 Slides)
* **Slide 1 (1.25 Min):** End-to-end engineering loop (`roman_pixel_pipeline2.py` → `sources.json` → `web_viewer/` + GitHub Actions CI).
* **Slide 2 (1.5 Min):** `d [pc] = 1000 / ϖ [mas]`, `μ = m - M = 5 log10(d) - 5 = 11.99 mag` (`m_F213 = 24.10 → M_F213 = 12.11`).
* **Slide 3 (1.5 Min):** Deterministic offline mock FITS/ASDF fixtures + `pytest.approx` CI (`tests/test_distance_modulus.py`).
* **Slide 4 (2.0 Min):** GitHub Pages deployment, `< 0.5 px` cursor-to-WCS parity, and `asinh` vs. Lupton RGB check.
* **Slide 5 (1.5 Min):** Scorecard (`METH-13`, `METH-14`, `JS-ESS-02`) and documented limitations in `methods/`.
* **Slide 6 (1.25 Min):** Bridge to OpenAstronomy / `glue` GSoC 2027 proposal (Dec 2026 → Mar 30, 2027).

---

## 3. Recording, Verification & Repository Workflow Tips
* **Capture:** 1080p OBS Studio / Clipchamp / Snipping Tool; verify `pytest` and DevTools frame times before recording.
* **Repository Paths:** Store slide PDFs under `syllabus/` or `presentations/` (matching your study hub layout) and reference `methods/METH-*.md` (not stale `docs/methods/` paths).
* **Defense Prep:** Run the 6-peer Teach-the-Class Q&A focusing on `gwcs` vs. `RA---TAN`, NaN masking, and offline CI edge cases.
