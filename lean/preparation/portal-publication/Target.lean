import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  ∀ a : ℕ → ℕ,
    (∀ n, 1 ≤ a n) →
    StrictMono a →
    (∀ i j k : ℕ, j ≤ k → k < i →
      a i ≠ ∑ ℓ ∈ Finset.Icc j k, a ℓ) →
    Filter.atTop.limsup
      (fun n : ℕ => (a n : ENNReal) / ((n + 1 : ℕ) : ENNReal)) = ⊤
