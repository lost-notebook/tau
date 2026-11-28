module

public import theorems.algebra.linear_algebra.cayley_hamilton.Statement

public section

namespace Tau.cayley_hamilton

open Polynomial Matrix

/-- Proof with the adjugate matrix: `adj(t·I - A) · (t·I - A) = p(t) · I`. Viewed as a
polynomial with matrix coefficients, the right factor is `t - A`, and substituting `A` for `t`
(always on the right) turns the left side into `0` and the right side into `p(A)`.
The steps are the same as in Mathlib's own proof, `Matrix.aeval_self_charpoly`, which is not
called here. -/
theorem adjugate : statement := by
  intro R _ n A
  -- Step 1: `p(t) · I = adj(t·I - A) · (t·I - A)`, as matrices whose entries are polynomials.
  -- (`charmatrix A` is `t·I - A`, and `A.charpoly` is its determinant.)
  have h : A.charpoly • (1 : Matrix (Fin n) (Fin n) R[X]) =
      Matrix.adjugate (charmatrix A) * charmatrix A :=
    (adjugate_mul _).symm
  -- Step 2: rewrite both sides as polynomials whose coefficients are matrices. The matrix
  -- `t·I - A` becomes the polynomial `X - C A`.
  apply_fun matPolyEquiv at h
  rw [map_mul, matPolyEquiv_charmatrix] at h
  -- Step 3: substitute `A` for the variable, with `A` written to the right of each coefficient.
  -- A product `B(t) · (t - A)` then telescopes to `0`.
  apply_fun fun p => p.eval A at h
  rw [eval_mul_X_sub_C] at h
  -- Step 4: on the left, substituting `A` into the matrix-coefficient form of `p(t) · I`
  -- gives exactly `p(A)`.
  rw [matPolyEquiv_smul_one, eval_map] at h
  exact h

end Tau.cayley_hamilton
