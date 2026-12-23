# OpenAstronomy GSoC 2027 — Optional Extra Tasks & Astro-Data Science Enrichment Blueprint

> **Scope Isolation Policy:** This standalone document isolates all experimental, planetary, cloud-platform, and advanced statistical modules from the core OpenAstronomy GSoC 2027 critical path (`PY-01` through `PY-14`). Keeping these modules in a dedicated enrichment file preserves the baseline test suite and submission timeline ahead of the **February 24, 2027** Roman Cycle 2 General Investigator deadline and spring GSoC milestones.

---

## Repository Placement & Isolation Map

| Track ID | Domain & Focus | Recommended Repo Path | Target Timing |
| :--- | :--- | :--- | :--- |
| **`EXT-01`** | **Roman Training Series, Simulated Datasets, Rally Ideas & Webinars #6, #8, #13** | `docs/extras/EXT01_roman_nexus_and_rally.md` | Post-GATE 1 / Weekends |
| **`EXT-02`** | **3-Module Custom Astro-Data Science Study Plan** (Bayesian MCMC, ML Data Mining, Spatial HPC) | `syllabus/EXT02_astro_data_science_plan.md` | Self-Paced / Post-Proposal |
| **`EXT-03`** | **Synthetic Lunar Imaging Pipeline (`PY-15`–`PY-17`)** (Lucky Imaging, Deconvolution, Mosaicking) | `scripts/extras/lunar_sim/` | Weekend Sandbox |
| **`EXT-04`** | **NASA Artemis II PDS4 Science Archive Exploration** | `scripts/extras/artemis2_pds4/` | Weekend Sandbox |

---

## Track EXT-01: Roman Training Series, Simulated Datasets, Rally Ideas & Webinars #6, #8, #13

