import Mathlib.Data.Nat.Digits.Defs

/-- The decimal word written with the most significant digit first. -/
def GeisserSquaresPrefix.decimalWord (runs : List ℕ) : List ℕ :=
  runs.flatMap (fun a => 4 :: List.replicate a 9) ++ [5]

/-- The natural number represented by that decimal word. -/
def GeisserSquaresPrefix.encode (runs : List ℕ) : ℕ :=
  Nat.ofDigits 10 (GeisserSquaresPrefix.decimalWord runs).reverse

/-- Every digit in the decimal expansion of the square belongs to {0, 2, 5}. -/
def GeisserSquaresPrefix.GoodSquare (n : ℕ) : Prop :=
  (Nat.digits 10 (n ^ 2)).all (fun d => d == 0 || d == 2 || d == 5) = true

/-- Squares with three digits, Conjecture 1 (arXiv:2112.00444v2, §3.3). -/
def wishpool_target_prop : Prop :=
  ∀ runs : List ℕ, 2 ≤ runs.length →
    GeisserSquaresPrefix.GoodSquare (GeisserSquaresPrefix.encode runs) →
      GeisserSquaresPrefix.GoodSquare (GeisserSquaresPrefix.encode runs.dropLast)
