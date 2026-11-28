module

public import theorems.algebra.elementary_algebra.difference_of_squares.Statement

public section

namespace Tau.difference_of_squares

/-- Proof by multiplying out `(a + b)(a − b)`: the two middle terms cancel. -/
theorem distributive_law : statement := by
  intro a b
  -- We multiply out the right-hand side and arrive at the left-hand side.
  symm
  calc (a + b) * (a - b)
      -- Step 1: distribute the first bracket: a·(a − b) + b·(a − b).
      = a * (a - b) + b * (a - b) := add_mul a b (a - b)
      -- Step 2: distribute again: (a·a − a·b) + (b·a − b·b).
    _ = (a * a - a * b) + (b * a - b * b) := by rw [mul_sub, mul_sub]
      -- Step 3: b·a = a·b, so −a·b and +b·a cancel.
    _ = a * a - b * b := by rw [mul_comm b a, sub_add_sub_cancel]
      -- Step 4: write a·a as a² and b·b as b².
    _ = a ^ 2 - b ^ 2 := by rw [← sq, ← sq]

end Tau.difference_of_squares
