# METH-08: Asinh Lupton RGB + multi-ext FITS/DS9 export
**Stage:** Stage 3 | **Track:** Python  
**Minimal Alternative Compared:** Linear min-max 8-bit scaling  
**Quantitative Pass Gate:** `No core saturation / clipping`

## 3-Bullet Trade-Off Log
* **Why Chosen Over Alternative:** Compresses high-dynamic-range Roman cutouts with an arcsinh stretch so faint nebular filaments and bright cores remain visible together.
* **Risk / Error Prevented:** Preserves true color ratios and scientific FITS/DS9 interoperability unlike linear 8-bit scaling that clips bright stars.
* **Empirical Proof / Verification Gate:** Verified by checking RGB dynamic range without core saturation and opening exported multi-extension FITS in DS9.

---
**Embedded Gate Status Checklist**
- [ ] Empirical Lab Proof (`pytest` / Console) passing `No core saturation / clipping`
- [ ] Part A Written Exam (Sections 3 & 4) reviewed
- [ ] 20-min On-the-Fly Coding Probe completed from memory
- [ ] Part B.2 / B.3 Live 2-sentence trade-off justification cleared
