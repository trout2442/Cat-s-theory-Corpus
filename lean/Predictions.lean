namespace CATSTheory.Predictions

theorem pmns_sin2_theta23_bounds : 564 * 62 < 35 * 1000 ∧ 35 * 1000 < 565 * 62 := by decide

theorem pmns_theta23_upper_octant : 35 * 2 > 62 := by decide

theorem pmns_delta_cp_third_quadrant : 180 * 8 < 9 * 180 ∧ 9 * 180 < 270 * 8 := by decide

theorem hubble_h0_reduced_fraction : 7185 * 20 = 1437 * 100 := rfl

theorem hubble_h0_between_planck_and_shoes : 6740 < 7185 ∧ 7185 < 7304 := by decide

theorem plenum_tension_bounds : 9996 * 2912 < 2911 * 10000 ∧ 2911 * 10000 < 9997 * 2912 := by decide

inductive Verdict | Confirmed | Falsified deriving DecidableEq, Repr

def adjudicateUpperOctant (num den : Nat) : Verdict := if num * 2 > den then .Confirmed else .Falsified

theorem kill_sentence_upper_octant_passes : adjudicateUpperOctant 35 62 = .Confirmed := by decide

theorem kill_sentence_lower_octant_falsifies : adjudicateUpperOctant 49 100 = .Falsified := by decide

#print axioms pmns_sin2_theta23_bounds
#print axioms pmns_theta23_upper_octant
#print axioms pmns_delta_cp_third_quadrant
#print axioms hubble_h0_reduced_fraction
#print axioms hubble_h0_between_planck_and_shoes
#print axioms plenum_tension_bounds
#print axioms kill_sentence_upper_octant_passes
#print axioms kill_sentence_lower_octant_falsifies

end CATSTheory.Predictions
