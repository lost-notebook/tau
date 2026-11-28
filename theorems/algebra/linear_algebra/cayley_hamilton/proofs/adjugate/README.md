# Cayley–Hamilton theorem: adjugate matrix proof

[← Back to the theorem](../../)

## Idea

The **adjugate** of a square matrix $M$ is a matrix $\operatorname{adj}(M)$ with $\operatorname{adj}(M)\, M = \det(M)\, I$. Apply this to $M = tI - A$, whose determinant is $p(t)$: then $B(t)\,(tI - A) = p(t)\, I$ with $B(t) = \operatorname{adj}(tI - A)$. Now read both sides as polynomials in $t$ whose coefficients are matrices, and substitute $A$ for $t$. The factor $tI - A$ makes the left side cancel, and the right side becomes $p(A)$.

## Proof

Let $A$ be an $n \times n$ matrix over a commutative ring, and $p(t) = \det(tI - A) = c_n t^n + \cdots + c_1 t + c_0$ (with $c_n = 1$).

1. **The adjugate identity.** For any square matrix $M$ with entries in a commutative ring, the adjugate $\operatorname{adj}(M)$ is the transpose of the matrix of cofactors (signed $(n-1) \times (n-1)$ determinants), and $\operatorname{adj}(M)\, M = \det(M)\, I$; this is the cofactor expansion of the determinant, written for all rows at once. The entries of $tI - A$ are polynomials in $t$, which form a commutative ring, so with $B(t) = \operatorname{adj}(tI - A)$:
   $$B(t)\,(tI - A) = p(t)\, I.$$
2. **Polynomials with matrix coefficients.** Each entry of $B(t)$ is a polynomial in $t$, so $B(t)$ can be written as $B(t) = B_0 + t B_1 + t^2 B_2 + \cdots$ with ordinary matrices $B_k$. In the same way $tI - A = t I + (-A)$ and $p(t) I = c_0 I + t\, c_1 I + \cdots + t^n c_n I$. The identity of Step 1 is then an equation between two polynomials with matrix coefficients: the coefficients of each power $t^k$ agree. Comparing them gives
   $$-B_0 A = c_0 I, \qquad B_{k-1} - B_k A = c_k I \quad (k \ge 1).$$
3. **Substitute $A$, on the right.** For a polynomial $Q(t) = Q_0 + t Q_1 + t^2 Q_2 + \cdots$ with matrix coefficients, let $Q(A) = Q_0 + Q_1 A + Q_2 A^2 + \cdots$, always putting the power of $A$ to the **right** of the coefficient. (Matrices don't commute, so the side matters.) Multiply the equations of Step 2 by $A^k$ on the right and add them up. The left sides cancel in pairs:
   $$-B_0 A + (B_0 A - B_1 A^2) + (B_1 A^2 - B_2 A^3) + \cdots + B_{n-1} A^n = 0.$$
   In other words: substituting $A$ into $B(t)\,(tI - A)$ gives $0$.
4. **The right side is $p(A)$.** The right sides add up to $c_0 I + c_1 A + \cdots + c_n A^n = p(A)$. So $p(A) = 0$. ∎

**Example.** For $A = \begin{pmatrix} 1 & 2 \\ 3 & 4 \end{pmatrix}$, $p(t) = t^2 - 5t - 2$ and
$$\operatorname{adj}(tI - A) = \begin{pmatrix} t - 4 & 2 \\ 3 & t - 1 \end{pmatrix} = t\, I + \begin{pmatrix} -4 & 2 \\ 3 & -1 \end{pmatrix},$$
so $B_1 = I$ and $B_0 = \begin{pmatrix} -4 & 2 \\ 3 & -1 \end{pmatrix}$. The equations of Step 2 are $-B_0 A = -2I$, $B_0 - B_1 A = -5I$ and $B_1 = I$, and they check out: $B_0 A = \begin{pmatrix} 2 & 0 \\ 0 & 2 \end{pmatrix}$ and $B_0 - A = \begin{pmatrix} -5 & 0 \\ 0 & -5 \end{pmatrix}$.

## How the Lean proof follows it

In Lean, `charmatrix A` is the matrix $tI - A$ with entries in the polynomial ring `R[X]` (Lean calls the variable `X`), and `A.charpoly` is its determinant. The steps are the same as in Mathlib's own proof of the theorem, `Matrix.aeval_self_charpoly`, which is not called here.

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `h : A.charpoly • 1 = Matrix.adjugate (charmatrix A) * charmatrix A` | `Matrix.adjugate_mul` |
| 2 | `apply_fun matPolyEquiv at h`: `matPolyEquiv` turns a matrix of polynomials into a polynomial with matrix coefficients (and preserves products); `charmatrix A` becomes `X - C A` | `matPolyEquiv`, `map_mul`, `matPolyEquiv_charmatrix` |
| 3 | `apply_fun fun p => p.eval A at h`, then `eval_mul_X_sub_C`: substituting `A` (on the right) into any product `Q * (X - C A)` gives `0` | `Polynomial.eval`, `Polynomial.eval_mul_X_sub_C` |
| 4 | the left side `matPolyEquiv (p • 1)` is `p` with each coefficient `c` replaced by `c • I`; substituting `A` gives `aeval A p` | `matPolyEquiv_smul_one`, `Polynomial.eval_map` |

Step 2 in Lean does not compare coefficients one by one: it treats the whole identity as one equation between polynomials with matrix coefficients. Step 3 is then a single lemma, `eval_mul_X_sub_C`, proved in Mathlib in one line: $Q(t)\, t$ and $Q(t)\, A$ both become $Q(A)\, A$ after substitution (the second because $A$ commutes with itself), so their difference becomes $0$. That is the telescoping of Step 3 in compact form. The adjugate identity (Step 1) is taken from Mathlib (`Matrix.adjugate_mul`), proved there from the cofactor expansion of the determinant.

[View the Lean proof](Proof.lean)
