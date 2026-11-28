module

public import theorems.number_theory.diophantine_equations.fermat_two_squares.Statement
public import theorems.number_theory.elementary_number_theory.wilson_theorem.proofs.inverse_pairs.Proof
public import theorems.combinatorics.enumerative_combinatorics.pigeonhole_principle.proofs.counting_images.Proof

public section

namespace Tau.fermat_two_squares

open Finset in
/-- Step 1: for a prime `p = 4k + 1`, the number `(2k)!` squares to `−1` modulo `p`. -/
private lemma sq_factorial_eq_neg_one {p k : ℕ} (hp : p.Prime) (hk : p = 4 * k + 1) :
    (((2 * k).factorial : ℕ) : ZMod p) ^ 2 = -1 := by
  -- Wilson's theorem: `(p − 1)! = (4k)! ≡ −1`.
  have hw := Tau.wilson_theorem.inverse_pairs p hp
  rw [← ZMod.intCast_eq_intCast_iff] at hw
  push_cast at hw
  -- Split `(4k)! = (1 ⋯ 2k) · ((2k + 1) ⋯ 4k)`.
  rw [show p - 1 = 2 * k + 2 * k by omega, ← prod_range_add_one_eq_factorial, prod_range_add,
    Nat.cast_mul] at hw
  -- Each factor `2k + 1 + i` of the second half is `−(2k − i)` modulo `p`.
  have key : ∀ j ∈ range (2 * k),
      ((2 * k + (2 * k - 1 - j) + 1 : ℕ) : ZMod p) = -((j + 1 : ℕ) : ZMod p) := by
    intro j hj
    rw [mem_range] at hj
    apply eq_neg_of_add_eq_zero_left
    rw [← Nat.cast_add, show 2 * k + (2 * k - 1 - j) + 1 + (j + 1) = p by omega,
      ZMod.natCast_self]
  have hsecond : ((∏ i ∈ range (2 * k), (2 * k + i + 1) : ℕ) : ZMod p) =
      ((∏ i ∈ range (2 * k), (i + 1) : ℕ) : ZMod p) := by
    rw [Nat.cast_prod, ← prod_range_reflect, prod_congr rfl key, prod_neg, card_range,
      pow_mul, neg_one_sq, one_pow, one_mul, Nat.cast_prod]
  rw [hsecond, prod_range_add_one_eq_factorial] at hw
  rw [sq, hw]

/-- Step 6: a sum of two squares never leaves remainder 3 when divided by 4, because a square
leaves remainder 0 or 1. -/
private lemma sq_add_sq_mod_four (a b : ℕ) : (a ^ 2 + b ^ 2) % 4 ≠ 3 := by
  have ha : a ^ 2 % 4 = 0 ∨ a ^ 2 % 4 = 1 := by
    rw [Nat.pow_mod]
    have := Nat.mod_lt a (show 0 < 4 by norm_num)
    interval_cases a % 4 <;> simp
  have hb : b ^ 2 % 4 = 0 ∨ b ^ 2 % 4 = 1 := by
    rw [Nat.pow_mod]
    have := Nat.mod_lt b (show 0 < 4 by norm_num)
    interval_cases b % 4 <;> simp
  omega

