module

public import theorems.number_theory.diophantine_equations.fermat_last_theorem_three.Statement

public section

namespace Tau.fermat_last_theorem_three

/-- Uses Mathlib's `fermatLastTheoremThree`. Mathlib proves the case `3 ∤ abc` with cubes modulo
`9`, and the case `3 ∣ abc` by descent in the Eisenstein integers `ℤ[ω]` on the number of factors
`λ = ω - 1` in `c`, as in the README. Mathlib's statement `FermatLastTheoremFor 3` unfolds to
exactly `statement`. -/
theorem eisenstein_descent : statement := by
  -- `FermatLastTheoremFor 3` is `∀ a b c : ℕ, a ≠ 0 → b ≠ 0 → c ≠ 0 → a ^ 3 + b ^ 3 ≠ c ^ 3`.
  intro a b c ha hb hc
  exact fermatLastTheoremThree a b c ha hb hc

end Tau.fermat_last_theorem_three
