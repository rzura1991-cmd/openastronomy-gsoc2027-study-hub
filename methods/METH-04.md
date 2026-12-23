# METH-04: Background2D (24×24 SigmaClip median)
**Stage:** Stage 2 | **Track:** Python  
**Minimal Alternative Compared:** Global scalar median subtraction  
**Quantitative Pass Gate:** `Flat residual sky background`

## 3-Bullet Trade-Off Log
* **Why Chosen Over Alternative:** Models spatially varying nebulosity across Gum 31's bright H II region using a localized 24×24 px sigma-clipped mesh.
* **Risk / Error Prevented:** Avoids over- or under-subtracting faint point sources embedded in bright filaments compared to a single global median.
* **Empirical Proof / Verification Gate:** Verified by checking residual background mean and RMS stability across star-free cutout regions.

---
**Embedded Gate Status Checklist**
- [ ] Empirical Lab Proof (`pytest` / Console) passing `Flat residual sky background`
- [ ] Part A Written Exam (Sections 3 & 4) reviewed
- [ ] 20-min On-the-Fly Coding Probe completed from memory
- [ ] Part B.2 / B.3 Live 2-sentence trade-off justification cleared
