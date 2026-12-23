# METH-01: ASDF schema traversal + non-linear gwcs
**Stage:** Stage 1 | **Track:** Python  
**Minimal Alternative Compared:** Classical linear FITS RA---TAN CD matrix  
**Quantitative Pass Gate:** `< 0.01 px WCS accuracy`

## 3-Bullet Trade-Off Log
* **Why Chosen Over Alternative:** Preserves Roman Level 3 optical distortions encoded in the ASDF gwcs object rather than approximating the mosaic with uniform square pixels.
* **Risk / Error Prevented:** Prevents spatial drift across the 200×200 cutout beyond the < 0.01 px verification gate when overlaying F106, F184, and F213 bands.
* **Empirical Proof / Verification Gate:** Verified via unit check comparing gwcs.pixel_to_world() corners against linear CD-matrix residuals.

---
**Embedded Gate Status Checklist**
- [ ] Empirical Lab Proof (`pytest` / Console) passing `< 0.01 px WCS accuracy`
- [ ] Part A Written Exam (Sections 3 & 4) reviewed
- [ ] 20-min On-the-Fly Coding Probe completed from memory
- [ ] Part B.2 / B.3 Live 2-sentence trade-off justification cleared
