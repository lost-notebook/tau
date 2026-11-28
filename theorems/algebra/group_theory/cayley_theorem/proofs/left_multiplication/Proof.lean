module

public import theorems.algebra.group_theory.cayley_theorem.Statement

public section

namespace Tau.cayley_theorem

/-- Step 1: left multiplication by `g`, the map `x ↦ g * x`, is a permutation of `G`;
its inverse is left multiplication by `g⁻¹`. -/
private def leftMul {G : Type} [Group G] (g : G) : Equiv.Perm G where
  toFun x := g * x
  invFun x := g⁻¹ * x
  left_inv x := by simp
  right_inv x := by simp

/-- Proof with left multiplication: send each `g` to the permutation `x ↦ g * x`. -/
theorem left_multiplication : statement := by
  intro G _
  -- Step 2: `g ↦ (x ↦ g * x)` respects the operations: the identity goes to the identity
  -- permutation, and `g * h` goes to "first multiply by `h`, then by `g`".
  let f : G →* Equiv.Perm G :=
    { toFun := leftMul
      map_one' := by
        ext x
        simp [leftMul]
      map_mul' := fun g h => by
        ext x
        simp [leftMul, mul_assoc] }
  refine ⟨f, ?_⟩
  -- Step 3: different elements give different permutations: apply both to `1`.
  intro g h hgh
  have h1 : f g 1 = f h 1 := by rw [hgh]
  simpa [f, leftMul] using h1

end Tau.cayley_theorem
