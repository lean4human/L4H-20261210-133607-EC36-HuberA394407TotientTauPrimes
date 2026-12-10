import Mathlib.Data.Nat.Totient

def wishpool_target_prop : Prop :=
  let ratio (n : ℕ) : ℚ := (Nat.totient n : ℚ) / (n.divisors.card : ℚ)
  ∀ p : ℕ, p.Prime → p ≠ 3 →
    0 < p ∧ ∀ m : ℕ, 0 < m → m < p → ratio m ≠ ratio p
