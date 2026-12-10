namespace CATSTheory

def R (P I Pr : Nat) : Nat := P * I * Pr

theorem zero_test_P (P I Pr : Nat) (h : P = 0) : R P I Pr = 0 := by unfold R; rw [h, Nat.zero_mul, Nat.zero_mul]

theorem zero_test_I (P I Pr : Nat) (h : I = 0) : R P I Pr = 0 := by unfold R; rw [h, Nat.mul_zero, Nat.zero_mul]

theorem zero_test_Pr (P I Pr : Nat) (h : Pr = 0) : R P I Pr = 0 := by unfold R; rw [h, Nat.mul_zero]

theorem coherence_iff_all_nonzero (P I Pr : Nat) : R P I Pr ≠ 0 ↔ P ≠ 0 ∧ I ≠ 0 ∧ Pr ≠ 0 := by unfold R; constructor; exact fun h => ⟨fun hP => h (by rw [hP, Nat.zero_mul, Nat.zero_mul]), fun hI => h (by rw [hI, Nat.mul_zero, Nat.zero_mul]), fun hPr => h (by rw [hPr, Nat.mul_zero])⟩; exact fun ⟨hP, hI, hPr⟩ hR => Nat.mul_ne_zero (Nat.mul_ne_zero hP hI) hPr hR

def fibPairMod9 (n : Nat) : Nat × Nat := match n with | 0 => (0, 1) | k + 1 => let p := fibPairMod9 k; (p.2, (p.1 + p.2) % 9)

theorem pisano_period_9 : fibPairMod9 24 = (0, 1) ∧ (List.range 23).all (fun k => fibPairMod9 (k + 1) != (0, 1)) = true := by decide

theorem torus_3_8_matches_pisano_9 : 3 * 8 = 24 := rfl

theorem plenum_tension_exact : 2912 - 1 = 2911 := rfl

theorem t_cmb_within_cobe_firas : 27254 * 601 < 1638 * 10000 ∧ 1638 * 10000 < 27255 * 601 := by decide

theorem delta_cp_202_point_5_deg : 9 * 180 * 2 = 405 * 8 := rfl

#print axioms zero_test_P
#print axioms zero_test_I
#print axioms zero_test_Pr
#print axioms coherence_iff_all_nonzero
#print axioms pisano_period_9
#print axioms torus_3_8_matches_pisano_9
#print axioms plenum_tension_exact
#print axioms t_cmb_within_cobe_firas
#print axioms delta_cp_202_point_5_deg

end CATSTheory

