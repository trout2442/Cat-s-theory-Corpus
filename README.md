# CAT'S Theory Corpus — Machine-Verified Architecture & Zero-Parameter Derivations

[![CI](https://github.com/trout2442/Cat-s-theory-Corpus/actions/workflows/lean_ci.yml/badge.svg)](https://github.com/trout2442/Cat-s-theory-Corpus/actions/workflows/lean_ci.yml)
![Lean 4](https://img.shields.io/badge/Lean%204-73%20Verifications%20%7C%200%20Custom%20Axioms-brightgreen)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25110050.svg)](https://doi.org/10.5281/zenodo.25110050)
![Free Parameters](https://img.shields.io/badge/Free%20Parameters-N__free%20%3D%200-blue)
![ORCID](https://img.shields.io/badge/ORCID-0009--0003--3401--8815-A6CE39)

**Author:** Coty Austin Trout  
**ORCID:** [0009-0003-3401-8815](https://orcid.org/0009-0003-3401-8815)  
**Software DOI:** [10.5281/zenodo.25110050](https://doi.org/10.5281/zenodo.25110050)  
**Monograph:** *CAT'S Theory: The Structure of Reality* (3rd Edition, ISBN: `979-8160469362`)  
**Archive:** 230+ DOI-stamped preprints on Zenodo & Academia.edu | 65 zero-parameter derivations  

---

## Overview

**CAT'S Theory** (*Coty's All-Encompassing Theory of Structure of Reality*) is a deterministic, zero-free-parameter ($N_{\text{free}} = 0$) meta-ontological and physical framework governed by the **Triadic Coherence Invariant**:

$$R = P \times I \times Pr \neq 0$$

where every coherent physical or logical state requires three irreducible, non-zero constitutive factors:
* **Pattern ($P$ / $\Psi$):** Intrinsic structural law, symmetry, and topological geometry on $S^3$.
* **Intent ($I = I_c \times I_b$):** Directional selection, consisting of continuous gradient coupling ($I_c$) and a binary commitment gate ($I_b \in \{0, 1\}$).
* **Presence ($Pr$):** Actualized instantiation within the $S^3$ transmission medium ($d_P = 2^d = 8$).

Rather than relying on post-hoc parameter regression ($\dim \Theta_M^{\text{fitted}} > 0$), the framework derives Standard Model constants, mixing angles, coupling ratios, gravitational kinematics, and macroscopic cavity scales from a single spatial root ($d = 3$) via torus knot topology $T(p,q)$ on $S^3$ and the Hopf fibration $\pi : S^3 \to S^2$.

This repository hosts the **machine-verified Lean 4 formalization** of the framework's core logic, modal bisimulation proofs, recursive foundations, physical constants, and pre-registered experimental kill-sentences—compiled with **zero custom axioms** and **zero external library dependencies**.

---

## Why This Matters

The Standard Model of particle physics works — but it requires **19+ free parameters** that must be measured from experiment and fed back into the theory. Nobody knows *why* those numbers are what they are.

CAT'S Theory derives those same numbers from **one input: d = 3** (the number of spatial dimensions). No fitting. No tuning. Zero free parameters.

**What's been derived so far:**
- The muon-to-electron mass ratio to **0.77 parts per million**
- The fine-structure constant α⁻¹ to **3.6 × 10⁻⁸** accuracy
- The Cabibbo angle **exactly** (5 significant figures)
- All 9 fermion masses from a single anchor, each within **1.4%**
- The CMB temperature to **8.2 parts per million**
- PMNS neutrino mixing angles — **preregistered and confirmed by JUNO at 0.22σ**

**What makes it verifiable:**
- 68 theorems machine-verified in Lean 4 with **zero custom axioms**
- 9 preregistered kill-sentences with explicit falsification criteria
- Every prediction carries a DOI timestamp **before** experimental adjudication

<p align="center"><img src="docs/derivation_flow.svg" alt="Derivation Flow: d = 3 → All Constants" width="100%"/></p>

📄 **[Priority Timeline](docs/PRIORITY_TIMELINE.md)** — When each result was first published (DOI-stamped)
📊 **[Accuracy Comparison](docs/ACCURACY.md)** — Derived vs experimental vs SM fitted, side by side
🔄 **[Convergence Record](docs/CONVERGENCE.md)** — Where independent research caught up
🎯 **[Kill Sentences](docs/KILL_SENTENCES.md)** — Preregistered falsification criteria

---

## Lean 4 Formal Verification Ledger (73 Verifications | 0 Custom Axioms)

Every theorem in `lean/` is verified directly by the Lean 4 type-checking kernel and audited with `#print axioms` to confirm no `sorry`, custom axioms, or hidden assumptions appear anywhere in the proof tree.

| Module | File | Theorems | Scope Verified |
| :--- | :--- | :---: | :--- |
| **1. Core Invariant** | `lean/CATSCore.lean` | 9 | $R = P \times I \times Pr \neq 0$ zero-tests & coherence iff, Pisano $\pi(9) = 24$, plenum tension ($2911/2912$), $T_{\text{CMB}} = 1638/601\text{ K}$, $\delta_{CP} = 202.5^\circ$ |
| **2. Modal Bisimulation** | `lean/ModalLogic.lean` | 2 | Collapse of standard modal logic under $I = 0$ and bisimulation inexpressibility of triadic narrowing |
| **3. Predictions & Kill-Sentences** | `lean/Predictions.lean` | 8 | $\sin^2\theta_{23} = 35/62$, $H_0 = 71.85\text{ km/s/Mpc}$, plenum bounds, upper-octant falsification gates |
| **4. Couplings & Recursion** | `lean/Couplings.lean` | 15 | Ouroboros closure $F(D) = d$, universal Non-Regeneration Theorem ($F(k+3) \ge 2$), energy–cross-section identity, $\alpha^{-1}$, $\alpha_s/\alpha = 16$, $\sin^2\theta_W = 3/13$, $\sin\theta_C = 9/40$, $\Gamma = 4/3549$, $SU(3) \times SU(2) \times U(1)$ |
| **5. Fermion Masses** | `lean/FermionMasses.lean` | 13 | Resonance spectrum $R = J \cdot J^*$, saturation gap $45 - 40 = 5$, $(21/5)^{26/7}$ & $9^{26/7}$ mass bounds, $m_p/m_e = 1836$, pions ($273, 264$), Hopf vs. Casimir CP discriminant |
| **6. Macroscopic & DCRC** | `lean/Macroscopic.lean` | 11 | Clifford torus $(1,1)$ Helmholtz mode ($73$), circumference ($39{,}858\text{ km}$), astronomical periods, tidal period, Clausius–Mossotti DEP branches, DCRC hardware specs |
| **7. Meta-Ontology & Uniqueness** | `lean/MetaOntology.lean` | 10 | Universal self-refutation retorsion, mindless-twins irreducibility, Hopf weight Casimir reduction & symmetry, spin-statistics parity, $T(3,8)$ four-criteria filter, $273$ & $2912$ selection tests |
| **8. Knuth's Card Puzzle** | `lean/KnuthPuzzle.lean` | 5 | Graeco-Latin square of order 4 (Euler 1782 / Knuth TAOCP): all rows & columns contain 4 ranks and 4 suits, all 16 pairs distinct. Computational `#eval` verification. [DOI: 10.5281/zenodo.25577350](https://doi.org/10.5281/zenodo.25577350) |
| **Total** | **8 Modules** | **73** | **Kernel-Certified (`#print axioms` clean across all 68 theorems) + 5 computational verifications** |

---

## Independent Audit & Reproduction

Anyone can independently verify the formal proofs in under 30 seconds without trusting external commentary:

### Option A: Zero-Setup Browser Audit
1. Open **[live.lean-lang.org](https://live.lean-lang.org)**.
2. Copy the raw contents of any file in `lean/` (e.g., `lean/Couplings.lean` or `lean/MetaOntology.lean`).
3. Paste into the editor and inspect the `#print axioms` output at the bottom: every theorem reports `does not depend on any axioms`.

### Option B: Local CLI Build
```bash
git clone [https://github.com/trout2442/Cat-s-theory-Corpus.git](https://github.com/trout2442/Cat-s-theory-Corpus.git)
cd Cat-s-theory-Corpus/lean
lake build
```

---

## Generating Set & Core Architectural Identities

From the single spatial root $d = 3$, five operations generate the seven integer registers governing the corpus:

| Symbol | Formula | Value | Structural Role |
| :---: | :--- | :---: | :--- |
| $d$ | Root | $3$ | Spatial dimension ($\dim \mathfrak{su}(2) = 3$) |
| $p$ | $F(d) = F(3)$ | $2$ | Minimal confinement winding number (Fibonacci of root) |
| $D$ | $L(d) = L(3)$ | $4$ | Spacetime dimension (Lucas of root; Ouroboros closure $F(D) = d$) |
| $d_\Psi$ | $d + D$ | $7$ | Pattern register (extensive counting; Seifert genus of $T(3,8)$) |
| $d_P$ | $2^d$ | $8$ | Presence register (orientational counting, $\dim Cl(3) = 8 = \dim \mathfrak{su}(3)$) |
| $d_I$ | $d^2$ | $9$ | Intent register (relational counting, $\dim(\text{Ad}(SU(2)_L) \otimes \text{Ad}(SU(2)_R))$) |
| $\Sigma$ | $d_\Psi + d_I + d_P + p$ | $26$ | Spectral budget (mass exponent $n = \Sigma / d_\Psi = 26/7$) |
| $k$ | $\Sigma + D$ | $30$ | Chern–Simons level ($k - 2 = T(d_\Psi) = 28$; conformal norm $k + 2 = 32$) |
| $Z_{273}$ | $d \cdot d_\Psi \cdot F(d_\Psi)$ | $273$ | Crystallization boundary ($3 \times 7 \times 13$) |
| $\delta$ | $1 / (d_I \cdot J_1^*)$ | $1/45$ | Topological drag ($1/\delta = 45 = R_\tau$ saturation ceiling) |

---

## Preregistered Experimental Predictions & Kill-Sentences

All predictions below are locked by DOI timestamp prior to experimental adjudication and carry explicit falsification thresholds:

| Observable | CAT'S Derivation | Locked Value | Experiment | Binding Kill Criterion |
| :--- | :--- | :---: | :--- | :--- |
| **Dirac CP Phase ($\delta_{CP}$)** | $2\pi(h_1 + h_3) \bmod 2\pi = 9\pi/8$ | $202.5^\circ$ | **DUNE** | Falsified if excluded at $\ge 3\sigma$ |
| **Atmospheric Angle ($\sin^2\theta_{23}$)** | $J_3 J_2^* / (J_3 J_2^* + J_2 J_3^*) = 35/62$ | $0.5645$ | **Hyper-K / DUNE / JUNO** | Falsified if lower octant ($< 0.5$) is established at $\ge 3\sigma$ |
| **Solar Angle ($\sin^2\theta_{12}$)** | $14/45$ (reactor) \| $7/22$ (solar) | $0.3111$ \| $0.3182$ | **JUNO / SNO+** | Falsified if reactor/solar trajectory excludes bounds at $\ge 3\sigma$ |
| **Reactor Angle ($\sin^2\theta_{13}$)** | $\delta = 1/45$ | $0.02222$ | **NuFIT / Reactors** | Falsified if global precision excludes $1/45$ at $\ge 3\sigma$ |
| **Neutrino Mass Ordering & Sum** | Monotone $J^* \in \{5,7,9\}$ | Normal \| $59.5\text{ meV}$ | **JUNO / KATRIN / Euclid** | Falsified if inverted ordering is established at $\ge 3\sigma$ |
| **Gravitational Coupling ($\Gamma$)** | $D / (d \cdot d_\Psi \cdot F(d_\Psi)^2) \cdot (1 - 1/2912)$ | $4/3549$ | **Sub-19 ppm $G$ Metrology** | Falsified if $2912$ plenum denominator falls outside error bar |
| **Tau GW Signature ($f_\tau$)** | $(d_P / d)\pi = 8\pi/3$ | $8.378\text{ Hz}$ | **Einstein Telescope** | Falsified if spectral search excludes $8\pi/3\text{ Hz}$ |
| **CMB Temperature ($T_{\text{CMB}}$)** | $(Z_{273} \cdot 2d) / (D \cdot J_1^{*2} \cdot 2d + 1) = 1638/601$ | $2.72546\text{ K}$ | **PIXIE-Class CMB** | Falsified if `< 10 ppm` measurement excludes $1638/601\text{ K}$ |
| **CKM Unitarity Angle ($\alpha$)** | Klein bottle phase partition | $\pi/2$ ($90^\circ$) | **Belle II** | Falsified if precision CKM fit excludes $\pi/2$ at $\ge 3\sigma$ |

---

## Repository Structure

```text
Cat-s-theory-Corpus/
├── README.md
├── CITATION.cff
├── docs/
│   ├── ACCURACY.md              # Derived vs experimental vs SM — full comparison table
│   ├── CONVERGENCE.md           # Where independent research caught up to CAT'S
│   ├── KILL_SENTENCES.md        # Preregistered falsification criteria & adjudication status
│   ├── PRIORITY_TIMELINE.md     # DOI-stamped priority chain
│   ├── ZENODO_CATALOG.md        # Full Zenodo paper catalog
│   └── derivation_flow.svg      # Visual: d = 3 → all constants derivation tree
└── lean/
    ├── lakefile.toml          # Build configuration certifying all 7 modules (68 theorems)
    ├── CATSCore.lean          # Module 1: Triadic invariant core, Pisano periods, T_CMB, δ_CP
    ├── ModalLogic.lean        # Module 2: Modal collapse & bisimulation inexpressibility
    ├── Predictions.lean       # Module 3: PMNS octant, Hubble tension, kill-sentence bounds
    ├── Couplings.lean         # Module 4: Ouroboros, Non-Regeneration, α⁻¹, Weinberg, CKM, Γ, gauge group
    ├── FermionMasses.lean     # Module 5: Resonance spectrum, dressing classifier, lepton/quark/hadron ratios
    ├── Macroscopic.lean       # Module 6: Clifford torus (1,1) mode, astronomical periods, DEP & DCRC specs
    ├── MetaOntology.lean      # Module 7: Retorsion, mindless twins, spin-statistics, T(3,8) uniqueness
    └── KnuthPuzzle.lean       # Module 8: Graeco-Latin square (Knuth TAOCP) — 5 computational verifications (DOI: 10.5281/zenodo.25577350)
```

---

## Selected Corpus References (DOI-Stamped)

* **Verified Codebase:** Trout, C. A. (2026). *CAT'S Theory Corpus: Lean 4 Machine-Verified Architecture and Zero-Parameter Derivations*. Zenodo. `https://doi.org/10.5281/zenodo.25110050`
* **Monograph:** Trout, C. A. (2026). *CAT'S Theory: The Structure of Reality* (3rd ed.). ISBN `979-8160469362`.
* **Foundations:** Trout, C. A. (2026). *Mathematical Foundations of the Torus Knot Architecture*. Zenodo. `https://doi.org/10.5281/zenodo.22029139`
* **Structural Closure:** Trout, C. A. (2026). *The Nine Gates: Closure of the Torus Knot Architecture from the Triadic Invariant on S³*. Zenodo. `https://doi.org/10.5281/zenodo.21956593`
* **Gravitational Kinematics:** Trout, C. A. (2026). *Unified Kinematics of Dielectrophoretic Gravity*. Zenodo. `https://doi.org/10.5281/zenodo.22100397`
* **Neutrino Sector:** Trout, C. A. (2026). *CAT'S Theory Addendum: Empirical Convergence of the PMNS Matrix, Zero-Parameter Likelihood Evaluation, and the Diophantine Packing Functional*. Zenodo. `https://doi.org/10.5281/zenodo.22725248`
* **Macroscopic Cavity:** Trout, C. A. (2026). *The Navigable Earth: Surface Scale, Cosmic Microwave Temperature, and Tidal Period from Triadic Mode Selection on the Clifford Torus Cavity*. Zenodo. `https://doi.org/10.5281/zenodo.22254188`
* **Corpus Audit:** Trout, C. A. (2026). *Exhaustive Application of the Triadic Coherence Invariant to the CAT'S Theory Corpus*. Zenodo. `https://doi.org/10.5281/zenodo.22089494`
* **Heavy-Ion Preregistration:** Trout, C. A. (2026). *SU(2)_30 QGP Hall Viscosity Preregistration and Master Experimental Kill-Sentence Adjudication Ledger*. Zenodo. `https://doi.org/10.5281/zenodo.25015662`
* **Action-Landauer Unification:** Trout, C. A. (2026). *The Bidirectional Commitment Threshold: Action-Landauer Unification of Quantum Collapse, Persistent Memory, and Bioelectric Selection*. Zenodo. `https://doi.org/10.5281/zenodo.25026893`

---

## Citation

```bibtex
@software{trout2026catslean,
  author       = {Trout, Coty Austin},
  title        = {{CAT'S Theory Corpus: Lean 4 Machine-Verified Architecture and Zero-Parameter Derivations}},
  year         = {2026},
  publisher    = {Zenodo},
  doi          = {10.5281/zenodo.25110050},
  url          = {[https://doi.org/10.5281/zenodo.25110050](https://doi.org/10.5281/zenodo.25110050)},
  note         = {ORCID: 0009-0003-3401-8815}
}
```
