import Mathlib

open Filter

def oeisA400644Spec (a : ℕ → ℕ) : Prop :=
  a 1 = 0 ∧ a 2 = 0 ∧ a 3 = 1 ∧
    ∀ n : ℕ, 3 ≤ n →
      (a (n + 1) : ℤ) = round (Real.sqrt
        ((a n ^ 2 + a (n - 1) ^ 2 + a (n - 2) ^ 2 : ℕ) : ℝ))

def wishpool_target_prop : Prop :=
  ∃ (a : ℕ → ℕ) (ρ : ℝ),
    oeisA400644Spec a ∧
    (∀ n : ℕ, 3 ≤ n → 0 < a n) ∧
    (∀ b : ℕ → ℕ, oeisA400644Spec b → ∀ n : ℕ, 1 ≤ n → b n = a n) ∧
    0 < ρ ∧
    ρ ^ 6 - ρ ^ 4 - ρ ^ 2 - 1 = 0 ∧
    (∀ x : ℝ, 0 < x → x ^ 6 - x ^ 4 - x ^ 2 - 1 = 0 → x ≤ ρ) ∧
    Tendsto (fun k : ℕ => (a (k + 4) : ℝ) / a (k + 3)) atTop (nhds ρ)
