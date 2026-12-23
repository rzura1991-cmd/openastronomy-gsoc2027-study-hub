# METH-13: Gaia DR3 parallax distance modulus (μ = 11.99 mag, d ≈ 2.5 kpc)
**Stage:** Stage 5 | **Track:** Python  
**Minimal Alternative Compared:** Ignoring distance / foreground stars  
**Quantitative Pass Gate:** `M_F213 = 12.11 for m_F213 = 24.10`

## 3-Bullet Trade-Off Log
* **Why Chosen Over Alternative:** Separates foreground contaminants from true Gum 31 cluster members using d [pc] = 1000 / ϖ [mas] and μ = m - M = 5 log₁₀(d) - 5.
* **Risk / Error Prevented:** Prevents misclassifying nearby red dwarfs as embedded cluster YSOs and anchors absolute magnitude calculations.
* **Empirical Proof / Verification Gate:** Verified via pytest.approx asserting M_F213 = 12.11 mag for m_F213 = 24.10 mag at μ = 11.99 mag.

---
**Embedded Gate Status Checklist**
- [ ] Empirical Lab Proof (`pytest` / Console) passing `M_F213 = 12.11 for m_F213 = 24.10`
- [ ] Part A Written Exam (Sections 3 & 4) reviewed
- [ ] 20-min On-the-Fly Coding Probe completed from memory
- [ ] Part B.2 / B.3 Live 2-sentence trade-off justification cleared
