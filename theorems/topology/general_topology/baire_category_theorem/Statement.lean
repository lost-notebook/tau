module

public import Mathlib

@[expose] public section

namespace Tau.baire_category_theorem

/-- The Baire category theorem for complete metric spaces: if `U 0, U 1, U 2, …` are open dense
subsets of a complete metric space, then their intersection is dense. -/
abbrev statement : Prop :=
  ∀ (X : Type) [MetricSpace X] [CompleteSpace X] (U : ℕ → Set X),
    (∀ n, IsOpen (U n)) → (∀ n, Dense (U n)) → Dense (⋂ n, U n)

end Tau.baire_category_theorem
