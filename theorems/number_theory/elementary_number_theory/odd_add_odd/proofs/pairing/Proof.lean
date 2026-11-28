module

public import theorems.number_theory.elementary_number_theory.odd_add_odd.Statement

public section

namespace Tau.odd_add_odd

/-- Proof by pairing: the two leftover 1s of two odd numbers pair up. -/
theorem pairing : statement := by
  -- Step 1: write m = 2a + 1 and n = 2b + 1.
  rintro m n ⟨a, rfl⟩ ⟨b, rfl⟩
  -- Step 2: regroup: (2a + 1) + (2b + 1) = (a + b + 1) + (a + b + 1).
  exact ⟨a + b + 1, by ring⟩

end Tau.odd_add_odd
