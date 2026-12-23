# METH-10: IRSA/2MASS mid-IR excess validation
**Stage:** Stage 4 | **Track:** Python  
**Minimal Alternative Compared:** Optical-only Gaia filtering  
**Quantitative Pass Gate:** `Flags Class I/II YSOs`

## 3-Bullet Trade-Off Log
* **Why Chosen Over Alternative:** Combines near-IR color cuts (C_106-213 ≥ +1.5 mag) with mid-IR excess checks to identify warm accretion disks around young stars.
* **Risk / Error Prevented:** Recovers deeply embedded Class I YSOs that suffer extreme optical dust extinction (A_λ ∝ λ⁻¹·⁷) and drop out of Gaia DR3.
* **Empirical Proof / Verification Gate:** Verified by flagging reddened candidates such as source #11 (+1.64 mag) and checking optical-dropout rates.

---
**Embedded Gate Status Checklist**
- [ ] Empirical Lab Proof (`pytest` / Console) passing `Flags Class I/II YSOs`
- [ ] Part A Written Exam (Sections 3 & 4) reviewed
- [ ] 20-min On-the-Fly Coding Probe completed from memory
- [ ] Part B.2 / B.3 Live 2-sentence trade-off justification cleared
