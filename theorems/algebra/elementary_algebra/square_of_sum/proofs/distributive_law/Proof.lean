module

public import theorems.algebra.elementary_algebra.square_of_sum.Statement

public section

namespace Tau.square_of_sum

/-- Proof by multiplying out `(a + b)(a + b)` with the distributive law. -/
theorem distributive_law : statement := by
  intro a b
  calc (a + b) ^ 2
      -- Step 1: squaring means multiplying by itself.
      = (a + b) * (a + b) := sq (a + b)
      -- Step 2: distribute the first factor: a·(a + b) + b·(a + b).
    _ = a * (a + b) + b * (a + b) := add_mul a b (a + b)
      -- Step 3: distribute again: a·a + a·b + b·a + b·b.
    _ = a * a + a * b + (b * a + b * b) := by rw [mul_add, mul_add]
      -- Step 4: b·a = a·b, so the two middle terms add up to 2·a·b.
    _ = a * a + 2 * (a * b) + b * b := by rw [mul_comm b a]; ring
      -- Step 5: write a·a as a² and b·b as b².
    _ = a ^ 2 + 2 * a * b + b ^ 2 := by rw [← sq, ← sq, mul_assoc]

end Tau.square_of_sum
