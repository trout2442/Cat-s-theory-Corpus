namespace CATSTheory.FermionMasses

def d : Nat := 3
def D : Nat := 4
def dPsi : Nat := 7
def dP : Nat := 8
def dI : Nat := 9
def sigma : Nat := 26
def kCS : Nat := 30

def resEigen (p q : Nat) : Nat := (if p ≤ q then q - p else p - q) * (p + q)

inductive Regime | Reference | Perturbative | Saturated deriving DecidableEq, Repr

def classifyRegime (R : Nat) : Regime := if R = 5 then .Reference else if R = 45 then .Saturated else .Perturbative

theorem lepton_resonance_spectrum : resEigen 2 3 = 5 ∧ resEigen 2 5 = 21 ∧ resEigen 2 7 = 45 := by decide

theorem quark_resonance_spectrum : resEigen 3 2 = 5 ∧ resEigen 3 5 = 16 ∧ resEigen 3 7 = 40 := by decide

theorem lepton_quark_saturation_gap : resEigen 2 7 = 45 ∧ resEigen 3 7 < 45 ∧ resEigen 2 7 - resEigen 3 7 = 5 := by decide

theorem unified_dressing_classification : classifyRegime (resEigen 2 3) = .Reference ∧ classifyRegime (resEigen 2 5) = .Perturbative ∧ classifyRegime (resEigen 2 7) = .Saturated ∧ classifyRegime (resEigen 3 2) = .Reference ∧ classifyRegime (resEigen 3 5) = .Perturbative ∧ classifyRegime (resEigen 3 7) = .Perturbative := by decide

theorem conformal_weight_bases : (3 * 3 - 4) / 5 = 1 ∧ 5 * 5 - 4 = 21 ∧ (7 * 7 - 4) / 5 = 9 := by decide

theorem bare_muon_mass_ratio_bounds : 206 ^ 7 * 5 ^ 26 < 21 ^ 26 ∧ 21 ^ 26 < 207 ^ 7 * 5 ^ 26 := by decide

theorem bare_tau_mass_ratio_bounds : 3502 ^ 7 < 9 ^ 26 ∧ 9 ^ 26 < 3503 ^ 7 := by decide

theorem drag_self_interaction_exact : 45 * 45 * D = 8100 := rfl

theorem light_quark_ratio_bounds : 2 * 3 = 6 ∧ 461 * 13 < 6 * 1000 ∧ 6 * 1000 < 462 * 13 := by decide

theorem proton_electron_mass_ratio : (sigma - dI) = 17 ∧ 17 * 18 / 2 = 153 ∧ 12 * 153 = 1836 ∧ (1836153 - 1836000) * 10000 < 1836153 := by decide

theorem pion_mass_ratios_exact : d * dPsi * 13 = 273 ∧ dP * (d * (d + dP)) = 264 := by decide

theorem hopf_vs_casimir_cp_discriminant : (1 * 2 + 5 * 6) = kCS + 2 ∧ (1 * 5 + 5 * 9) * 16 = 25 * (kCS + 2) ∧ 25 - 16 = 9 := by decide

theorem ckm_cp_phase_budget_exhausted : 1 + 3 + 4 = 8 := rfl

#print axioms lepton_resonance_spectrum
#print axioms quark_resonance_spectrum
#print axioms lepton_quark_saturation_gap
#print axioms unified_dressing_classification
#print axioms conformal_weight_bases
#print axioms bare_muon_mass_ratio_bounds
#print axioms bare_tau_mass_ratio_bounds
#print axioms drag_self_interaction_exact
#print axioms light_quark_ratio_bounds
#print axioms proton_electron_mass_ratio
#print axioms pion_mass_ratios_exact
#print axioms hopf_vs_casimir_cp_discriminant
#print axioms ckm_cp_phase_budget_exhausted

end CATSTheory.FermionMasses
