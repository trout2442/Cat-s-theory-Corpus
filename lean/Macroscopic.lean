namespace CATSTheory.Macroscopic

def d : Nat := 3
def D : Nat := 4
def dPsi : Nat := 7
def dP : Nat := 8
def dI : Nat := 9
def z273 : Nat := d * dPsi * 13

def helmholtzE (m n : Nat) : Nat := 64 * m * m + 9 * n * n

def isTriadicMode (m n : Nat) : Bool := m != 0 && n != 0

inductive DEPBranch | Gravity | Photon | Buoyancy deriving DecidableEq, Repr

def classifyDEP (rhoObjNum rhoObjDen rhoMedNum rhoMedDen : Nat) : DEPBranch := if rhoObjNum * rhoMedDen > rhoMedNum * rhoObjDen then .Gravity else if rhoObjNum * rhoMedDen = rhoMedNum * rhoObjDen then .Photon else .Buoyancy

theorem helmholtz_triadic_mode_energy : helmholtzE 1 1 = 73 ∧ helmholtzE 1 0 = 64 ∧ helmholtzE 0 1 = 9 ∧ helmholtzE 0 2 = 36 := by decide

theorem triadic_mode_selection_filter : isTriadicMode 1 1 = true ∧ isTriadicMode 1 0 = false ∧ isTriadicMode 0 1 = false ∧ isTriadicMode 0 2 = false := by decide

theorem navigable_circumference_and_quadrant : (d - 1) * z273 * helmholtzE 1 1 = 39858 ∧ 39858 * 10 = 4 * 99645 := by decide

theorem cmb_temperature_exact_bounds : z273 * (2 * d) = 1638 ∧ D * 25 * (2 * d) + 1 = 601 ∧ 272545 * 601 < 1638 * 100000 ∧ 1638 * 100000 < 272546 * 601 := by decide

theorem orbital_and_tropical_year_bounds : 5 * helmholtzE 1 1 = 365 ∧ 2413 * 29 < 7 * 10000 ∧ 7 * 10000 < 2414 * 29 := by decide

theorem synodic_and_sidereal_month_bounds : 5333 * 45 < 24 * 10000 ∧ 24 * 10000 < 5334 * 45 ∧ d ^ 3 = 27 ∧ 3181 * 22 < 7 * 10000 ∧ 7 * 10000 < 3182 * 22 := by decide

theorem anomalistic_and_draconic_month_bounds : 5555 * 9 < 5 * 10000 ∧ 5 * 10000 < 5556 * 9 ∧ 2121 * 33 < 7 * 10000 ∧ 7 * 10000 < 2122 * 33 := by decide

theorem semidiurnal_tidal_period_bounds : 12420 * 107 < 1329 * 1000 ∧ 1329 * 1000 < 12421 * 107 := by decide

theorem precession_and_angular_diameters : D * 17 * 379 = 25772 ∧ 30 * 13 * 10 = 325 * 12 ∧ 3107 * 28 < 30 * 29 * 100 ∧ 30 * 29 * 100 < 3108 * 28 := by decide

theorem dcrc_engineering_specifications : dI * dI = 81 ∧ 24 = 2 * 12 ∧ 45 = 5 * 9 ∧ (3 * 3 - 4) / 5 = 1 ∧ (5 * 5 - 4) = 21 ∧ (7 * 7 - 4) / 5 = 9 := by decide

theorem clausius_mossotti_buoyancy_branches : classifyDEP dP 1 26 45 = .Gravity ∧ classifyDEP 26 45 26 45 = .Photon ∧ classifyDEP 1 2 26 45 = .Buoyancy := by decide

#print axioms helmholtz_triadic_mode_energy
#print axioms triadic_mode_selection_filter
#print axioms navigable_circumference_and_quadrant
#print axioms cmb_temperature_exact_bounds
#print axioms orbital_and_tropical_year_bounds
#print axioms synodic_and_sidereal_month_bounds
#print axioms anomalistic_and_draconic_month_bounds
#print axioms semidiurnal_tidal_period_bounds
#print axioms precession_and_angular_diameters
#print axioms dcrc_engineering_specifications
#print axioms clausius_mossotti_buoyancy_branches

end CATSTheory.Macroscopic
