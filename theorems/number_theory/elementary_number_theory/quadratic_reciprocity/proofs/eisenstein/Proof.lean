module

public import theorems.number_theory.elementary_number_theory.quadratic_reciprocity.Statement

public section

namespace Tau.quadratic_reciprocity

/-- Eisenstein's proof: by Eisenstein's lemma each Legendre symbol is `−1` raised to a count of
lattice points under a line, and the two counts together are all the lattice points of a
rectangle with `(p − 1)/2 · (q − 1)/2` points. -/
theorem eisenstein : statement := by
  intro p q _ _ hp hq hpq
  have hp1 : p % 2 = 1 := (Nat.Prime.mod_two_eq_one_iff_ne_two Fact.out).mpr hp
  have hq1 : q % 2 = 1 := (Nat.Prime.mod_two_eq_one_iff_ne_two Fact.out).mpr hq
  -- Neither prime divides the other, so `p ≢ 0 (mod q)` and `q ≢ 0 (mod p)`.
  have hpq0 : (p : ZMod q) ≠ 0 := by
    rw [Ne, ZMod.natCast_eq_zero_iff]
    intro h
    exact hpq ((Nat.prime_dvd_prime_iff_eq Fact.out Fact.out).mp h).symm
  have hqp0 : (q : ZMod p) ≠ 0 := by
    rw [Ne, ZMod.natCast_eq_zero_iff]
    intro h
    exact hpq ((Nat.prime_dvd_prime_iff_eq Fact.out Fact.out).mp h)
  -- Steps 1–2 (Gauss's lemma, then Eisenstein's lemma), for each of the two symbols:
  -- `(p / q) = (−1) ^ (∑ ⌊x p / q⌋ for 1 ≤ x ≤ (q − 1)/2)`, and the same with `p`, `q` swapped.
  have hpq_sym : legendreSym q p = (-1) ^ ∑ x ∈ Finset.Ico 1 (q / 2).succ, x * p / q :=
    ZMod.eisenstein_lemma hq hp1 hpq0
  have hqp_sym : legendreSym p q = (-1) ^ ∑ x ∈ Finset.Ico 1 (p / 2).succ, x * q / p :=
    ZMod.eisenstein_lemma hp hq1 hqp0
  -- Step 3: the two sums count the lattice points below and above the diagonal of the
  -- rectangle `0 < x < p/2`, `0 < y < q/2`, which has `(p − 1)/2 · (q − 1)/2` points.
  have hcount : ∑ x ∈ Finset.Ico 1 (p / 2).succ, x * q / p +
      ∑ x ∈ Finset.Ico 1 (q / 2).succ, x * p / q = p / 2 * (q / 2) :=
    ZMod.sum_mul_div_add_sum_mul_div_eq_mul p q hqp0
  -- Step 4: multiply the two symbols: the exponents add up to the number of points.
  rw [hpq_sym, hqp_sym, ← pow_add, add_comm, hcount]
  -- For odd `p`, `p / 2` (rounded down) is `(p − 1)/2`.
  congr 2 <;> omega

end Tau.quadratic_reciprocity
