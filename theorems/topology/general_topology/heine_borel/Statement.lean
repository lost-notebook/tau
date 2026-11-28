module

public import Mathlib

@[expose] public section

namespace Tau.heine_borel

/-- The Heine–Borel theorem for closed intervals: for all real numbers `a` and `b`, the closed
interval `[a, b]` is compact. (Mathlib's `IsCompact` is equivalent to: every cover of the set by
open sets has a finite subcover; see `isCompact_iff_finite_subcover`.) -/
abbrev statement : Prop :=
  ∀ a b : ℝ, IsCompact (Set.Icc a b)

end Tau.heine_borel
