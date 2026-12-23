# METH-06: Multi-threshold deblending + Kron aperture
**Stage:** Stage 2 | **Track:** Python  
**Minimal Alternative Compared:** Fixed circular aperture  
**Quantitative Pass Gate:** `Clean separation in Gum 31`

## 3-Bullet Trade-Off Log
* **Why Chosen Over Alternative:** Separates overlapping stars in crowded nebula fields and adapts aperture radius to each source's light profile.
* **Risk / Error Prevented:** Reduces neighbor contamination and aperture-loss bias relative to a single fixed-radius circular aperture.
* **Empirical Proof / Verification Gate:** Verified by inspecting deblended segmentation maps and Kron flux parity on blended source pairs.

---
**Embedded Gate Status Checklist**
- [ ] Empirical Lab Proof (`pytest` / Console) passing `Clean separation in Gum 31`
- [ ] Part A Written Exam (Sections 3 & 4) reviewed
- [ ] 20-min On-the-Fly Coding Probe completed from memory
- [ ] Part B.2 / B.3 Live 2-sentence trade-off justification cleared
