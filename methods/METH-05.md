# METH-05: Inverse-variance (1/σ²) F184+F213 stack
**Stage:** Stage 2 | **Track:** Python  
**Minimal Alternative Compared:** 50/50 unweighted mean stack  
**Quantitative Pass Gate:** `Higher point-source SNR`

## 3-Bullet Trade-Off Log
* **Why Chosen Over Alternative:** Weights each frame by 1/σ² so lower-noise pixels dominate the combined detection image mathematically maximizing SNR.
* **Risk / Error Prevented:** Outperforms a naive 50/50 average whenever F184 and F213 have unequal sky backgrounds or read-noise floors.
* **Empirical Proof / Verification Gate:** Verified by comparing measured point-source SNR on the weighted stack versus the unweighted mean.

---
**Embedded Gate Status Checklist**
- [ ] Empirical Lab Proof (`pytest` / Console) passing `Higher point-source SNR`
- [ ] Part A Written Exam (Sections 3 & 4) reviewed
- [ ] 20-min On-the-Fly Coding Probe completed from memory
- [ ] Part B.2 / B.3 Live 2-sentence trade-off justification cleared
