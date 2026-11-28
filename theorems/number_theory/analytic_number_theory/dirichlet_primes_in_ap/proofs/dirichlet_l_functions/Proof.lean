module

public import theorems.number_theory.analytic_number_theory.dirichlet_primes_in_ap.Statement

public section

namespace Tau.dirichlet_primes_in_ap

/-- Uses Mathlib's Dirichlet theorem `Nat.infinite_setOfPred_prime_and_eq_mod`
(`Mathlib/NumberTheory/LSeries/PrimesInAP.lean`), proved with Dirichlet characters and
L-functions: the L-function of every non-trivial character is nonzero on `re s ≥ 1`, so the sum
of `log p / p` over the primes `p ≡ a (mod d)` diverges. The proof below only translates
"`gcd(a, d) = 1`" into "`a` is a unit modulo `d`" and `p % d = a % d` into `(p : ZMod d) = a`. -/
theorem dirichlet_l_functions : statement := by
  intro a d hd hcop
  have : NeZero d := ⟨by omega⟩
  -- `a` is invertible modulo `d` because `gcd(a, d) = 1`.
  have hu : IsUnit (a : ZMod d) := (ZMod.isUnit_iff_coprime a d).mpr hcop
  -- Mathlib: infinitely many primes `p` with `p = a` in `ZMod d`.
  convert Nat.infinite_setOfPred_prime_and_eq_mod hu using 3 with p
  -- `p = a` in `ZMod d` means `p % d = a % d`.
  simp [ZMod.natCast_eq_natCast_iff']

end Tau.dirichlet_primes_in_ap
