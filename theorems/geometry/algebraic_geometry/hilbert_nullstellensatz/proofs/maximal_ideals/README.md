# Hilbert's Nullstellensatz: proof with maximal ideals

[← Back to the theorem](../../)

> **Proof style: `mathlib`.** The Lean proof applies Mathlib's theorem `MvPolynomial.vanishingIdeal_zeroLocus_eq_radical`, which says $I(V(I)) = \sqrt I$, and only unfolds the two sides into the form of the statement. The human proof below is the one Mathlib follows: maximal ideals are ideals of points, and a radical is an intersection of maximal ideals. Both of these rest on Zariski's lemma, which Mathlib proves through its theory of Jacobson rings.

## Idea

The ideal of polynomials vanishing at a single point $a$ is the **maximal ideal** $\mathfrak m_a = (x_1 - a_1, \ldots, x_n - a_n)$. Over an algebraically closed field, **every** maximal ideal is of this form. So "$f$ vanishes on the zero set of $I$" says that $f$ lies in every maximal ideal containing $I$. The other half of the proof shows that the polynomials lying in every maximal ideal containing $I$ are exactly those with a power in $I$.

![The circle x² + y² = 1 and the tangent line x = 1, whose ideal contains y² but not y.](../../figures/circle_and_tangent.svg)

## Proof

Let $k$ be algebraically closed, $A = k[x_1, \ldots, x_n]$, $I$ an ideal of $A$, and $V = \{ a \in k^n : g(a) = 0 \text{ for all } g \in I \}$ its zero set.

1. **Easy direction.** If $f^m \in I$, then $f(a)^m = 0$ for every $a \in V$, and so $f(a) = 0$, because a field has no nonzero elements with a zero power.
2. **Zariski's lemma** (used as a known result). If a field $L$ is generated as a $k$-algebra by finitely many elements (every element is a polynomial expression in them with coefficients in $k$), then every element of $L$ is algebraic over $k$: it is a root of a nonzero polynomial with coefficients in $k$.
3. **Maximal ideals are points.** Let $\mathfrak m$ be a maximal ideal of $A$. Then $L = A / \mathfrak m$ is a field generated as a $k$-algebra by the classes of $x_1, \ldots, x_n$, so by Step 2 every element of $L$ is algebraic over $k$. As $k$ is algebraically closed, each such element is already in $k$: the map $k \to L$ is onto. Let $a_i \in k$ be the element matching the class of $x_i$. Then each $x_i - a_i$ lies in $\mathfrak m$, so $\mathfrak m_a \subseteq \mathfrak m$, and $\mathfrak m_a$ is already maximal ($A / \mathfrak m_a \cong k$ by evaluation at $a$). Hence $\mathfrak m = \mathfrak m_a$, the ideal of the polynomials vanishing at $a$.
4. **The radical is an intersection of maximal ideals.** For an ideal $I$ of $A$,
   $$\sqrt I = \bigcap_{\mathfrak m \supseteq I \text{ maximal}} \mathfrak m.$$
   The inclusion $\subseteq$ holds in any ring: if $f^m \in I \subseteq \mathfrak m$, then $f \in \mathfrak m$, because $\mathfrak m$ is prime. The inclusion $\supseteq$ is the special feature of polynomial rings over a field (they are *Jacobson rings*). If $f \notin \sqrt I$, the ring $A[1/f]$ obtained by allowing division by $f$ is not trivial modulo $I$, so it has a maximal ideal; Zariski's lemma (Step 2) shows that this ideal comes from a maximal ideal $\mathfrak m$ of $A$ that contains $I$ but not $f$.
5. **Hard direction.** Let $f$ vanish on $V$. Take a maximal ideal $\mathfrak m \supseteq I$. By Step 3, $\mathfrak m = \mathfrak m_a$ for a point $a$. Every $g \in I$ lies in $\mathfrak m_a$, so $g(a) = 0$: the point $a$ is in $V$. Hence $f(a) = 0$, that is $f \in \mathfrak m_a = \mathfrak m$. So $f$ lies in every maximal ideal containing $I$, and by Step 4, $f \in \sqrt I$: some power $f^m$ lies in $I$. ∎

Example (the figure): $I = (x^2 + y^2 - 1, x - 1)$ in $\mathbb{C}[x, y]$. The only maximal ideal containing $I$ is $\mathfrak m_{(1, 0)} = (x - 1, y)$, so the polynomials vanishing on $V = \{(1, 0)\}$ are those in $(x - 1, y)$. For $f = y$, the power $f^2 = y^2$ lies in $I$.

## How the Lean proof follows it

In Lean, `MvPolynomial.zeroLocus k I` is the zero set $V$, `MvPolynomial.vanishingIdeal k V` is the ideal $I(V)$ of polynomials vanishing on it, and `I.radical` is $\sqrt I$.

| Part | In `Proof.lean` | Main Lean tools |
|---|---|---|
| Steps 1–5 | `h`: Mathlib's theorem $I(V(I)) = \sqrt I$ | `MvPolynomial.vanishingIdeal_zeroLocus_eq_radical` |
| Step 1 | Inside Mathlib | `MvPolynomial.radical_le_vanishingIdeal_zeroLocus` |
| Steps 2–3 | Inside Mathlib: the quotient by a maximal ideal is algebraic over $k$ (Jacobson rings) and embeds into $k$, which gives the point | `MvPolynomial.eq_vanishingIdeal_singleton_of_isMaximal`, `MvPolynomial.comp_C_integral_of_surjective_of_isJacobsonRing`, `IsAlgClosed.lift` |
| Step 4 | Inside Mathlib | `Ideal.radical_eq_jacobson` |
| Translation | `hf`: $f \in \sqrt I$ means $\exists m, f^m \in I$; then `rw` and `simp only` unfold membership in $I(V)$ and in $V$, and `rfl` matches Mathlib's evaluation `aeval x` with `eval x` | `MvPolynomial.mem_vanishingIdeal_iff`, `MvPolynomial.mem_zeroLocus_iff` |

[View the Lean proof](Proof.lean)
