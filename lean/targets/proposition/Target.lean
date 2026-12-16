import Mathlib

open Filter

def wishpool_target_prop : Prop :=
  let gap := fun n : ℕ => Nat.nth Nat.Prime (n + 1) - Nat.nth Nat.Prime n
  ∃ c : ℝ, 0 < c ∧ ∀ᶠ x : ℝ in atTop,
    ∃ n H : ℕ, (n : ℝ) < x ∧ (Real.log x) ^ c < (H : ℝ) ∧
      Set.InjOn gap (Set.Ico n (n + H))
