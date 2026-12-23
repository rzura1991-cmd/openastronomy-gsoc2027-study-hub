# METH-12: Layered Canvas + inverse affine + CustomEvent
**Stage:** Stage 3–4 | **Track:** JavaScript  
**Minimal Alternative Compared:** Direct DOM coupling / SVG reload  
**Quantitative Pass Gate:** `< 0.5 px cursor-to-WCS parity`

## 3-Bullet Trade-Off Log
* **Why Chosen Over Alternative:** Maintains sub-pixel cursor-to-WCS mapping under pan/zoom and decouples Canvas, CMD, and Table views via Pub/Sub CustomEvent.
* **Risk / Error Prevented:** Eliminates circular UI dependencies and heavy DOM redraws while achieving interactive linked brushing.
* **Empirical Proof / Verification Gate:** Verified by clicking known catalog centroids and asserting < 0.5 px offset against pixel_586797_source_catalog.csv.

---
**Embedded Gate Status Checklist**
- [ ] Empirical Lab Proof (`pytest` / Console) passing `< 0.5 px cursor-to-WCS parity`
- [ ] Part A Written Exam (Sections 3 & 4) reviewed
- [ ] 20-min On-the-Fly Coding Probe completed from memory
- [ ] Part B.2 / B.3 Live 2-sentence trade-off justification cleared
