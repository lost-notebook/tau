module

public import theorems.number_theory.elementary_number_theory.wilson_theorem.Statement

public section

namespace Tau.wilson_theorem

/-- Two natural numbers below `p` with the same remainder modulo `p` are equal. -/
private lemma eq_of_cast_eq {p a b : ℕ} (ha : a < p) (hb : b < p)
    (h : (a : ZMod p) = (b : ZMod p)) : a = b := by
  rw [← ZMod.val_cast_of_lt ha, ← ZMod.val_cast_of_lt hb, h]

/-- Step 2: a number `k` with `2 ≤ k ≤ p − 2` is neither `1` nor `−1` modulo `p`. -/
private lemma ne_one_ne_neg_one {p k : ℕ} (hk2 : 2 ≤ k) (hkp : k < p - 1) :
    (k : ZMod p) ≠ 1 ∧ (k : ZMod p) ≠ -1 := by
  constructor
  · intro h
    have : k = 1 := eq_of_cast_eq (p := p) (by omega) (by omega) (by rw [h, Nat.cast_one])
    omega
  · intro h
    have h0 : ((k + 1 : ℕ) : ZMod p) = 0 := by push_cast; rw [h]; ring
    have := Nat.le_of_dvd (by omega) ((ZMod.natCast_eq_zero_iff _ _).mp h0)
    omega

/-- Proof by pairing each number with its inverse modulo `p`. -/
theorem inverse_pairs : statement := by
  intro p hp
  have : Fact p.Prime := ⟨hp⟩
  -- Work with remainders modulo `p`: the claim is `(p − 1)! = −1` in `ZMod p`.
  rw [← ZMod.intCast_eq_intCast_iff]
  push_cast
  -- The prime `2` directly: `1! = 1 = −1` modulo 2.
  rcases hp.eq_two_or_odd' with rfl | hodd
  · rfl
  have hp3 : 3 ≤ p := by
    have := hp.two_le
    rcases hodd with ⟨r, hr⟩
    omega
  -- Step 1: an element `k ≠ 0` has an inverse; call `inv k` the number in `0, …, p − 1`
  -- representing it.
  let inv : ℕ → ℕ := fun k => ((k : ZMod p)⁻¹).val
  have hinv_cast : ∀ k, (inv k : ZMod p) = (k : ZMod p)⁻¹ := fun k => ZMod.natCast_zmod_val _
  have hne0 : ∀ k, 0 < k → k < p → (k : ZMod p) ≠ 0 := by
    intro k hk0 hkp h
    have := Nat.le_of_dvd hk0 ((ZMod.natCast_eq_zero_iff _ _).mp h)
    omega
  -- Steps 2 and 3: the numbers `2, …, p − 2` pair up with their inverses, and each pair
  -- multiplies to 1, so their product is 1.
  have hmiddle : ∏ k ∈ Finset.Ico 2 (p - 1), (k : ZMod p) = 1 := by
    refine Finset.prod_involution (fun k _ => inv k) ?_ ?_ ?_ ?_
    · -- `k · k⁻¹ = 1`
      intro k hk
      rw [Finset.mem_Ico] at hk
      rw [hinv_cast, mul_inv_cancel₀ (hne0 k (by omega) (by omega))]
    · -- No `k` is its own partner: `k = k⁻¹` would give `k · k = 1`, so `k = ±1`.
      intro k hk _ hself
      rw [Finset.mem_Ico] at hk
      have hsq : (k : ZMod p) * (k : ZMod p) = 1 := by
        have h := hinv_cast k
        rw [hself] at h
        nth_rewrite 1 [h]
        exact inv_mul_cancel₀ (hne0 k (by omega) (by omega))
      obtain ⟨h1, h2⟩ := ne_one_ne_neg_one (p := p) hk.1 hk.2
      rcases mul_self_eq_one_iff.mp hsq with h | h
      · exact h1 h
      · exact h2 h
    · -- The partner of `k` is again between `2` and `p − 2`.
      intro k hk
      rw [Finset.mem_Ico] at hk
      obtain ⟨h1, h2⟩ := ne_one_ne_neg_one (p := p) hk.1 hk.2
      have hlt : inv k < p := ZMod.val_lt _
      have hv0 : inv k ≠ 0 := by
        intro h
        have h' := hinv_cast k
        rw [h, Nat.cast_zero, eq_comm, inv_eq_zero] at h'
        exact hne0 k (by omega) (by omega) h'
      have hv1 : inv k ≠ 1 := by
        intro h
        have h' := hinv_cast k
        rw [h, Nat.cast_one, eq_comm, inv_eq_one] at h'
        exact h1 h'
      have hvp : inv k ≠ p - 1 := by
        intro h
        have h' := hinv_cast k
        rw [h, Nat.cast_sub (by omega), ZMod.natCast_self, Nat.cast_one, zero_sub, eq_comm,
          inv_eq_iff_eq_inv, inv_neg, inv_one] at h'
        exact h2 h'
      rw [Finset.mem_Ico]
      omega
    · -- The partner of the partner of `k` is `k`.
      intro k hk
      rw [Finset.mem_Ico] at hk
      show ((inv k : ZMod p)⁻¹).val = k
      rw [hinv_cast, inv_inv, ZMod.val_cast_of_lt (by omega)]
  -- Step 4: `(p − 1)! = 1 · (2 ⋯ (p − 2)) · (p − 1) = 1 · 1 · (−1)`.
  have hfact : ((p - 1).factorial : ZMod p) =
      1 * (∏ k ∈ Finset.Ico 2 (p - 1), (k : ZMod p)) * ((p - 1 : ℕ) : ZMod p) := by
    rw [← Finset.prod_Ico_id_eq_factorial, Nat.cast_prod, Nat.sub_add_cancel hp.one_le]
    have hIco : Finset.Ico 1 p = Finset.Ico 1 ((p - 1) + 1) := by rw [Nat.sub_add_cancel hp.one_le]
    rw [hIco, Finset.prod_Ico_succ_top (by omega), Finset.prod_eq_prod_Ico_succ_bot (by omega),
      Nat.cast_one]
  rw [hfact, hmiddle, Nat.cast_sub hp.one_le, ZMod.natCast_self, Nat.cast_one]
  ring

end Tau.wilson_theorem
