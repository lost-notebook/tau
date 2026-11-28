module

public import Mathlib

@[expose] public section

namespace Tau.erdos_ginzburg_ziv

/-- The Erdős–Ginzburg–Ziv theorem: for every `n ≥ 1`, any `2n − 1` integers
`a₀, …, a₂ₙ₋₂` (repetitions allowed) contain `n` of them, at `n` different positions, whose sum
is divisible by `n`. -/
abbrev statement : Prop :=
  ∀ n : ℕ, 0 < n → ∀ a : Fin (2 * n - 1) → ℤ,
    ∃ t : Finset (Fin (2 * n - 1)), t.card = n ∧ (n : ℤ) ∣ ∑ i ∈ t, a i

end Tau.erdos_ginzburg_ziv
