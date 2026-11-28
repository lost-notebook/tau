module

public import theorems.number_theory.elementary_number_theory.euler_totient_theorem.Statement
public import theorems.algebra.group_theory.lagrange_theorem.proofs.cosets.Proof

public section

namespace Tau.euler_totient_theorem

/-- Proof with Lagrange's theorem in the group of invertible remainders modulo `n`: the powers of
`a` form a subgroup, so their number (the order of `a`) divides `φ(n)`. -/
theorem lagrange_units : statement := by
  intro n a ha
  -- The case `n = 0`: `φ(0) = 0`, and `a ^ 0 = 1`.
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp
  have : NeZero n := ⟨hn.ne'⟩
  -- Step 1: `a` has an inverse modulo `n`, so it is an element `u` of the group `(ZMod n)ˣ`.
  let u : (ZMod n)ˣ := ZMod.unitOfCoprime a ha
  -- Step 2: this group has `φ(n)` elements.
  have hcard : Nat.card (ZMod n)ˣ = n.totient := by
    rw [Nat.card_eq_fintype_card, ZMod.card_units_eq_totient]
  -- Step 3: the powers of `u` form a subgroup with `orderOf u` elements.
  have hpowers : Nat.card (Subgroup.zpowers u) = orderOf u := Nat.card_zpowers u
  -- Step 4: Lagrange's theorem: `orderOf u` divides `φ(n)`.
  have hdvd : orderOf u ∣ n.totient := by
    rw [← hpowers, ← hcard]
    exact Tau.lagrange_theorem.cosets (ZMod n)ˣ (Subgroup.zpowers u)
  -- Step 5: so `u ^ φ(n) = 1`.
  have hpow : u ^ n.totient = 1 := orderOf_dvd_iff_pow_eq_one.mp hdvd
  -- Step 6: back from remainders to natural numbers.
  have hcast : ((a ^ n.totient : ℕ) : ZMod n) = ((1 : ℕ) : ZMod n) := by
    have h : ((u ^ n.totient : (ZMod n)ˣ) : ZMod n) = ((1 : (ZMod n)ˣ) : ZMod n) := by rw [hpow]
    rw [Units.val_pow_eq_pow_val, ZMod.coe_unitOfCoprime, Units.val_one] at h
    push_cast
    exact h
  exact (ZMod.natCast_eq_natCast_iff _ _ _).mp hcast

end Tau.euler_totient_theorem
