# How Are Methodologies Evaluated?
**OpenAstronomy GSoC 2027 Preparation — Roman Space Telescope Pipeline (`roman_pixel_pipeline2.py` & `web_viewer/`)**

> **Core Answer:** No—there are **no separate standalone essays** for the Methodology Tracker (`METH-01` through `METH-14`). Instead, every methodology is evaluated across **four embedded verification gates** inside your existing Python and JavaScript stage evaluations.

---

## 1. The Four-Gate Embedded Evaluation Model

### Gate 1: Empirical Mastery Gate (Hands-On Lab + Automated Proof)
Every row in the `Methodology_Tracker` pairs a **Primary Pipeline Method** against a **Minimal Alternative Method** (e.g., `reproject_adaptive(conserve_flux=True)` vs. bilinear `reproject_interp`, or `CustomEvent` Pub/Sub vs. direct DOM coupling).
* **Requirement:** Quantitative pass/fail proof via `pytest` (Python) or browser console/unit tests (JavaScript).
* **Typical Thresholds:** `< 1%` integrated flux error, `< 0.5 px` overlay centroid offset, `< 16 ms` browser render latency, `< 0.01 px` WCS accuracy.
* **Lightweight Artifact:** A concise 3-bullet trade-off log saved at `docs/methods/METH-XX.md` (no full AASTeX report or extra essay required).

### Gate 2: Part A Written Exam (45 Minutes Timed)
Methodologies are tested directly inside the standardized end-of-stage written exam:
* **Section 3 (Constructed-Response Theory — 10 min):** Justify *why* a specific algorithm, coordinate transform, or data contract is required over simpler alternatives.
* **Section 4 (150-Word Technical Critique — 10 min):** Audit a buggy code snippet that uses the wrong methodology (e.g., `conserve_flux=False` on `MJy/sr` surface-brightness data, or live `MAST`/`IRSA` network calls inside CI).

### Gate 3: On-the-Fly Coding Probe (20 Minutes)
Before running a full lab, you implement the core method from memory in **10–20 lines** of code:
* Verifying `pixelarea_steradians` from `0.11'' × 0.11''`
* Rendering an `asinh` stretch into a `Uint8ClampedArray`
* Writing a deterministic `pytest.approx` offline mock fixture

### Gate 4: Part B.2 / B.3 Live Defense (6 Classmates + JT Mentor Scorecard)
* **Part B.2 (Teach-the-Class Q&A):** **Carlos** (Python Debugger) and **Valeria** (JavaScript Peer) challenge your method choices during live Q&A.
* **Part B.3 (JT 3-Iteration Mentor Loop):** Iteration 2 (*Contender → Finalist*) specifically checks that you can deliver a **2-sentence trade-off justification** for any method (`METH-01`–`METH-14`) without notes.

---

## 2. Full Stage-by-Stage Methodology Mapping (`METH-01` – `METH-14`)

| Stage | Module Codes | Methodology IDs | Core Track Comparison | Primary Verification Gate |
| :--- | :--- | :--- | :--- | :--- |
| **Stage 1** | `PY-01–PY-05`, `JS-01` | `METH-01`, `METH-02`, `JS-METH-01`, `JS-METH-02` | ASDF `gwcs` + `Cutout2D` vs. linear FITS CD matrix; binary `ArrayBuffer` vs. ASCII CSV | `< 0.01 px` WCS drift; zero-shift `<canvas>` cutout |
| **Stage 2** | `PY-06–PY-09`, `JS-02` | `METH-03`–`METH-06`, `JS-METH-03`–`JS-METH-06` | `reproject_adaptive(conserve_flux=True)` + `Background2D` vs. bilinear `reproject_interp`; `Float32Array` + `asinh` LUT | Flux conservation, SNR & NaN masking |
| **Stage 3** | `PY-10`, `JS-03` | `METH-07`, `METH-08`, `JS-METH-07`, `JS-METH-08` | `MJy/sr` → `Jy` → AB magnitudes + Lupton RGB; layered Canvas + inverse affine pan/zoom | Unit cancellation & `< 0.5 px` cursor-to-WCS parity |
| **Stage 4** | `PY-11`, `JS-04` | `METH-09`, `METH-10`, `JS-METH-09`, `JS-METH-10` | `SkyCoord` k-d tree cross-match vs. O(N²) loops; `CustomEvent` Pub/Sub linked brushing | Reddening cut (`+1.5 mag`) & decoupled UI overlays |
| **Stage 5** | `PY-12–PY-14`, `Deploy` | `METH-13`, `METH-14` | *Gaia* DR3 parallax distance modulus (`μ = 11.99 mag` for Gum 31); offline mock FITS fixtures & GitHub Actions CI | Deterministic `pytest` + static GitHub Pages CI |

---

## 3. Repository Completion Checklist

- [ ] Empirical `pytest` / browser console proof logged for each `METH-XX`
- [ ] Concise 3-bullet trade-off note saved in `docs/methods/METH-XX.md`
- [ ] Part A Written Exam Sections 3 & 4 completed (timed)
- [ ] 20-minute On-the-Fly Coding Probe passed from memory
- [ ] Part B.2 (6-Classmate Q&A) & Part B.3 (JT Iteration 2 trade-off defense) cleared
