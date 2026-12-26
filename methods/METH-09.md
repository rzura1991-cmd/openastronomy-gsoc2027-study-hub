# METH-09: SkyCoord k-d tree Gaia DR3 cross-match
**Stage:** Stage 2 | **Track:** Python  
**Minimal Alternative Compared:** O(N²) nested brute-force loop  
**Quantitative Pass Gate:** `Sub-second match runtime`

## 3-Bullet Trade-Off Log
* **Why Chosen Over Alternative:** Uses spherical k-d tree spatial indexing in astropy.coordinates to match sources in O(N log N) time.
* **Risk / Error Prevented:** Scales cleanly to dense Roman/Gaia catalogs where brute-force O(N²) angular-separation loops become a bottleneck.
* **Empirical Proof / Verification Gate:** Verified by timing SkyCoord.match_to_catalog_sky and asserting exact angular-separation match tolerances.

---
**Embedded Gate Status Checklist**
- [ ] Empirical Lab Proof (`pytest` / Console) passing `Sub-second match runtime`
- [ ] Part A Written Exam (Sections 3 & 4) reviewed
- [ ] 20-min On-the-Fly Coding Probe completed from memory
- [ ] Part B.2 / B.3 Live 2-sentence trade-off justification cleared
