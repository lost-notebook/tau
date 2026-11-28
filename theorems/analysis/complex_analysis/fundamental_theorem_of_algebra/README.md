# Fundamental theorem of algebra

<!-- BEGIN GENERATED: badges -->
**Level:** [5 · Upper undergraduate](../../../../levels/level-5.md) · **Areas:** [Complex analysis](../../../../categories/complex_analysis.md) · [Polynomials](../../../../categories/polynomials.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

Every polynomial with complex coefficients that is not constant has a complex root.

$$
p(z) = a_n z^n + \cdots + a_1 z + a_0, \quad n \ge 1, \ a_n \ne 0 \quad \Longrightarrow \quad p(z) = 0 \text{ for some } z \in \mathbb{C}
$$

## What it means

A **complex number** has the form $x + y i$ with real $x, y$ and $i^2 = -1$; we can picture it as the point $(x, y)$ of the plane. Its **absolute value** $|x + yi| = \sqrt{x^2 + y^2}$ is its distance from $0$.

Over the real numbers, some polynomials have no root: $x^2 + 1 > 0$ for every real $x$. The complex numbers were invented to fix this one equation, by adding $i$ with $i^2 = -1$. The theorem says that nothing more is needed: **every** non-constant polynomial, even one whose coefficients are themselves complex, has a root among the complex numbers.

Examples:

- $z^2 + 1$ has the roots $i$ and $-i$.
- $z^2 + 2z + 5$ has the roots $-1 \pm 2i$, from the [quadratic formula](../../../algebra/elementary_algebra/quadratic_formula/) with the square root of $-16$ taken as $4i$.
- $z^3 - 1$ has the roots $1$ and $-\frac{1}{2} \pm \frac{\sqrt 3}{2} i$, the corners of an equilateral triangle on the unit circle.
- $z^5 - z - 1$ has no formula for its roots in terms of square roots, cube roots and so on, but the theorem still guarantees that roots exist.

Dividing out a root $z_1$ leaves a polynomial of degree $n - 1$, which again has a root, and so on. So a polynomial of degree $n$ splits into $n$ factors $a_n (z - z_1)(z - z_2) \cdots (z - z_n)$.

## Why it matters

It is the reason the complex numbers are the natural home for algebra: every polynomial equation can be solved there, so the field $\mathbb{C}$ is "algebraically closed". In linear algebra it gives every square complex matrix an eigenvalue (a root of its characteristic polynomial), which is the starting point for diagonalization and the Jordan form. Despite its name, it cannot be proved by algebra alone: every proof needs some analysis, at least the [intermediate value theorem](../../real_analysis/intermediate_value_theorem/) for real polynomials, which rests on the completeness of the real numbers. Jean d'Alembert tried to prove it in 1746, Carl Friedrich Gauss gave a proof with a gap in 1799, and Jean-Robert Argand published the first rigorous proof in 1806.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Minimum modulus proof (d'Alembert's lemma)](proofs/minimum_modulus/) | $\lvert p \rvert$ has a smallest value somewhere; at a point where $p \ne 0$ a small step in a well-chosen direction makes $\lvert p \rvert$ smaller, so the smallest value is $0$ | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ p : Polynomial ℂ, 0 < p.degree → ∃ z : ℂ, p.IsRoot z
```

Read in plain English:

- `∀ p : Polynomial ℂ,` "for every polynomial `p` in one variable with complex coefficients",
- `0 < p.degree →` "if the degree of `p` is greater than 0", that is, if `p` is not constant. In Mathlib the degree of a nonzero constant is 0 and the degree of the zero polynomial is $-\infty$ (written `⊥`), so this hypothesis excludes exactly the constant polynomials. It matters: a nonzero constant such as $p(z) = 5$ has no root,
- `∃ z : ℂ, p.IsRoot z` "then there is a complex number `z` that is a root of `p`": `p.IsRoot z` means that `p` evaluated at `z` is 0.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [Extreme value theorem](../../real_analysis/extreme_value_theorem/README.md) · [Hilbert's Nullstellensatz](../../../geometry/algebraic_geometry/hilbert_nullstellensatz/README.md) · [The quadratic formula](../../../algebra/elementary_algebra/quadratic_formula/README.md)
- **Wanted (not in the library yet):** Every complex polynomial of degree n is a constant times a product of n factors z − zᵢ
- **Wanted (not in the library yet):** Every polynomial with real coefficients factors into real polynomials of degree 1 and 2
- **Wanted (not in the library yet):** Liouville's theorem: a bounded function that is complex differentiable on the whole plane is constant
- **Wanted (not in the library yet):** A polynomial of degree n has at most n roots
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Fundamental Theorem of Algebra](https://proofwiki.org/wiki/Fundamental_Theorem_of_Algebra): statement, the elementary (minimum modulus) proof, other proofs, the name d'Alembert's theorem
- [Wikipedia: Fundamental theorem of algebra](https://en.wikipedia.org/wiki/Fundamental_theorem_of_algebra): statement, the minimum modulus argument, the proof with Liouville's theorem, history
