# OpenAstronomy GSoC 2027 — Master 5-Stage Blueprint (Aligned)

**Author:** Raul Zura (ORCID: 0009-0007-8806-8710)  
**Pipeline Repositories:** `roman_pixel_pipeline2.py` (Python Backend) & `web_viewer/` (JavaScript Frontend)  
**Standard:** Aligned strictly with the *Standardized End-of-Stage Evaluation Blueprint* and *High-Leverage Asymmetric Deliverable Rules*.

---

## 1. Strategic Deliverable Architecture (High-Leverage Rules)

To maximize engineering readiness before the **March 30, 2027** GSoC proposal deadline without creating redundant writing bottlenecks:
* **Python Track (`roman_pixel_pipeline2.py`):** **4 Essays** (`ESS-PY-01` – `ESS-PY-04`) paired with 4 Labs and 1-page Markdown engineering notes + `pytest` checks.
* **JavaScript Track (`web_viewer/`):** **2 Grouped Essays** (`JS-ESS-01` covering Phases 1–2; `JS-ESS-02` covering Phases 3–4) paired with 4 Labs.
* **Archival Report Benchmark:** **`REP-PY-01-AAS` (v1.1.1)** is completed and tagged on GitHub. Additional multi-column AASTeX reports are intentionally skipped through March 30, 2027 in favor of lightweight Markdown notes, automated `pytest` checks, and oral code defense.
* **Methodology Tracker (`METH-01` – `METH-14`):** No standalone essays. Evaluated across the four embedded gates (Empirical Lab Gate, Part A Written Exam Sections 3–4, 20-min On-the-Fly Coding Probe, and Part B Live Defense). See `How_Methodologies_Are_Evaluated.md`.

---

## 2. Standardized End-of-Stage Evaluation Structure (Applied to All 5 Stages)

Every stage follows the exact same evaluation protocol:

| Component | Duration / Format | Structure & Pass Gate |
| :--- | :--- | :--- |
| **Part A: Written Evaluation** | 45 min timed | **15 min** Numerical · **10 min** 5 MCQs · **10 min** 2 Theory Questions · **10 min** 150-word Technical Critique |
| **On-the-Fly Coding Probe** | 20 min live | 10–20 line memory implementation of core stage method before running the full lab |
| **Part B.1: Async Video** | 7–10 min screencast | 5–8 slides saved as `docs/stageN_presentation.pdf` |
| **Part B.2: Teach-the-Class** | 15 min live Q&A | 2–3 min uninterrupted opening lecture + Q&A with **6 simulated classmates** (Mateo, Sofía, Carlos, Valeria, Diego, Camila) |
| **Part B.3: JT Mentor Loop** | 3 Iterations | **0–100 JT Scorecard** climbing *Novice → Contender → Finalist → JT Medalist* + 3-item Error Ledger |

---

## 3. Five-Stage Master Curriculum Matrix

| Stage | Core Focus | Linked Codes | Methodology IDs | Primary Verification Gate |
| :--- | :--- | :--- | :--- | :--- |
| **Stage 1** | Celestial Coordinates, WCS & Cutouts | `PY-01–PY-05`, `JS-01` | `METH-01`, `METH-02`, `JS-METH-01`, `JS-METH-02` | `Ω_px` derivation & zero-shift canvas cutout (`< 0.01 px` WCS drift) |
| **Stage 2** | Flux Conservation, Resampling & Stacking | `PY-06–PY-09`, `JS-02` | `METH-03–06`, `JS-METH-03–06` | `conserve_flux=True`, inverse-variance SNR & NaN masking |
| **Stage 3** | Aperture Photometry & AB Magnitudes | `PY-10`, `JS-03` | `METH-07`, `METH-08`, `JS-METH-07`, `JS-METH-08` | Unit cancellation (`MJy/sr → m_AB`) & sub-pixel catalog parity (`< 0.5 px`) |
| **Stage 4** | Color Indices, Extinction & YSO Cuts | `PY-11`, `JS-04` | `METH-09`, `METH-10`, `JS-METH-09`, `JS-METH-10` | `+1.5 mag` reddening cut & decoupled `CustomEvent` overlays |
| **Stage 5** | Cross-Matching, Distance Modulus & CI | `PY-12–PY-14`, `Deploy` | `METH-13`, `METH-14` | `μ = 11.99 mag` (Gum 31), offline `pytest` fixtures + GitHub Actions CI |

