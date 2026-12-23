# METH-02: WCS-aware Cutout2D + gc.collect()
**Stage:** Stage 1 | **Track:** Python  
**Minimal Alternative Compared:** Naive NumPy array slicing  
**Quantitative Pass Gate:** `Exact corner RA/Dec match`

## 3-Bullet Trade-Off Log
* **Why Chosen Over Alternative:** Retains synchronized celestial coordinate metadata and frees unused Level 3 mosaic memory immediately via gc.collect().
* **Risk / Error Prevented:** Avoids silent pixel-origin shifts and out-of-memory overhead when extracting repeated cutouts from large Roman mosaics.
* **Empirical Proof / Verification Gate:** Verified by asserting exact RA/Dec corner parity between the parent mosaic WCS and the Cutout2D WCS.

---
**Embedded Gate Status Checklist**
- [ ] Empirical Lab Proof (`pytest` / Console) passing `Exact corner RA/Dec match`
- [ ] Part A Written Exam (Sections 3 & 4) reviewed
- [ ] 20-min On-the-Fly Coding Probe completed from memory
- [ ] Part B.2 / B.3 Live 2-sentence trade-off justification cleared
