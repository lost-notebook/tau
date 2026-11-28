module

public import theorems.number_theory.elementary_number_theory.even_add_even.Statement

public section

namespace Tau.even_add_even

/-- Proof by pairing: an even number is a sum of two equal parts. -/
theorem pairing : statement := by
  -- Step 1: write m = a + a and n = b + b.
  rintro m n ⟨a, rfl⟩ ⟨b, rfl⟩
  -- Step 2: regroup: (a + a) + (b + b) = (a + b) + (a + b).
  exact ⟨a + b, by ring⟩

end Tau.even_add_even
