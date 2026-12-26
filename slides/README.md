# Slides — Part B.1 Asynchronous Video Outlines (v9 Unified 5-Stage)

Store the 5-to-8 slide outlines and screencast notes used for Part B.1 asynchronous presentations (target: 7–10 minutes per stage). Consolidated stage blueprints and realignment notes live in **`Guidelines presentation.pdf`** (and **`GSoC2027_Unified_5Stage_Presentation_Guidelines_v1.md`** if kept in `slides/`).

## Stage-by-Stage Slide Guidelines (Aligned with v9 Unified 5-Stage Crosswalk)

* **Stage 1** (`Guidelines presentation.pdf` — Stage 1 section): Celestial coordinates, `gwcs` vs. `RA---TAN`, solid angle (`Omega_px`), ASDF traversal & `Cutout2D` (`METH-01/02`), streaming `ArrayBuffer` + JSON WCS header (`JS-METH-01/02`), HTML5 Canvas Y-axis flip + 0.5 px offset, and initial viewer parity.
* **Stage 2** (`Guidelines presentation.pdf` — Stage 2 section): Flux-conserving reprojection (`conserve_flux=True`, `reproject_adaptive`), `24x24` SigmaClip `Background2D` (`METH-03/04`), inverse-variance `F184+F213` stacking, and browser `Float32Array` + `Uint8ClampedArray` LUT / 3-channel `asinh` stretch rendering (`METH-09`, `JS-METH-03/04`, `JS-METH-05/06`).
* **Stage 3** (`Guidelines presentation.pdf` — Stage 3 section): Unit cancellation (`MJy/sr` to AB mag), multi-threshold deblending & Kron AB photometry (`METH-05/06`), multi-extension FITS/DS9 export, and layered HTML5 Canvas + inverse affine pan/zoom matrix (`METH-10`, `JS-METH-07/08`) achieving `< 0.5 px` cursor-to-WCS parity.
* **Stage 4** (`Guidelines presentation.pdf` — Stage 4 section): Color indices (`C_106-213`), `+1.5 mag` YSO reddening cut, Asinh Lupton RGB & wavelet filtering (`METH-08`), and Pub/Sub `CustomEvent` linked brushing across Canvas, CMD, and Table (`JS-METH-09/10`).
* **Stage 5** (`Guidelines presentation.pdf` — Stage 5 section): `SkyCoord` k-d tree Gaia DR3 / IRSA / 2MASS archival cross-matching (`METH-07`), parallax distance modulus (`mu = 11.99` for Gum 31, `METH-13`), Gaia DR3 optical dropouts, deterministic offline `pytest` fixtures & GitHub Actions CI (`METH-14`), and the `glue` GSoC 2027 bridge.

## Slide Alignment Reference Table (METH-01 through METH-14)

| Stage | Slide File | Core Topics | Python / Cross-Cutting Method IDs | JS Method IDs |
| :--- | :--- | :--- | :--- | :--- |
| Stage 1 | `Guidelines presentation.pdf` | WCS, `gwcs` vs. `RA---TAN`, solid angle, Canvas 0.5 px offset | `METH-01`, `METH-02` | `JS-METH-01`, `JS-METH-02` |
| Stage 2 | `Guidelines presentation.pdf` | Flux conservation, `Background2D`, `1/sigma^2` stack, LUT/asinh stretch | `METH-03`, `METH-04`, `METH-09` | `JS-METH-03`, `JS-METH-04`, `JS-METH-05`, `JS-METH-06` |
| Stage 3 | `Guidelines presentation.pdf` | `MJy/sr` -> AB mag, deblending, Kron photometry, inverse affine pan/zoom | `METH-05`, `METH-06`, `METH-10` | `JS-METH-07`, `JS-METH-08` |
| Stage 4 | `Guidelines presentation.pdf` | Color indices, `+1.5 mag` cut, Lupton RGB & wavelet, linked brushing | `METH-08` | `JS-METH-09`, `JS-METH-09/10` |
| Stage 5 | `Guidelines presentation.pdf` | `SkyCoord` k-d tree cross-match, `mu = 11.99`, offline `pytest` & CI | `METH-07`, `METH-13`, `METH-14` | Static GitHub Pages parity |

## Rehearsal & Defense Checklist

* **Target length:** 7–10 minutes per stage (5–8 slides).
* **Cross-check before recording:** Verify that every slide's stage number and `METH-` label matches `tracking/GSoC2027_Roadmap_v9_Unified_5Stage.xlsx`, `tracking/csv_exports/Unified_5Stage_Crosswalk.csv`, and `methods/METH-01.md`–`METH-14.md`.
* **Voice rehearsal pairing:** Use `prompts/Gemini_Live_Voice_Prompts_Master_Aligned_v2.md` (Part II for Teach-the-Class Rehearsal, Part III for JT 3-Iteration Mentor Panel Defense).