# Hilbert's Nullstellensatz

<!-- BEGIN GENERATED: badges -->
**Level:** [6 · Graduate](../../../../levels/level-6.md) · **Areas:** [Algebraic geometry](../../../../categories/algebraic_geometry.md) · [Rings and modules](../../../../categories/ring_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

Over an algebraically closed field $k$, a polynomial $f$ vanishes at every common zero of the polynomials in an ideal $I \subseteq k[x_1, \ldots, x_n]$ exactly when some power of $f$ lies in $I$:

$$
\big( f(a) = 0 \text{ for every } a \in k^n \text{ with } g(a) = 0 \text{ for all } g \in I \big) \iff f^m \in I \text{ for some } m.
$$

In the usual notation, $I(V(I)) = \sqrt{I}$.

## What it means

A system of polynomial equations $g_1 = 0, \ldots, g_r = 0$ in $n$ unknowns has a set of solutions $V \subseteq k^n$, its **zero set**. It is unchanged if we add any combination $h_1 g_1 + \cdots + h_r g_r$ with polynomial coefficients $h_i$, so it really belongs to the **ideal** $I = (g_1, \ldots, g_r)$ of all such combinations. The question is: which polynomials $f$ vanish on all of $V$?

- Every $f \in I$ does.
- If $f^m \in I$, then $f^m$ vanishes on $V$, so $f$ does too: a power of a number is 0 only when the number is 0.

The Nullstellensatz ("theorem of zeros") says that **there are no others**: over an algebraically closed field such as $\mathbb{C}$, every polynomial vanishing on $V$ has a power in $I$. The set $\sqrt{I} = \{ f : f^m \in I \text{ for some } m \}$ is the **radical** of $I$.

Example: the circle $x^2 + y^2 = 1$ and its tangent line $x = 1$ meet only at $(1, 0)$ (also over $\mathbb{C}$: putting $x = 1$ leaves $y^2 = 0$).

![The circle x² + y² = 1 and the tangent line x = 1 meet only at (1, 0). The polynomial y vanishes there but is not in the ideal I = (x² + y² − 1, x − 1); its square is.](figures/circle_and_tangent.svg)

The polynomial $f = y$ vanishes at this point, but $y$ is not in $I = (x^2 + y^2 - 1, \; x - 1)$: setting $x = 1$ turns $I$ into the polynomials in $y$ divisible by $y^2$. Its square is in $I$, as the theorem predicts: $y^2 = (x^2 + y^2 - 1) - (x + 1)(x - 1)$. The power is needed because the line touches the circle "twice" at that point.

Why "algebraically closed": over $\mathbb{R}$, the equation $x^2 + 1 = 0$ has no solutions, so every polynomial, even $f = 1$, vanishes at all of them; but no power of 1 lies in the ideal $(x^2 + 1)$. Over $\mathbb{C}$ this cannot happen. For one variable over $\mathbb{C}$, the theorem contains the [fundamental theorem of algebra](../../../analysis/complex_analysis/fundamental_theorem_of_algebra/): if a non-constant $p$ had no root, then $f = 1$ would vanish on its (empty) zero set, so $1 \in (p)$, which is impossible.

## Why it matters

It is the dictionary between algebra and geometry that starts algebraic geometry: zero sets of polynomial systems over an algebraically closed field correspond exactly to radical ideals, points correspond to maximal ideals, and geometric questions become questions about ideals. Together with [Hilbert's basis theorem](../../../algebra/ring_theory/hilbert_basis_theorem/), which says that every such system is equivalent to a finite one, it is the foundation on which the subject was built. Hilbert proved it in 1893, in his second major paper on invariant theory.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Proof with maximal ideals](proofs/maximal_ideals/) | Every maximal ideal is the ideal of a point (from Zariski's lemma), and the radical of $I$ is the intersection of the maximal ideals containing $I$ | mathlib |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (k : Type) [Field k] [IsAlgClosed k] (n : ℕ) (I : Ideal (MvPolynomial (Fin n) k))
    (f : MvPolynomial (Fin n) k),
    (∀ x : Fin n → k, (∀ g ∈ I, MvPolynomial.eval x g = 0) → MvPolynomial.eval x f = 0) ↔
      ∃ m : ℕ, f ^ m ∈ I
```

Read in plain English:

- `∀ (k : Type) [Field k] [IsAlgClosed k]` "for every algebraically closed field $k$" (every non-constant polynomial in one variable over $k$ has a root in $k$),
- `(n : ℕ) (I : Ideal (MvPolynomial (Fin n) k))` "every number of variables $n$ and every ideal $I$ of the polynomial ring $k[x_1, \ldots, x_n]$". Mathlib's `MvPolynomial (Fin n) k` has one variable for each element of `Fin n` $= \{0, \ldots, n - 1\}$,
- `(f : MvPolynomial (Fin n) k)` "and every polynomial $f$ in the same variables",
- `∀ x : Fin n → k, (∀ g ∈ I, MvPolynomial.eval x g = 0) → MvPolynomial.eval x f = 0` "$f$ is 0 at every point $x \in k^n$ where all the polynomials in $I$ are 0". A point is given by its $n$ coordinates, a function `Fin n → k`, and `MvPolynomial.eval x g` is the value $g(x)$,
- `↔ ∃ m : ℕ, f ^ m ∈ I` "exactly when some power $f^m$ lies in $I$".

The power $m = 0$ is allowed: $f^0 = 1 \in I$ means that $I$ is the whole ring, and then the polynomials in $I$ (including 1) have no common zero, so both sides hold for every $f$. The statement is the "strong" Nullstellensatz; the "weak" one (a proper ideal has a common zero) is the case $f = 1$.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [Fundamental theorem of algebra](../../../analysis/complex_analysis/fundamental_theorem_of_algebra/README.md) · [Hilbert's basis theorem](../../../algebra/ring_theory/hilbert_basis_theorem/README.md)
- **Wanted (not in the library yet):** Weak Nullstellensatz: over an algebraically closed field k, every maximal ideal of k[x₁, …, xₙ] is (x₁ − a₁, …, xₙ − aₙ) for a point a of kⁿ
- **Wanted (not in the library yet):** Zariski's lemma: a field that is finitely generated as an algebra over a field k is a finite extension of k
- **Wanted (not in the library yet):** The Nullstellensatz gives an order-reversing bijection between algebraic sets in kⁿ and radical ideals of k[x₁, …, xₙ]
<!-- END GENERATED: connections -->

## Sources

- [Wikipedia: Hilbert's Nullstellensatz](https://en.wikipedia.org/wiki/Hilbert%27s_Nullstellensatz): the statement, the weak form and Zariski's lemma, the link with the fundamental theorem of algebra, history
- [ProofWiki: Hilbert's Nullstellensatz](https://proofwiki.org/wiki/Hilbert%27s_Nullstellensatz): the statement and a proof with maximal ideals
- [MathWorld: Hilbert's Nullstellensatz](https://mathworld.wolfram.com/HilbertsNullstellensatz.html): the form "a power of $f$ lies in $I$", and the weak form
