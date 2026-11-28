module

public import theorems.geometry.algebraic_geometry.ax_grothendieck.Statement

public section

namespace Tau.ax_grothendieck

/-- Uses Mathlib's `ax_grothendieck_univ`. Mathlib proves it as in the README: the case of
algebraic extensions of finite fields (`ax_grothendieck_of_locally_finite`), then a transfer to
every algebraically closed field with the model theory of algebraically closed fields (the
completeness of their first-order theory in each characteristic, and the Lefschetz principle). -/
theorem finite_fields_transfer : statement := by
  intro K _ _ n p
  exact ax_grothendieck_univ p

end Tau.ax_grothendieck