---

## 4. Stage-by-Stage Curriculum & Evaluation Blueprint

### Stage 1: Celestial Coordinates, WCS Projections & Cutout Extraction (`PY-01–PY-05`, `JS-01`)
* **Core Equations:** `θ_rad = 0.11" × (π / 648,000) ≈ 5.333 × 10⁻⁷ rad` | `Ω_px = θ_rad² ≈ 2.844 × 10⁻¹³ sr`
* **Theory & Pipeline Focus:** Spherical sky coordinates `(α, δ)` mapped via non-linear `gwcs` in Roman Level 3 ASDF files onto a uniform tangent-plane grid (`RA---TAN`). In JavaScript (`JS-01`), reconcile HTML5 `<canvas>` top-left `(0, 0)` origin against FITS/NumPy bottom-left indexing to prevent 0.5 px or vertical-flip offsets.
* **Linked Essay Pair:** `ESS-PY-01` (ASDF/`gwcs` vs. `RA---TAN`) & `JS-ESS-01` (Phases 1–2 grouped: client-side rendering, CSP, canvas flips, non-linear stretch).
* **Mastery Questions:**
  1. Why does slicing a Roman L3 file require `gwcs` instead of assuming uniform square pixels across the mosaic?
  2. How do you prevent a 0.5 px or vertical-flip offset when rendering `cutout_f213.png` and overlays in JavaScript?
* **Resources:** OpenStax *Astronomy 2e* (Ch. 4.1–4.2); Carroll & Ostlie (Ch. 1.3 & 6.1); `astropy.wcs` & `gwcs` ReadTheDocs; *Eloquent JavaScript* (Ch. 14 DOM & Ch. 17 Canvas); MDN `CanvasRenderingContext2D`.

### Stage 2: Flux Conservation, Resampling & Noise-Weighted Stacking (`PY-06–PY-09`, `JS-02`)
* **Core Equations:** `I_stacked = Σ(I_i / σ_i²) / Σ(1 / σ_i²)` | `y_asinh = asinh(cx) / asinh(c)`
* **Theory & Pipeline Focus:** Roman L3 images store surface brightness (`MJy/sr`). Resampling with `conserve_flux=True` scales values by the pixel area ratio to preserve stellar energy. `Background2D` subtracts a `24×24 px` sigma-clipped median mesh inside Gum 31's bright H II nebula, and `F184+F213` combine via inverse-variance weighting. In JS-02, `Float32Array` values map through `asinh`/ZScale stretches into `Uint8ClampedArray` while masking `NaN` edges.
* **Linked Essay Pair:** `ESS-PY-02` (`Background2D`, flux conservation & AB magnitudes) & `JS-ESS-01` (Phases 1–2 grouped).
* **Mastery Questions:**
  1. What photometric error occurs if `conserve_flux=False` during `reproject_adaptive` on `MJy/sr` data?
  2. Why does a 50/50 average degrade SNR relative to `1/σ²` weighting, and how must `NaN` pixels be masked before canvas quantization?
* **Resources:** OpenStax *Astronomy 2e* (Ch. 5.2 & 6.2); Carroll & Ostlie (Ch. 6.2 & 9.2); `reproject` & `photutils.background` user guides; JavaScript.info (Typed Arrays); MDN `ImageData`.

