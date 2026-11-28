# Cayley–Hamilton theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [5 · Upper undergraduate](../../../../levels/level-5.md) · **Areas:** [Linear algebra](../../../../categories/linear_algebra.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

Every square matrix is a root of its own characteristic polynomial: if $p(t) = \det(t I - A)$, then $p(A) = 0$.

$$
p(t) = \det(t I - A) = t^n + c_{n-1} t^{n-1} + \cdots + c_1 t + c_0 \quad \Longrightarrow \quad A^n + c_{n-1} A^{n-1} + \cdots + c_1 A + c_0 I = 0
$$

## What it means

For an $n \times n$ matrix $A$, the **characteristic polynomial** $p(t) = \det(t I - A)$ is a polynomial of degree $n$ in the variable $t$ (here $I$ is the identity matrix). Its roots are the eigenvalues of $A$. The theorem says: replace $t$ by the matrix $A$ itself, each power $t^k$ by the matrix power $A^k$, and the constant term $c_0$ by $c_0 I$. The result is the zero matrix.

Example: for

$$
A = \begin{pmatrix} 1 & 2 \\ 3 & 4 \end{pmatrix}, \qquad
p(t) = \det \begin{pmatrix} t - 1 & -2 \\ -3 & t - 4 \end{pmatrix} = (t - 1)(t - 4) - 6 = t^2 - 5t - 2.
$$

And indeed

$$
A^2 - 5A - 2I = \begin{pmatrix} 7 & 10 \\ 15 & 22 \end{pmatrix} - \begin{pmatrix} 5 & 10 \\ 15 & 20 \end{pmatrix} - \begin{pmatrix} 2 & 0 \\ 0 & 2 \end{pmatrix} = \begin{pmatrix} 0 & 0 \\ 0 & 0 \end{pmatrix}.
$$

For every $2 \times 2$ matrix the theorem reads $A^2 - (\operatorname{trace} A)\, A + (\det A)\, I = 0$, which can be checked by direct calculation. For larger matrices direct calculation quickly becomes hopeless, and a real proof is needed.

**A tempting wrong proof.** "Put $t = A$ in $\det(tI - A)$ to get $\det(A - A) = \det(0) = 0$." This mixes up two different things: $p(A)$ is an $n \times n$ matrix, while $\det(\ldots)$ is a single number. The substitution has to happen in the polynomial $p(t)$ after the determinant has been expanded, and that is what the theorem is about.

## Why it matters

It says that the powers $A^n, A^{n+1}, \ldots$ can all be written using only $I, A, \ldots, A^{n-1}$: in the example, $A^2 = 5A + 2I$, so $A^3 = 5A^2 + 2A = 27A + 10I$, and so on. This gives formulas for the inverse ($A^{-1} = \frac{1}{2}(A - 5I)$ in the example, since $A(A - 5I) = 2I$), is used to compute functions of matrices such as $e^A$, and shows that the minimal polynomial of a matrix divides its characteristic polynomial. It holds over every commutative ring, not just the real or complex numbers, which makes it a basic tool in commutative algebra too. William Rowan Hamilton proved a special case in 1853 (for quaternions), Arthur Cayley stated it in 1858 and checked it for $2 \times 2$ matrices, and Ferdinand Frobenius gave the first general proof in 1878.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Adjugate matrix proof](proofs/adjugate/) | $\operatorname{adj}(tI - A)\,(tI - A) = p(t)\, I$; viewed as polynomials with matrix coefficients, substituting $A$ makes the left side cancel and turns the right side into $p(A)$ | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (R : Type) [CommRing R] (n : ℕ) (A : Matrix (Fin n) (Fin n) R),
    Polynomial.aeval A (Matrix.charpoly A) = 0
```

Read in plain English:

- `∀ (R : Type) [CommRing R]` "for every commutative ring `R`" (a number system with addition, subtraction and a commutative multiplication, such as the integers, the real numbers, the complex numbers, or the integers modulo $m$),
- `(n : ℕ) (A : Matrix (Fin n) (Fin n) R)` "every natural number `n` and every $n \times n$ matrix `A` with entries in `R`" (`Fin n` is the set $\{0, 1, \ldots, n - 1\}$, used to number the rows and columns),
- `Matrix.charpoly A` "the characteristic polynomial of `A`". Mathlib defines it as the determinant of `charmatrix A`, the matrix $t I - A$ with polynomial entries,
- `Polynomial.aeval A (…)` "evaluate the polynomial at the matrix `A`": each $t^k$ becomes $A^k$ and each coefficient $c$ becomes $c I$,
- `= 0` "gives the zero matrix".

The case $n = 0$ is allowed and harmless: there is only one $0 \times 0$ matrix, and it is zero.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [Spectral theorem](../spectral_theorem/README.md)
- **Wanted (not in the library yet):** The adjugate identity: adj(M) · M = M · adj(M) = det(M) · I for every square matrix M over a commutative ring
- **Wanted (not in the library yet):** The characteristic polynomial of an n × n matrix has degree n, with coefficients −trace(A) at tⁿ⁻¹ and (−1)ⁿ det(A) at t⁰
- **Wanted (not in the library yet):** Over a field, the minimal polynomial of a matrix divides its characteristic polynomial
- **Wanted (not in the library yet):** The eigenvalues of a matrix are the roots of its characteristic polynomial
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Cayley-Hamilton Theorem](https://proofwiki.org/wiki/Cayley-Hamilton_Theorem): statement over a commutative ring with unity
- [Wikipedia: Cayley–Hamilton theorem](https://en.wikipedia.org/wiki/Cayley%E2%80%93Hamilton_theorem): statement, the adjugate proof, why the "substitute $t = A$" argument is wrong, history
