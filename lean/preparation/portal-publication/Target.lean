import Mathlib

/-- The least forcing endpoint for k additive inputs and four reciprocal inputs. -/
def wishpool_target_prop : Prop :=
  let inColour (n : ℕ) (colour : ℕ → Bool) (b : Bool) (x : ℕ) : Prop :=
    0 < x ∧ x ≤ n ∧ colour x = b
  let forces (k n : ℕ) : Prop :=
    ∀ colour : ℕ → Bool,
      (∃ (u : List ℕ) (v : ℕ), u.length = k ∧ u.sum = v ∧
        (∀ x ∈ u, inColour n colour true x) ∧ inColour n colour true v) ∨
      (∃ (u : List ℕ) (v : ℕ), u.length = 4 ∧
        (u.map fun x : ℕ => (1 : ℚ) / x).sum = (1 : ℚ) / v ∧
        (∀ x ∈ u, inColour n colour false x) ∧ inColour n colour false v)
  ∀ k : ℕ, 5 ≤ k →
    forces k (16 * k) ∧ ∀ n < 16 * k, ¬ forces k n
