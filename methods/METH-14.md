# METH-14: Deterministic offline mock FITS fixtures + pytest + GitHub Actions CI
**Stage:** Stage 5 | **Track:** Joint/CI  
**Minimal Alternative Compared:** Live MAST/IRSA network calls in CI  
**Quantitative Pass Gate:** `100% green offline CI & Pages`

## 3-Bullet Trade-Off Log
* **Why Chosen Over Alternative:** Replaces flaky live archive network calls in CI with deterministic synthetic FITS/ASDF mock fixtures and automated pytest assertions.
* **Risk / Error Prevented:** Guarantees reproducible verification of both Python backend and static GitHub Pages JavaScript viewer on every push.
* **Empirical Proof / Verification Gate:** Verified by a green GitHub Actions CI run and offline execution of pytest with zero external network requests.

---
**Embedded Gate Status Checklist**
- [ ] Empirical Lab Proof (`pytest` / Console) passing `100% green offline CI & Pages`
- [ ] Part A Written Exam (Sections 3 & 4) reviewed
- [ ] 20-min On-the-Fly Coding Probe completed from memory
- [ ] Part B.2 / B.3 Live 2-sentence trade-off justification cleared