### 1. Simulated & Early Commissioning Datasets (`EXT-ROMAN-01`)
Use the pre-computed simulation suites hosted on the [Roman Research Nexus](https://roman.science.stsci.edu/) and documented in the [STScI Roman Notebooks Simulated Data Guide](https://spacetelescope.github.io/roman_notebooks/markdown/simulated-data.html) to benchmark photometry and WCS handling outside your primary Gum 31 cutout:

* **Roman I-Sim End-to-End Exposures:** Ingest simulated Wide Field Instrument (WFI) resultants, rate images, and co-added mosaics (covering High Latitude Wide Area Survey and Galactic Bulge Time Domain Survey simulations) to verify how your cutout loader handles detector-level calibration metadata and `gwcs` transformations.
* **Open Universe 2024 Preview ASDF Products:** Load single-exposure rate images and truth catalogs stored in **Advanced Scientific Data Format (ASDF)** and compare your extracted aperture fluxes directly against the injected truth-catalog magnitudes.
* **High-Latitude Spectroscopy Survey (HLWAS) Grism Simulations:** Inspect a simulated 2D slitless grism image alongside its paired direct image to map how zeroth- and first-order dispersed spectra overlap crowded star fields.
* **Early Commissioning Sky Data (`COM`):** Query public commissioning observations released in December 2026 (such as Program ID `1006`, *"WFI Photometric and Astrometric Performance"*, collected after the December 1, 2026 dryout period) using `astroquery` `MastMissions(mission='roman')` as demonstrated in [data_discovery_and_access.ipynb](https://github.com/spacetelescope/roman_notebooks/blob/main/notebooks/data_discovery_and_access/data_discovery_and_access.ipynb).

### 2. Lightweight Enhancements from Webinars #6, #8 & #13 (`EXT-ROMAN-02`)
Each task below adds a small, decoupled utility without altering your core `PY-01`–`PY-14` interfaces:

| Webinar Source | Core Training Focus | Lightweight Enhancement Task |
| :--- | :--- | :--- |
| **Webinar #6:** [*Roman Research Nexus: Data Analysis*](https://outerspace.stsci.edu/spaces/RTS/pages/370114948/Webinar+6+Roman+Research+Nexus+Data+Analysis) (Jan 13, 2026) | Cloud-native ASDF file structures (`roman_datamodels`), remote streaming without local multi-GB downloads, cutouts, photometry, and galaxy shapes | Add an optional `--stream-asdf` flag in a helper wrapper using `roman_datamodels` so your cutout extractor can read an ASDF `ImageModel` directly from MAST/S3 cloud storage into memory. |
| **Webinar #8:** [*Get Started with the Roman Research Nexus*](https://www.stsci.edu/contents/events/roman/2026/february/ready-set-roman-get-started-with-the-roman-research-nexus) (Feb 10, 2026) | Navigating the AWS-hosted [Roman Research Nexus](https://roman-docs.stsci.edu/data-handbook/roman-research-nexus/getting-started-with-the-roman-research-nexus), selecting Small Server images, and running JupyterLab tutorials | Create a standalone `notebooks/nexus_viewer_demo.ipynb` notebook that launches inside a Nexus Small Server and renders your exported `sources.json` catalog overlay inline inside JupyterLab. |
| **Webinar #13:** [*New GAS PI-Led Programs for Cycle 1*](https://www.cosmos.esa.int/web/roman/ready-set-roman-training-series) (Nov 17, 2026) | Five public, zero-proprietary-period Cycle 1 General Astrophysics Surveys (GAS): *Roman-Kepler Legacy*, *RXDF*, *GRACE*, *Globular Clusters*, and *Andromeda/Triangulum* | Add a `CYCLE1_GAS_PRESETS` coordinate lookup dictionary in a separate config module so users can test cutout generation on any of the five public Cycle 1 GAS survey regions. |

### 3. Roman Rally Research-Idea Mini-Labs (`EXT-ROMAN-03`)
Inspired by the **December 14–18, 2026 Roman Rally** multi-site hackathon organized by the [Roman Science Collaboration](https://roman-science-collaboration.github.io/roman-rally/) ahead of the **February 24, 2027** Cycle 2 proposal deadline:

1. **Crowded-Field Globular Cluster Stress Test:** Run your source detector on a simulated or commissioning dense stellar field (inspired by the Cycle 1 *Complete Census of Stars in Key Globular Clusters* GAS program) and log detection completeness and `web_viewer` rendering latency when source counts exceed `500` objects per cutout.
2. **Resolved Stellar Streams & Galaxy Outskirts Archaeology:** Using Roman's December 7, 2026 first-look release of **Fornax A and NGC 1317** (or Andromeda/Triangulum GAS fields), test multi-band color-magnitude cuts to separate resolved red giant branch stars from background galaxies.
3. **Strong Gravitational Lens Cutout Gallery:** Using realistic simulated lens images from the [Roman Strong Lens Data Challenge](https://github.com/ahuang314/Roman_Data_Challenge), adapt your finder-chart generator to produce `64 x 64` pixel stamp grids of candidate galaxy-galaxy lens arcs.

---

## Track EXT-02: Custom 3-Module Astro-Data Science Study Plan

### Module 1: Bayesian Statistics & MCMC Inference (Core Astronomical Statistics)
* **Core Curriculum Topics:**
  * Bayes' theorem, conjugate vs. weakly informative priors, and Poisson photon-counting likelihoods in low-SNR regimes.
  * Affine-invariant ensemble Markov Chain Monte Carlo (MCMC) sampling using [emcee](https://emcee.readthedocs.io/), walker initialization, burn-in pruning, autocorrelation time diagnostics, and posterior visualization with `corner`.
  * Combining `astropy.modeling` profiles with `emcee` log-probability functions as outlined in the [Astropy MCMC Model Ideas Tutorial](https://github.com/astropy/astropy-model-ideas/blob/master/MCMCWithAstropyModels.ipynb).
* **Hands-On Capstone Task (`ADS-CAP-01`):**
  * Build a standalone script `bayesian_aperture_flux.py` that takes faint Gum 31 candidate detections (`SNR < 3.5`) and samples the joint posterior distribution of source flux `F` and local sky background `B` via `emcee.EnsembleSampler`, outputting `68%` and `95%` credible intervals instead of symmetric Gaussian error bars.

### Module 2: Astronomical Data Mining & Machine Learning
* **Core Curriculum Topics:**
  * Feature standardization (`StandardScaler`) and non-linear manifold dimensionality reduction with [UMAP](https://umap-learn.readthedocs.io/en/latest/clustering.html) (`n_neighbors=30`, `min_dist=0.0` for density preservation).
  * Density-based hierarchical clustering across varying stellar densities using [Scikit-learn HDBSCAN](https://scikit-learn.org/stable/auto_examples/cluster/plot_hdbscan.html) (`min_cluster_size`, `min_samples`, and `-1` noise outlier filtering).
  * Supervised ensemble classification (Random Forests / Gradient Boosted Trees) with cross-validated precision-recall curves on imbalanced multi-band color spaces.
* **Hands-On Capstone Task (`ADS-CAP-02`):**
  * Construct a multi-band color-color and color-magnitude feature table joining Roman near-IR filters (`F106`, `F184`, `F213`) with *Gaia* DR3 / IRSA cross-matches, then run a **UMAP + HDBSCAN** pipeline to separate dust-reddened Young Stellar Objects (YSOs), main-sequence foreground stars, and background galaxies.

### Module 3: High-Performance & Spatial Scientific Computing
* **Core Curriculum Topics:**
  * Spherical spatial indexing using [SciPy cKDTree / KDTree](https://docs.scipy.org/doc/scipy/reference/generated/scipy.spatial.cKDTree.html) on 3D unit vectors `(x, y, z)` and equal-area sky partitioning with [Astropy HEALPix](https://astropy-healpix.readthedocs.io/).
  * Epoch propagation (`SkyCoord.apply_space_motion()`) and catalog matching workflows from the [Astropy Coordinates Cross-Matching Tutorial](https://learn.astropy.org/tutorials/4_Coordinates-Crossmatch.html).
  * Lazy, out-of-core Parquet/HATS tile execution with `Dask` and `LSDB` for laptop-scale cross-matching of multi-terabyte survey catalogs.
* **Hands-On Capstone Task (`ADS-CAP-03`):**
  * Benchmark a 3D unit-sphere `scipy.spatial.KDTree` cross-matcher against a naive nested-loop angular separation search on a synthetic `100,000`-source catalog, recording wall-clock speedup and peak RAM usage.

| Module | Primary Libraries | Target Deliverable | Estimated Effort |
| :--- | :--- | :--- | :--- |
| **Module 1: Bayesian & MCMC** | `emcee`, `corner`, `astropy.modeling` | `bayesian_aperture_flux.py` + corner posterior plots | 6–8 hours |
| **Module 2: Data Mining & ML** | `umap-learn`, `scikit-learn` (`HDBSCAN`) | `yso_umap_hdbscan.ipynb` + cluster membership table | 6–8 hours |
| **Module 3: Spatial & HPC** | `scipy.spatial.KDTree`, `astropy-healpix`, `dask` | `spatial_crossmatch_benchmark.py` + timing report | 5–7 hours |

---

## Track EXT-03: Synthetic Lunar Imaging Pipeline (`PY-15` to `PY-17`)

These three modules (`PY-15`–`PY-17`) remain isolated in `scripts/extras/lunar_sim/` so their planetary image-processing dependencies (`scikit-image`) stay decoupled from your core Roman WFI environment.

| Module ID | Task Title & Algorithm | Technical Specification & Acceptance Metric | Estimated Effort |
| :--- | :--- | :--- | :--- |
| **`PY-15`** | **Synthetic Atmospheric Turbulence & Lucky-Imaging Alignment** | Generate a `100`-frame synthetic lunar crater cube with known sub-pixel `(dx, dy)` jitter and seeing blur. Rank frame sharpness via Laplacian variance, select the top `20%` sharpest frames, and recover shifts via [skimage.registration.phase_cross_correlation](https://scikit-image.org/docs/0.25.x/auto_examples/registration/plot_register_translation.html) (`upsample_factor=100`) to within `< 0.1 px` RMS error. | 2.5 hours |
| **`PY-16`** | **PSF Estimation & Richardson-Lucy Deconvolution** | Convolve a synthetic lunar crater relief map with a known Moffat or Gaussian Point Spread Function (PSF) plus Poisson read noise. Run [skimage.restoration.richardson_lucy](https://www.tutorialspoint.com/scikit-image/scikit-image-richardson-lucy-deconvolution.htm) across `5`, `10`, and `20` iterations, logging Contrast-to-Noise Ratio (CNR) gains versus crater-rim Gibbs ringing artifacts. | 2.0 hours |
| **`PY-17`** | **Synthetic Multi-Tile Lunar Mosaic Stitching** | Partition a synthetic lunar map into `4` overlapping sub-tiles with small rotations (`+/- 1.5 deg`) and linear illumination gradients. Recover rotation and translation via [log-polar phase correlation](https://scikit-image.org/docs/0.25.x/auto_examples/registration/plot_register_rotation.html) (`warp_polar` + `phase_cross_correlation`) and blend overlapping seams smoothly. | 2.0 hours |

---

## Track EXT-04: NASA Artemis II PDS4 Science Archive Exploration

NASA's **Artemis II** crewed lunar flyby mission (April 1–11, 2026; closest approach `6,545 km` above the lunar farside on April 6, 2026) released its public Planetary Data System (**PDS4**) science archive on October 7, 2026, curated by the [PDS Geosciences Node at Washington University in St. Louis](https://pds-geosciences.wustl.edu/missions/artemis2/index.htm).

### Available PDS4 Archive Bundles
* **Mission Bundle (`urn:nasa:pds:artemis2_mission`):** Hosted at the [PDS Geosciences Node Mission Bundle Page](https://pds-geosciences.wustl.edu/missions/artemis2/mission.htm); contains the *Artemis II Lunar Science Data User Guide*, Lunar Targeting Package (LTP), Outgoing Target Request (OTR) logs, and Orion storage-locker temperature/humidity data (`data_orion_environment`).
* **Crew Camera Bundle (`urn:nasa:pds:artemis2_crew_camera`):** Hosted via the [PDS Cartography and Imaging Sciences Node](https://pds-imaging.jpl.nasa.gov/volumes/artemisII.html); contains handheld Nikon D5/Z9 lunar farside, Earth, and terminator imagery.
* **Orion Vehicle Camera Bundle (`urn:nasa:pds:artemis2_orion_camera`):** Engineering and science imagery from Orion external/internal cameras (Solar Array Wing `SAW 2-3-4`, `CAB 2`, `OpNav`, and `DCAM`).
* **Mission Audio Bundle (`urn:nasa:pds:artemis2_mission_audio`):** Crew geological observations, voice-loop recordings, and time-aligned transcripts.

### Hands-On Artemis II Tasks (`EXT-ARTEMIS2`)
1. **`EXT-ARTEMIS2-01` — PDS4 XML Label Parsing & Terminator Lunar Photometry:**
   * **Action:** Download sample lunar farside frames from the [Artemis II Online Data Bundles](https://pds-imaging.jpl.nasa.gov/volumes/artemisII.html), ingest the detached `.xml` PDS4 labels and image arrays using the Python [pds4-tools](https://pypi.org/project/pds4-tools/) (`pds4_tools.read()`) or [Planetary Data Reader (`pdr`)](https://pdr.readthedocs.io/), and plot radial brightness/albedo profiles across craters near the lunar day-night terminator.
2. **`EXT-ARTEMIS2-02` — Orion Cabin Environment & Flight-Phase Correlation:**
   * **Action:** Download the CSV/ASCII environmental logs from the [PDS Geosciences `urn-nasa-pds-artemis2_mission` directory](https://pds-geosciences.wustl.edu/artemis2/urn-nasa-pds-artemis2_mission/) (`data_orion_environment`), parse the PDS4 table structure with `pds4_tools`, and generate a multi-panel time-series visualization comparing Orion locker temperature and relative humidity cycles across translunar injection, the April 6 lunar farside flyby, and splashdown.
