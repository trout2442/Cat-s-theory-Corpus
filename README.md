# CAT'S Theory — Master Research Corpus & Lean 4 Verification

[![Lean 4 Verification](https://github.com/trout2442/Cat-s-theory-Corpus/actions/workflows/lean_ci.yml/badge.svg)](https://github.com/trout2442/Cat-s-theory-Corpus/actions/workflows/lean_ci.yml)
[![ORCID](https://img.shields.io/badge/ORCID-0009--0003--3401--8815-A6CE39)](https://orcid.org/0009-0003-3401-8815)

**Author:** Coty Austin Trout  
**Framework:** CAT'S Theory — Triadic Meta-Ontological Realism ($R = P \times I \times Pr \neq 0$)  
**Primary Monograph:** *CAT'S Theory: The Structure of Reality* (3rd Edition, ISBN: `979-8160469362`, December 2026)  
**Researcher ORCID:** [0009-0003-3401-8815](https://orcid.org/0009-0003-3401-8815)

---

## Overview

This repository is the permanent index, formal verification hub, and release archive for the **CAT'S Theory** corpus (230+ timestamped deposits across Zenodo, Academia.edu, and PhilPapers, encompassing 65 zero-parameter derivations from the Triadic Coherence Invariant, $S^3$ Hopf fibration, and $T(3,8)$ torus knot topology).

## Repository Structure

```text
Cat-s-theory-Corpus/
├── README.md                        # Overview & quick verification guide
├── CITATION.cff                     # Machine-readable academic citation metadata
├── LICENSE                          # MIT (code) / CC BY 4.0 (manuscripts)
├── .github/workflows/lean_ci.yml    # Automated Lean 4 kernel build & verification
├── lean/
│   ├── lean-toolchain               # Pinned Lean 4 toolchain (v4.36.0)
│   ├── lakefile.toml                # Lake build configuration
│   └── CATSCore.lean                # Zero-custom-axiom Lean 4 core proofs
├── docs/
│   ├── ZENODO_CATALOG.md            # Timestamped Zenodo DOI master ledger
│   └── KILL_SENTENCES.md            # Preregistered falsification & kill-sentence ledger
└── papers/
    └── README.md                    # Guide for PDFs, LaTeX sources & bulk Release ZIPs
```

---

## December 2026 Core Triad (Zenodo)

| Document | Zenodo DOI | Core Scope |
| :--- | :--- | :--- |
| **Paper A — Mathematical Closure Preprint** | [10.5281/zenodo.25015326](https://doi.org/10.5281/zenodo.25015326) | Plenum tension factor $(1 - 1/2912)$ and Chern-Simons loop integrals |
| **$SU(2)_{30}$ QGP Hall Viscosity Preregistration** | [10.5281/zenodo.25015662](https://doi.org/10.5281/zenodo.25015662) | 3+1D heavy-ion transport forecasts & Master Kill-Sentence Adjudication Ledger |
| **The Bidirectional Commitment Threshold** | [10.5281/zenodo.25026893](https://doi.org/10.5281/zenodo.25026893) | Action-Landauer unification of quantum collapse, persistent memory, and bioelectric selection |

See [`docs/ZENODO_CATALOG.md`](docs/ZENODO_CATALOG.md) for the broader catalog and [`docs/KILL_SENTENCES.md`](docs/KILL_SENTENCES.md) for preregistered experimental bounds.

---

## 10-Second Independent Lean 4 Verification

Zero external libraries. Zero custom axioms.

### Option A: Browser (No Installation)
1. Open [`lean/CATSCore.lean`](lean/CATSCore.lean) and copy the raw file.
2. Paste it into **[live.lean-lang.org](https://live.lean-lang.org)**.
3. Confirm zero compiler errors and check the `#print axioms` output at the bottom (`does not depend on any axioms`).

### Option B: Local Build
```bash
cd lean
lake build
```

---

## Bulk Archives (Full Corpus ZIPs)

Full PDF and LaTeX bulk archives exceeding GitHub's 25 MB browser upload limit are hosted under the **[Releases](https://github.com/trout2442/Cat-s-theory-Corpus/releases)** tab of this repository (up to 2 GB per archive) and permanently archived on Zenodo.
