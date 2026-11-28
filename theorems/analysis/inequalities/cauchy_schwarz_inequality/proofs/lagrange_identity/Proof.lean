module

public import theorems.analysis.inequalities.cauchy_schwarz_inequality.Statement

public section

namespace Tau.cauchy_schwarz_inequality

/-- Proof by Lagrange's identity: twice the difference between the two sides is the sum of
the squares `(aᵢ bⱼ − aⱼ bᵢ)²` over all pairs `i, j`, so it cannot be negative. -/
theorem lagrange_identity : statement := by
  intro n a b
  -- Write A = ∑ aᵢ², B = ∑ bᵢ² and S = ∑ aᵢ bᵢ.
  set A := ∑ i, a i ^ 2 with hA
  set B := ∑ i, b i ^ 2 with hB
  set S := ∑ i, a i * b i with hS
  -- Step 1: multiply out each square (aᵢ bⱼ − aⱼ bᵢ)².
  have expand : ∀ i j : Fin n, (a i * b j - a j * b i) ^ 2 =
      a i ^ 2 * b j ^ 2 + a j ^ 2 * b i ^ 2 - 2 * ((a i * b i) * (a j * b j)) := by
    intro i j
    ring
  -- Step 2: the three kinds of terms, summed over all pairs, are A·B, A·B again and S².
  have first : ∑ i, ∑ j, a i ^ 2 * b j ^ 2 = A * B := (Finset.sum_mul_sum _ _ _ _).symm
  have second : ∑ i, ∑ j, a j ^ 2 * b i ^ 2 = A * B := by
    rw [Finset.sum_comm, first]
  have third : ∑ i, ∑ j, (a i * b i) * (a j * b j) = S ^ 2 := by
    rw [sq, Finset.sum_mul_sum]
  -- Step 3: Lagrange's identity: ∑ᵢ ∑ⱼ (aᵢ bⱼ − aⱼ bᵢ)² = 2·(A·B − S²).
  have lagrange : ∑ i, ∑ j, (a i * b j - a j * b i) ^ 2 = 2 * (A * B - S ^ 2) := by
    have twice : ∑ i, ∑ j, 2 * ((a i * b i) * (a j * b j)) =
        2 * ∑ i, ∑ j, (a i * b i) * (a j * b j) := by
      simp only [Finset.mul_sum]
    simp only [expand, Finset.sum_sub_distrib, Finset.sum_add_distrib]
    rw [first, second, twice, third]
    ring
  -- Step 4: a sum of squares is never negative.
  have nonneg : 0 ≤ ∑ i, ∑ j, (a i * b j - a j * b i) ^ 2 :=
    Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ => sq_nonneg _
  -- Step 5: so A·B − S² ≥ 0, that is S² ≤ A·B.
  linarith

end Tau.cauchy_schwarz_inequality
