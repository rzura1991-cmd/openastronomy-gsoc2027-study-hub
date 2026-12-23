# METH-11: Streaming ArrayBuffer + Float32Array LUT
**Stage:** Stage 1–2 | **Track:** JavaScript  
**Minimal Alternative Compared:** ASCII CSV text parsing  
**Quantitative Pass Gate:** `< 15 ms parse; NaN masked`

## 3-Bullet Trade-Off Log
* **Why Chosen Over Alternative:** Reads compact binary float buffers directly into immutable typed arrays and maps through an asinh Uint8ClampedArray LUT.
* **Risk / Error Prevented:** Achieves < 15 ms parse latency and prevents NaN edge pixels from corrupting 8-bit canvas rendering compared to slow ASCII CSV parsing.
* **Empirical Proof / Verification Gate:** Verified in browser DevTools confirming parse time < 15 ms, NaN masking, and exact zero-shift canvas rendering.

---
**Embedded Gate Status Checklist**
- [ ] Empirical Lab Proof (`pytest` / Console) passing `< 15 ms parse; NaN masked`
- [ ] Part A Written Exam (Sections 3 & 4) reviewed
- [ ] 20-min On-the-Fly Coding Probe completed from memory
- [ ] Part B.2 / B.3 Live 2-sentence trade-off justification cleared
