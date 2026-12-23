# METH-07: MJy/sr → Jy → AB mag & σ_m propagation
**Stage:** Stage 3 | **Track:** Python  
**Minimal Alternative Compared:** Unscaled DN counts  
**Quantitative Pass Gate:** `Exact unit cancellation`

## 3-Bullet Trade-Off Log
* **Why Chosen Over Alternative:** Converts surface brightness to physical flux using Ω_px ≈ 2.844×10⁻¹³ sr and 10⁶ Jy/MJy before applying Pogson's AB scale.
* **Risk / Error Prevented:** Guarantees physically calibrated, instrument-independent magnitudes and properly propagated uncertainties (σ_m = (2.5/ln 10)(σ_F/F_ν)).
* **Empirical Proof / Verification Gate:** Verified via dimensional-analysis pytest and hand-checked unit cancellation from MJy/sr to m_AB.

---
**Embedded Gate Status Checklist**
- [ ] Empirical Lab Proof (`pytest` / Console) passing `Exact unit cancellation`
- [ ] Part A Written Exam (Sections 3 & 4) reviewed
- [ ] 20-min On-the-Fly Coding Probe completed from memory
- [ ] Part B.2 / B.3 Live 2-sentence trade-off justification cleared
