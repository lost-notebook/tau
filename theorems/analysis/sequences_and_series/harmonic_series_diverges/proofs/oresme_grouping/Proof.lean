module

public import theorems.analysis.sequences_and_series.harmonic_series_diverges.Statement

public section

namespace Tau.harmonic_series_diverges

open Filter

/-- The `n`-th partial sum `1 + 1/2 + ⋯ + 1/n` of the harmonic series. -/
private noncomputable def H (n : ℕ) : ℝ := ∑ i ∈ Finset.range n, (1 : ℝ) / ((i : ℝ) + 1)

/-- Oresme's estimate: the terms `1/(2ᵏ + 1), …, 1/2ᵏ⁺¹` are `2ᵏ` numbers, each at least
`1/2ᵏ⁺¹`, so together they add up to at least `1/2`. -/
private lemma block_ge (k : ℕ) :
    (1 : ℝ) / 2 ≤ ∑ i ∈ Finset.range (2 ^ k), (1 : ℝ) / (((2 ^ k + i : ℕ) : ℝ) + 1) := by
  have hterm : ∀ i ∈ Finset.range (2 ^ k),
      (1 : ℝ) / 2 ^ (k + 1) ≤ (1 : ℝ) / (((2 ^ k + i : ℕ) : ℝ) + 1) := by
    intro i hi
    have hi' : (i : ℝ) + 1 ≤ 2 ^ k := by
      have : i + 1 ≤ 2 ^ k := Finset.mem_range.mp hi
      exact_mod_cast this
    apply one_div_le_one_div_of_le (by positivity)
    push_cast
    rw [pow_succ]
    linarith
  calc (1 : ℝ) / 2 = ∑ _i ∈ Finset.range (2 ^ k), (1 : ℝ) / 2 ^ (k + 1) := by
        rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, pow_succ]
        push_cast
        field_simp
    _ ≤ _ := Finset.sum_le_sum hterm

/-- Grouping the terms in blocks of length `1, 2, 4, …` gives `H(2ᵏ) ≥ 1 + k/2`. -/
private lemma H_two_pow (k : ℕ) : 1 + (k : ℝ) / 2 ≤ H (2 ^ k) := by
  induction k with
  | zero => simp [H]
  | succ k ih =>
    have hsplit : H (2 ^ (k + 1)) = H (2 ^ k) +
        ∑ i ∈ Finset.range (2 ^ k), (1 : ℝ) / (((2 ^ k + i : ℕ) : ℝ) + 1) := by
      rw [H, H, pow_succ, mul_two, Finset.sum_range_add]
    rw [hsplit]
    have := block_ge k
    push_cast at this ⊢
    linarith

/-- Proof by Oresme's grouping: the partial sums only increase, and the partial sum up to
`2ᵏ` is at least `1 + k/2`, which is larger than any given number for large `k`. -/
theorem oresme_grouping : statement := by
  show Tendsto H atTop atTop
  -- Step 1: the partial sums increase, because every term is positive.
  have hmono : Monotone H := by
    intro m n hmn
    apply Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono hmn)
    intro i _ _
    positivity
  -- Step 2 (the grouping): `H(2ᵏ) ≥ 1 + k/2` (lemma `H_two_pow`).
  -- Step 3: for any bound `B`, choose `k > 2B`; then `H(2ᵏ) ≥ 1 + k/2 > B`.
  apply tendsto_atTop_atTop_of_monotone hmono
  intro B
  obtain ⟨k, hk⟩ := exists_nat_gt (2 * B)
  refine ⟨2 ^ k, ?_⟩
  have := H_two_pow k
  linarith

end Tau.harmonic_series_diverges
