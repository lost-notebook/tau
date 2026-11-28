module

public import theorems.number_theory.elementary_number_theory.divisibility_transitive.Statement

public section

namespace Tau.divisibility_transitive

/-- Direct proof: multiply the two factors. -/
theorem direct : statement := by
  -- Step 1: write b = a · k and c = b · l.
  rintro a b c ⟨k, rfl⟩ ⟨l, rfl⟩
  -- Step 2: then c = (a · k) · l = a · (k · l), a multiple of a.
  exact ⟨k * l, by ring⟩

end Tau.divisibility_transitive
