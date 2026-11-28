module

public import theorems.combinatorics.enumerative_combinatorics.binomial_theorem.Statement
public import theorems.combinatorics.enumerative_combinatorics.pascal_rule.proofs.split_by_new_element.Proof

public section

namespace Tau.binomial_theorem

/-- Pascal's rule for binomial coefficients, `C(n+1, k+1) = C(n, k) + C(n, k+1)`, obtained from
the library's counting version: `C(m, j)` is the number of `j`-element subsets of
`{0, …, m−1}`. -/
private lemma pascal (n k : ℕ) : (n + 1).choose (k + 1) = n.choose k + n.choose (k + 1) := by
  have h := Tau.pascal_rule.split_by_new_element n k
  simpa only [Finset.card_powersetCard, Finset.card_range] using h

/-- Proof by induction on `n`: multiply the expansion of `(x + y)ⁿ` by `x + y`, and combine
neighbouring terms with Pascal's rule. -/
theorem induction : statement := by
  intro x y n
  induction n with
  | zero =>
    -- Step 1: (x + y)⁰ = 1 = C(0, 0) · x⁰ · y⁰.
    simp
  | succ n ih =>
    -- Step 2: split off the k = 0 term of the sum for n + 1, and shift the others to k + 1.
    rw [Finset.sum_range_succ']
    -- Step 3: Pascal's rule splits each C(n+1, k+1) into C(n, k) + C(n, k+1).
    simp only [pascal, Nat.cast_add, add_mul, Finset.sum_add_distrib]
    -- Step 4: the terms with C(n, k) add up to x · (x + y)ⁿ.
    have part_x : ∑ k ∈ Finset.range (n + 1),
        (n.choose k : ℝ) * x ^ (k + 1) * y ^ (n + 1 - (k + 1)) = x * (x + y) ^ n := by
      rw [ih, Finset.mul_sum]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [Nat.add_sub_add_right, pow_succ]
      ring
    -- Step 5: the terms with C(n, k+1), together with the k = 0 term, add up to y · (x + y)ⁿ.
    have part_y : ∑ k ∈ Finset.range (n + 1),
        (n.choose (k + 1) : ℝ) * x ^ (k + 1) * y ^ (n + 1 - (k + 1)) +
          ((n + 1).choose 0 : ℝ) * x ^ 0 * y ^ (n + 1 - 0) = y * (x + y) ^ n := by
      rw [ih, Finset.mul_sum, Finset.sum_range_succ, Finset.sum_range_succ' _ n]
      -- The last term has C(n, n+1) = 0: there are no (n+1)-element subsets of n things.
      rw [Nat.choose_succ_self, Nat.cast_zero, zero_mul, zero_mul, add_zero]
      congr 1
      · refine Finset.sum_congr rfl fun k hk => ?_
        have hk' : n + 1 - (k + 1) = n - (k + 1) + 1 := by
          rw [Finset.mem_range] at hk
          omega
        rw [hk', pow_succ]
        ring
      · simp only [Nat.choose_zero_right, Nat.cast_one, pow_zero, Nat.sub_zero, pow_succ]
        ring
    -- Step 6: x · (x + y)ⁿ + y · (x + y)ⁿ = (x + y)ⁿ⁺¹.
    rw [part_x, add_assoc, part_y, pow_succ]
    ring

end Tau.binomial_theorem
