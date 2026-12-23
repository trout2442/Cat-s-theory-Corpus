-- Knuth's Card Puzzle: Computational Verification in Lean 4
-- ============================================================
--
-- A 4x4 arrangement of 16 face cards (A, K, Q, J x 4 suits)
-- forming a Graeco-Latin square of order 4.
--
-- Solution by C. A. Trout (2026)
-- DOI: 10.5281/zenodo.25577350
--
-- Grid layout:
--   Row 0: A♠  K♥  Q♦  J♣
--   Row 1: Q♣  J♦  A♥  K♠
--   Row 2: J♥  Q♠  K♣  A♦
--   Row 3: K♦  A♣  J♠  Q♥
--
-- Encoding:
--   Ranks: A=0  K=1  Q=2  J=3
--   Suits: S=0  H=1  D=2  C=3
--
-- Five conditions verified (all #eval return true):
--   C1: Every row contains all 4 ranks
--   C2: Every row contains all 4 suits
--   C3: Every column contains all 4 ranks
--   C4: Every column contains all 4 suits
--   C5: All 16 rank-suit pairs are distinct (Graeco-Latin condition)
--
-- Structural significance:
--   The puzzle is a Graeco-Latin square of order 4 (Euler 1782).
--   Brute force: ~20 trillion arrangements to search.
--   Directed selection via P×I×Pr: solvable in minutes.
--   The gap between brute-force and directed selection IS the
--   Intent factor of R = P × I × Pr ≠ 0.

-- Rank assignment: grid position (row, col) → rank index
def rank : Nat → Nat → Nat
  | 0, 0 => 0  | 0, 1 => 1  | 0, 2 => 2  | 0, 3 => 3
  | 1, 0 => 2  | 1, 1 => 3  | 1, 2 => 0  | 1, 3 => 1
  | 2, 0 => 3  | 2, 1 => 2  | 2, 2 => 1  | 2, 3 => 0
  | 3, 0 => 1  | 3, 1 => 0  | 3, 2 => 3  | 3, 3 => 2
  | _, _ => 0

-- Suit assignment: grid position (row, col) → suit index
def suit : Nat → Nat → Nat
  | 0, 0 => 0  | 0, 1 => 1  | 0, 2 => 2  | 0, 3 => 3
  | 1, 0 => 3  | 1, 1 => 2  | 1, 2 => 1  | 1, 3 => 0
  | 2, 0 => 1  | 2, 1 => 0  | 2, 2 => 3  | 2, 3 => 2
  | 3, 0 => 2  | 3, 1 => 3  | 3, 2 => 0  | 3, 3 => 1
  | _, _ => 0

def idx : List Nat := [0, 1, 2, 3]

-- C1: Every row contains all 4 ranks
#eval idx.all fun r => idx.all fun v =>
  idx.any fun c => rank r c == v

-- C2: Every row contains all 4 suits
#eval idx.all fun r => idx.all fun v =>
  idx.any fun c => suit r c == v

-- C3: Every column contains all 4 ranks
#eval idx.all fun c => idx.all fun v =>
  idx.any fun r => rank r c == v

-- C4: Every column contains all 4 suits
#eval idx.all fun c => idx.all fun v =>
  idx.any fun r => suit r c == v

-- C5: All 16 rank-suit pairs are distinct
#eval idx.all fun r1 => idx.all fun c1 =>
  idx.all fun r2 => idx.all fun c2 =>
    (r1 == r2 && c1 == c2) ||
    (rank r1 c1 != rank r2 c2 ||
     suit r1 c1 != suit r2 c2)