/-- Thue's proof: `x² ≡ −1 (mod p)` for `x = ((p − 1)/2)!` by Wilson's theorem, then the
pigeonhole principle finds small `a`, `b` with `a ≡ x b (mod p)`, and `a² + b² = p`. -/
theorem thue_lemma : statement := by
  intro p hp
  constructor
  swap
  · -- Step 6: the converse.
    rintro ⟨a, b, rfl⟩
    exact sq_add_sq_mod_four a b
  intro hp4
  have : Fact p.Prime := ⟨hp⟩
  -- The prime `2 = 1² + 1²`.
  rcases hp.eq_two_or_odd with rfl | hodd
  · exact ⟨1, 1, rfl⟩
  obtain ⟨k, hk⟩ : ∃ k, p = 4 * k + 1 := ⟨p / 4, by omega⟩
  -- Step 1: `x = (2k)!` has `x² = −1` modulo `p`.
  set x : ZMod p := (((2 * k).factorial : ℕ) : ZMod p) with hxdef
  have hx : x ^ 2 = -1 := sq_factorial_eq_neg_one hp hk
  -- Step 2: `s = ⌊√p⌋` satisfies `s² < p < (s + 1)²`.
  set s := Nat.sqrt p with hsdef
  have hs1 : s * s ≤ p := Nat.sqrt_le p
  have hs2 : p < (s + 1) * (s + 1) := Nat.lt_succ_sqrt p
  have hs : s * s < p := by
    refine lt_of_le_of_ne hs1 fun h => ?_
    have hdvd : s ∣ p := ⟨s, h.symm⟩
    rcases (Nat.dvd_prime hp).mp hdvd with h1 | h1
    · have : p = 1 := by rw [← h, h1]
      exact hp.one_lt.ne' this
    · have : p * p = p * 1 := by rw [mul_one]; nth_rw 3 [← h]; rw [h1]
      have := Nat.eq_of_mul_eq_mul_left hp.pos this
      exact hp.one_lt.ne' this
  -- Step 3: pigeonhole: the `(s + 1)²` numbers `u − x·v` with `0 ≤ u, v ≤ s` cannot all be
  -- different modulo `p`.
  obtain ⟨⟨u, v⟩, ⟨u', v'⟩, hne, heq⟩ := Tau.pigeonhole_principle.counting_images
    (Fin (s + 1) × Fin (s + 1)) (ZMod p)
    (fun uv => ((uv.1 : ℕ) : ZMod p) - x * ((uv.2 : ℕ) : ZMod p))
    (by rw [ZMod.card, Fintype.card_prod, Fintype.card_fin]; exact hs2)
  simp only at heq
  -- Step 4: `a = u − u'` and `b = v − v'` have `a ≡ x·b`, so `a² + b² ≡ 0 (mod p)`.
  set a : ℤ := (u : ℕ) - (u' : ℕ) with ha
  set b : ℤ := (v : ℕ) - (v' : ℕ) with hb
  have hab : (a : ZMod p) = x * (b : ZMod p) := by
    rw [ha, hb]; push_cast; linear_combination heq
  have hdvd : (p : ℤ) ∣ a ^ 2 + b ^ 2 := by
    rw [← ZMod.intCast_zmod_eq_zero_iff_dvd]
    push_cast
    rw [hab]
    linear_combination (b : ZMod p) ^ 2 * hx
  -- Step 5: `0 < a² + b² < 2p`, so `a² + b² = p`.
  have hu := u.is_lt; have hu' := u'.is_lt; have hv := v.is_lt; have hv' := v'.is_lt
  have hsz : ((s : ℤ) * s) < p := by exact_mod_cast hs
  have ha2 : a ^ 2 ≤ (s : ℤ) * s := by
    have h1 : a ≤ s := by rw [ha]; omega
    have h2 : -(s : ℤ) ≤ a := by rw [ha]; omega
    nlinarith
  have hb2 : b ^ 2 ≤ (s : ℤ) * s := by
    have h1 : b ≤ s := by rw [hb]; omega
    have h2 : -(s : ℤ) ≤ b := by rw [hb]; omega
    nlinarith
  have hpos : 0 < a ^ 2 + b ^ 2 := by
    by_contra hle
    have ha0 : a = 0 := by nlinarith [sq_nonneg a, sq_nonneg b]
    have hb0 : b = 0 := by nlinarith [sq_nonneg a, sq_nonneg b]
    apply hne
    have h1 : (u : ℕ) = u' := by rw [ha] at ha0; omega
    have h2 : (v : ℕ) = v' := by rw [hb] at hb0; omega
    rw [Fin.ext h1, Fin.ext h2]
  obtain ⟨c, hc⟩ := hdvd
  have hc1 : c = 1 := by
    have hp0 : (0 : ℤ) < p := by exact_mod_cast hp.pos
    have h1 : 0 < c := by nlinarith
    have h2 : c < 2 := by nlinarith
    omega
  refine ⟨a.natAbs, b.natAbs, ?_⟩
  zify
  rw [sq_abs, sq_abs, hc, hc1, mul_one]

end Tau.fermat_two_squares
