namespace CATSTheory.ModalLogic

inductive TriadicVerdict | Accept | Candidate | Shell | FormalGame | Wish | Fantasy | Noise | Null deriving DecidableEq, Repr

def classify (a b c : Bool) : TriadicVerdict := match a, b, c with | true, true, true => .Accept | true, true, false => .Candidate | true, false, true => .Shell | true, false, false => .FormalGame | false, true, true => .Wish | false, true, false => .Fantasy | false, false, true => .Noise | false, false, false => .Null

def standardModalNecessary (psi _intent _presence : Bool) : Bool := psi

theorem standard_modal_collapses_top_four : standardModalNecessary true true true = true ∧ standardModalNecessary true true false = true ∧ standardModalNecessary true false true = true ∧ standardModalNecessary true false false = true ∧ classify true true true ≠ classify true false true := by decide

inductive TriadicModel : Type 1 | mk (W : Type) (R_Psi : W → W → Prop) (R_I : W → W → Prop) (Act : W → Prop) (sub_rel : ∀ w v, R_I w v → R_Psi w v) (V : Nat → W → Prop)

def TriadicModel.W : TriadicModel → Type | .mk W _ _ _ _ _ => W

def TriadicModel.R_Psi : (M : TriadicModel) → M.W → M.W → Prop | .mk _ R_Psi _ _ _ _ => R_Psi

def TriadicModel.R_I : (M : TriadicModel) → M.W → M.W → Prop | .mk _ _ R_I _ _ _ => R_I

def TriadicModel.Act : (M : TriadicModel) → M.W → Prop | .mk _ _ _ Act _ _ => Act

def TriadicModel.V : (M : TriadicModel) → Nat → M.W → Prop | .mk _ _ _ _ _ V => V

def StrictNarrowing (M : TriadicModel) (w : M.W) : Prop := ∃ v, M.R_Psi w v ∧ ¬ M.R_I w v

inductive Form | atom : Nat → Form | act : Form | bot : Form | imp : Form → Form → Form | boxPsi : Form → Form | boxI : Form → Form

def eval (M : TriadicModel) : M.W → Form → Prop | w, .atom n => M.V n w | w, .act => M.Act w | _, .bot => False | w, .imp A B => eval M w A → eval M w B | w, .boxPsi A => ∀ v, M.R_Psi w v → eval M v A | w, .boxI A => ∀ v, M.R_I w v → eval M v A

def Bisimulation (M₁ M₂ : TriadicModel) (Z : M₁.W → M₂.W → Prop) : Prop := (∀ w₁ w₂, Z w₁ w₂ → ∀ n, M₁.V n w₁ ↔ M₂.V n w₂) ∧ (∀ w₁ w₂, Z w₁ w₂ → (M₁.Act w₁ ↔ M₂.Act w₂)) ∧ (∀ w₁ w₂ v₁, Z w₁ w₂ → M₁.R_Psi w₁ v₁ → ∃ v₂, M₂.R_Psi w₂ v₂ ∧ Z v₁ v₂) ∧ (∀ w₁ w₂ v₂, Z w₁ w₂ → M₂.R_Psi w₂ v₂ → ∃ v₁, M₁.R_Psi w₁ v₁ ∧ Z v₁ v₂) ∧ (∀ w₁ w₂ v₁, Z w₁ w₂ → M₁.R_I w₁ v₁ → ∃ v₂, M₂.R_I w₂ v₂ ∧ Z v₁ v₂) ∧ (∀ w₁ w₂ v₂, Z w₁ w₂ → M₂.R_I w₂ v₂ → ∃ v₁, M₁.R_I w₁ v₁ ∧ Z v₁ v₂)

theorem bisimulation_invariance {M₁ M₂ : TriadicModel} {Z : M₁.W → M₂.W → Prop} (hZ : Bisimulation M₁ M₂ Z) : ∀ (φ : Form) (w₁ : M₁.W) (w₂ : M₂.W), Z w₁ w₂ → (eval M₁ w₁ φ ↔ eval M₂ w₂ φ) | .atom n, w₁, w₂, hz => hZ.1 w₁ w₂ hz n | .act, w₁, w₂, hz => hZ.2.1 w₁ w₂ hz | .bot, _, _, _ => Iff.rfl | .imp A B, w₁, w₂, hz => ⟨fun h ha => (bisimulation_invariance hZ B w₁ w₂ hz).mp (h ((bisimulation_invariance hZ A w₁ w₂ hz).mpr ha)), fun h ha => (bisimulation_invariance hZ B w₁ w₂ hz).mpr (h ((bisimulation_invariance hZ A w₁ w₂ hz).mp ha))⟩ | .boxPsi A, w₁, w₂, hz => ⟨fun h v₂ hr₂ => match hZ.2.2.2.1 w₁ w₂ v₂ hz hr₂ with | ⟨v₁, hr₁, hzv⟩ => (bisimulation_invariance hZ A v₁ v₂ hzv).mp (h v₁ hr₁), fun h v₁ hr₁ => match hZ.2.2.1 w₁ w₂ v₁ hz hr₁ with | ⟨v₂, hr₂, hzv⟩ => (bisimulation_invariance hZ A v₁ v₂ hzv).mpr (h v₂ hr₂)⟩ | .boxI A, w₁, w₂, hz => ⟨fun h v₂ hr₂ => match hZ.2.2.2.2.2 w₁ w₂ v₂ hz hr₂ with | ⟨v₁, hr₁, hzv⟩ => (bisimulation_invariance hZ A v₁ v₂ hzv).mp (h v₁ hr₁), fun h v₁ hr₁ => match hZ.2.2.2.2.1 w₁ w₂ v₁ hz hr₁ with | ⟨v₂, hr₂, hzv⟩ => (bisimulation_invariance hZ A v₁ v₂ hzv).mpr (h v₂ hr₂)⟩

def M₁ : TriadicModel := .mk Unit (fun _ _ => True) (fun _ _ => True) (fun _ => True) (fun _ _ h => h) (fun _ _ => True)

def M₂ : TriadicModel := .mk Bool (fun _ _ => True) (fun x y => x = y) (fun _ => True) (fun _ _ _ => trivial) (fun _ _ => True)

def Z_rel (_ : Unit) (_ : Bool) : Prop := True

theorem Z_is_bisimulation : Bisimulation M₁ M₂ Z_rel := ⟨fun _ _ _ _ => Iff.rfl, fun _ _ _ => Iff.rfl, fun _ w₂ _ _ _ => ⟨w₂, trivial, trivial⟩, fun _ _ _ _ _ => ⟨(), trivial, trivial⟩, fun _ w₂ _ _ _ => ⟨w₂, rfl, trivial⟩, fun _ _ _ _ _ => ⟨(), trivial, trivial⟩⟩

theorem bisimulation_inexpressibility : (¬ StrictNarrowing M₁ ()) ∧ (StrictNarrowing M₂ true) ∧ (∀ φ : Form, eval M₁ () φ ↔ eval M₂ true φ) := ⟨fun ⟨_, _, hnot⟩ => hnot trivial, ⟨false, trivial, fun h => Bool.noConfusion h⟩, fun φ => bisimulation_invariance Z_is_bisimulation φ () true trivial⟩

#print axioms standard_modal_collapses_top_four
#print axioms bisimulation_inexpressibility

end CATSTheory.ModalLogic