### Stage 3: Dimensional Analysis, Aperture Photometry & AB Magnitudes (`PY-10`, `JS-03`)
* **Core Equations:** `F_ν [Jy] = (Σ I_k) · Ω_px · 10⁶` | `m_AB = -2.5 log₁₀(F_ν [Jy]) + 8.90` | `σ_m = (2.5 / ln 10)(σ_F / F_ν)`
* **Theory & Pipeline Focus:** Summing surface brightness over a Kron aperture yields physical flux after multiplying by `Ω_px` and converting `MJy → Jy`. Pogson's AB magnitude scale converts Janskys to catalog magnitudes and propagates flux uncertainty. In JS-03, interactive hover/click inspection must match `pixel_586797_source_catalog.csv` to sub-pixel accuracy (`< 0.5 px`).
* **Linked Essay Pair:** `ESS-PY-02` (closure) & `JS-ESS-02` (Phases 3–4 grouped: sub-pixel WCS/aperture alignment & deployment).
* **Mastery Questions:**
  1. Walk through unit cancellation from `MJy/sr` to `m_AB`, and explain why `+2.5 mag` equals a 10× fainter source.
  2. How do you verify that clicked aperture centroids in the viewer match `pixel_586797_source_catalog.csv` to sub-pixel accuracy?
* **Resources:** OpenStax *Astronomy 2e* (Ch. 17.1); Carroll & Ostlie (Ch. 3.1–3.2); `photutils.aperture` & `astropy.units`; *Eloquent JavaScript* (Ch. 15 Events); MDN `Math.log10()`.

### Stage 4: Color Indices, Dust Extinction & YSO Selection (`PY-11`, `JS-04`)
* **Core Equations:** `C_106-213 = m_AB,F106 - m_AB,F213` | `A_F106 / A_F213 ≈ (1.06 / 2.13)⁻¹·⁷ ≈ 3.27`
* **Theory & Pipeline Focus:** Interstellar dust in Gum 31 scatters shorter infrared wavelengths (`F106`, 1.06 µm) more strongly than longer wavelengths (`F213`, 2.13 µm) following `A_λ ∝ λ⁻¹·⁷`. A `+1.5 mag` reddening cut isolates deeply embedded Young Stellar Objects (YSOs) and optical dropouts. In JS-04, Pub/Sub `CustomEvent` linked brushing synchronizes Canvas, CMD, and Table overlays cleanly.
* **Linked Essay Pair:** `ESS-PY-03` (*Gaia* DR3 / IRSA cross-matching & YSO color cuts) & `JS-ESS-02` (Phases 3–4 grouped).
* **Mastery Questions:**
  1. Why does dust reddening shift `color_f106_minus_f213` positive (e.g., source #11 at `+1.64 mag`)?
  2. How should multi-band toggle overlays highlight sources above `+1.5 mag` in crowded fields without clutter?
* **Resources:** OpenStax *Astronomy 2e* (Ch. 17.2 & 20.3); Carroll & Ostlie (Ch. 3.4 & 12.1); `dust_extinction` docs & `pandas` boolean filtering; JavaScript.info (UI Events).

### Stage 5: Astrometric Cross-Matching, Distance Modulus & End-to-End CI (`PY-12–PY-14`, `Deploy`)
* **Core Equations:** `d [pc] = 1000 / ϖ [mas]` | `μ = m - M = 5 log₁₀(d [pc]) - 5` (`μ = 11.99 mag` for Gum 31 at `d ≈ 2.5 kpc`)
* **Theory & Pipeline Focus:** Cross-matching with *Gaia* DR3 parallaxes separates foreground stars from Gum 31 members; mid-IR excess identifies warm accretion disks (Class I/II YSOs). Reproducibility relies on deterministic offline mock FITS fixtures, `pytest` assertions, GitHub Actions CI, and static web deployment (`GitHub Pages`).
* **Linked Essay Pair:** `ESS-PY-04` (End-to-end reproducibility, `pytest` & scientific validation) & `JS-ESS-02` (cross-device deployment closure).
* **Mastery Questions:**
  1. Using `μ = 11.99 mag` for Gum 31, compute `M_F213` for `m_F213 = 24.10` (`M_F213 = 12.11 mag`) and explain why Class I YSOs are often absent from *Gaia* DR3.
  2. How do offline mock FITS fixtures and GitHub Actions CI keep both Python and JS pipelines verifiable?
* **Resources:** OpenStax *Astronomy 2e* (Ch. 18.4, 19.2 & 21.1–21.2); Carroll & Ostlie (Ch. 3.1, 8.2 & 12.2–12.3); `astroquery` (Gaia/IRSA), `pytest` & GitHub Actions docs; MDN `fetch()` & CSP handbook.
