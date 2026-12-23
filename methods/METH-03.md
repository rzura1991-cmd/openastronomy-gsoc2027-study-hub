# METH-03: reproject_adaptive(conserve_flux=True)
**Stage:** Stage 2 | **Track:** Python  
**Minimal Alternative Compared:** Bilinear reproject_interp  
**Quantitative Pass Gate:** `< 1% integrated flux error`

## 3-Bullet Trade-Off Log
* **Why Chosen Over Alternative:** Scales pixel surface brightness (MJy/sr) by the pixel sky-area ratio during resampling so total stellar energy is conserved.
* **Risk / Error Prevented:** Prevents systematic photometric bias that occurs when bilinear interpolation averages surface brightness without area weighting.
* **Empirical Proof / Verification Gate:** Verified via pytest asserting < 1% integrated flux difference before and after reproject_adaptive.

---
**Embedded Gate Status Checklist**
- [ ] Empirical Lab Proof (`pytest` / Console) passing `< 1% integrated flux error`
- [ ] Part A Written Exam (Sections 3 & 4) reviewed
- [ ] 20-min On-the-Fly Coding Probe completed from memory
- [ ] Part B.2 / B.3 Live 2-sentence trade-off justification cleared
