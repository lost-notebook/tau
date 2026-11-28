module

public import Mathlib

@[expose] public section

namespace Tau.roth_theorem_3ap

/-- Roth's theorem on arithmetic progressions: for every `δ > 0` there is `N₀` such that, for
every `N ≥ N₀`, every set `A ⊆ {0, …, N − 1}` with at least `δ N` elements contains a
three-term arithmetic progression `a, a + d, a + 2d` with `d > 0`. -/
abbrev statement : Prop :=
  ∀ δ : ℝ, 0 < δ → ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
    ∀ A : Finset ℕ, A ⊆ Finset.range N → δ * N ≤ A.card →
      ∃ a d : ℕ, 0 < d ∧ a ∈ A ∧ a + d ∈ A ∧ a + 2 * d ∈ A

end Tau.roth_theorem_3ap
