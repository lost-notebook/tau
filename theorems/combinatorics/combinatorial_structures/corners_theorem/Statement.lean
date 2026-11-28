module

public import Mathlib

@[expose] public section

namespace Tau.corners_theorem

/-- The corners theorem: for every `δ > 0` there is `N₀` such that, for every `N ≥ N₀`, every set
`A` of points of the grid `{0, …, N − 1} × {0, …, N − 1}` with at least `δ N²` points contains a
*corner*: three points `(x, y)`, `(x + d, y)`, `(x, y + d)` with `d ≠ 0`. -/
abbrev statement : Prop :=
  ∀ δ : ℝ, 0 < δ → ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
    ∀ A : Finset (ℤ × ℤ), A ⊆ Finset.Ico (0 : ℤ) N ×ˢ Finset.Ico (0 : ℤ) N →
      δ * N ^ 2 ≤ A.card →
        ∃ x y d : ℤ, d ≠ 0 ∧ (x, y) ∈ A ∧ (x + d, y) ∈ A ∧ (x, y + d) ∈ A

end Tau.corners_theorem
