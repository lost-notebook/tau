# Riemann hypothesis

<!-- BEGIN GENERATED: badges -->
> **Statement only: not proven in this library.** Posed by Riemann in 1859. In November 2026 Levent Alpöge released a formal proof in Lean (about 17 million lines), which the Lean FRO and the Mathlib Initiative endorsed after confirming that it proves Mathlib's statement of the hypothesis. That proof is not part of this library, so here the hypothesis is stated, not proved.

**Level:** [7 · Research](../../../../levels/level-7.md) · **Areas:** [Analytic number theory](../../../../categories/analytic_number_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

Apart from the "trivial zeros" $-2, -4, -6, \ldots$, every zero of the Riemann zeta function has real part $\tfrac12$.

$$
\zeta(s) = 0 \ \text{ and } \ s \notin \{-2, -4, -6, \ldots\} \quad\Longrightarrow\quad \operatorname{Re}(s) = \tfrac12 .
$$

**Status:** the hypothesis is now proved. In November 2026 Levent Alpöge released a formal proof in Lean, and the Lean FRO and the Mathlib Initiative endorsed it after confirming that it proves Mathlib's statement of the hypothesis (sources below). That proof is **not part of this library**: here the hypothesis is stated precisely, not proved.

## What it means

**The zeta function.** For a number $s$ greater than 1, the Riemann zeta function is the sum

$$
\zeta(s) = 1 + \frac{1}{2^s} + \frac{1}{3^s} + \frac{1}{4^s} + \cdots
$$

For example, $\zeta(2) = 1 + \frac14 + \frac19 + \cdots = \frac{\pi^2}{6}$: this is the [Basel problem](../../../analysis/sequences_and_series/basel_problem/), solved by Euler. The same formula works for complex numbers $s$ whose real part is greater than 1. Euler also found that the sum equals a product over the primes,

$$
\zeta(s) = \frac{1}{1 - 2^{-s}} \cdot \frac{1}{1 - 3^{-s}} \cdot \frac{1}{1 - 5^{-s}} \cdot \frac{1}{1 - 7^{-s}} \cdots
$$

which is why zeta knows about primes: multiplying out the product produces each term $1/n^s$ exactly once, because each $n$ factors into primes in exactly one way.

**Extending it.** The sum diverges when the real part of $s$ is 1 or less, but there is exactly one way to extend $\zeta$ to a well-behaved (analytic) function on all complex numbers except $s = 1$, where it blows up (a **pole**). The extension satisfies a symmetry, the *functional equation*, relating $\zeta(s)$ and $\zeta(1 - s)$.

**Trivial zeros.** The functional equation forces $\zeta(-2) = \zeta(-4) = \zeta(-6) = \cdots = 0$. These are the **trivial zeros**. Apart from them, all zeros lie in the **critical strip**, where the real part is between 0 and 1. They are symmetric about the **critical line**, real part $\tfrac12$. The hypothesis says they all lie *on* that line. The first ones are $\tfrac12 \pm 14.135\,i$, $\tfrac12 \pm 21.022\,i$ and $\tfrac12 \pm 25.011\,i$ (rounded):

![The complex plane with the trivial zeros −2, −4, −6, −8 on the negative real axis, the pole at 1, the shaded critical strip between real parts 0 and 1, the dashed critical line at real part 1/2, and the first six nontrivial zeros on it](figures/zeros.svg)

**Why primes care.** Riemann introduced the hypothesis in his 1859 paper on counting primes. His *explicit formula* writes the number of primes up to $x$, $\pi(x)$, as a main term plus a sum of waves, one for each nontrivial zero. The size of each wave depends on the real part of its zero. If all real parts are $\tfrac12$, the primes stay as close to their expected count as possible. Precisely, the hypothesis implies (von Koch; Schoenfeld's explicit form)

$$
|\pi(x) - \operatorname{li}(x)| < \frac{1}{8\pi} \sqrt{x} \, \log x \qquad \text{for all } x \ge 2657,
$$

where $\operatorname{li}(x) = \int_0^x \frac{dt}{\ln t}$ is the standard estimate for $\pi(x)$.

## Why it matters

It describes how regularly the primes are spread out, and many results in number theory were proved "assuming the Riemann hypothesis" or one of its generalizations. It is part of Hilbert's eighth problem and one of the Clay Institute's Millennium Prize Problems. Its generalization to Dirichlet L-functions (the functions behind [Dirichlet's theorem on primes in arithmetic progressions](../dirichlet_primes_in_ap/)) has applications of its own; for example, Hardy and Littlewood showed in 1917 that it implies a precise sense in which primes of the form $4k + 3$ are more common than primes of the form $4k + 1$.

## What is known

**Classical results (before 2026).**

- **No zeros on the edge of the strip:** Hadamard and de la Vallée-Poussin proved in 1896 that $\zeta$ has no zeros with real part 1, which gave the first proofs of the prime number theorem.
- **Many zeros on the line:** Hardy proved in 1914 that infinitely many zeros lie on the critical line. Selberg (1942) showed a positive proportion do, improved to one-third (Levinson, 1974), two-fifths (Conrey, 1989) and five-twelfths (2020).
- **Computer checks:** every zero with imaginary part between $-3.0001753328 \times 10^{12}$ and $3.0001753328 \times 10^{12}$ lies on the critical line (Platt and Trudgian).

**The 2026 proof.** On 20 November 2026 Levent Alpöge, a mathematician at Anthropic, released a formal proof in Lean of the Riemann hypothesis and of its generalization to Dirichlet L-functions, developed with the help of the AI model Claude. According to the sources:

- the original proof has about 17 million lines of Lean; a team at Anthropic released a much shorter version (about 76,000 lines) on 25 November 2026;
- Lean's kernel and independent proof checkers accepted it, and Andrew Sutherland (MIT) and Michael Rubinstein (Waterloo) checked it, finding that it uses only Lean's three standard axioms;
- the Lean FRO and the Mathlib Initiative jointly endorsed it, after comparison tools confirmed that the theorem proved is Mathlib's statement `RiemannHypothesis`, the same statement as below;
- no natural-language proof came with the release (Michael Rubinstein has since released an outline of the shortened proof and a guide to the original one), and as of November 2026 the proof is not yet fully understood by mathematicians;
- the analogous hypothesis for the zeta functions of all number fields (the "extended" Riemann hypothesis) remains open.

## Proofs

**None in this library.** This is a *statement-only* entry: the statement below is checked by Lean, but this library gives no proof of it. A proof exists in Lean (see above), but it is far too large to include, it is not part of Mathlib, and this library prefers proofs that follow a human explanation, while this proof is not yet fully understood by mathematicians. Nothing else in the library depends on this statement.

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ s : ℂ, riemannZeta s = 0 → (¬∃ n : ℕ, s = -2 * (n + 1)) → s ≠ 1 → s.re = 1 / 2
```

Read in plain English:

- `∀ s : ℂ,` "for every complex number $s$",
- `riemannZeta s = 0 →` "if $\zeta(s) = 0$" (`riemannZeta` is Mathlib's zeta function, already extended to all complex numbers),
- `(¬∃ n : ℕ, s = -2 * (n + 1)) →` "and $s$ is not $-2(n + 1)$ for any natural number $n$", that is, $s$ is not one of the trivial zeros $-2, -4, -6, \ldots$,
- `s ≠ 1 →` "and $s \ne 1$",
- `s.re = 1 / 2` "then the real part of $s$ is $\tfrac12$".

This is exactly Mathlib's definition `RiemannHypothesis`, written out; Lean accepts the two as the same by unfolding the definition. Two details:

- **Why `s ≠ 1`:** in Lean every function needs a value everywhere, so Mathlib gives `riemannZeta 1` a value at the pole, namely $(\gamma - \log 4\pi)/2$ (Mathlib's `riemannZeta_one`), which is not 0. So the condition $s \ne 1$ excludes nothing that matters; it just keeps the statement independent of that convention.
- **Zeros outside the strip:** the statement speaks about all zeros, not only those in the critical strip. That is the same thing, because it is known that there are no zeros with real part $\ge 1$ and none with real part $\le 0$ other than the trivial ones. Mathlib proves that the trivial zeros are zeros (`riemannZeta_neg_two_mul_nat_add_one`), so the statement is not vacuous.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [Basel problem](../../../analysis/sequences_and_series/basel_problem/README.md) · [Dirichlet's theorem on primes in arithmetic progressions](../dirichlet_primes_in_ap/README.md)
- **Wanted (not in the library yet):** The prime number theorem: the number of primes up to x is asymptotic to x / ln x (Hadamard and de la Vallée-Poussin, 1896)
- **Wanted (not in the library yet):** The zeta function has no zeros on the line Re(s) = 1
- **Wanted (not in the library yet):** The generalized Riemann hypothesis for Dirichlet L-functions
<!-- END GENERATED: connections -->

## Sources

- [Wikipedia: Riemann hypothesis](https://en.wikipedia.org/wiki/Riemann_hypothesis): the statement, the zeta function, its Euler product and link with the Basel problem, trivial zeros and the critical strip and line, the first zeros, Riemann's explicit formula and the bound on $\pi(x) - \operatorname{li}(x)$, the classical partial results and computer checks, and Alpöge's 2026 Lean proof, its checks and endorsement, and its status
- [MathWorld: Riemann Hypothesis](https://mathworld.wolfram.com/RiemannHypothesis.html): the statement, and Alpöge's 2026 Lean proof, the Lean FRO and Mathlib Initiative statement that it proves Mathlib's statement, the axiom checks, its extension to Dirichlet L-functions, and that the extended hypothesis for number fields remains open
- [Mathlib documentation: `Mathlib.NumberTheory.LSeries.RiemannZeta`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/NumberTheory/LSeries/RiemannZeta.html): Mathlib's definition `RiemannHypothesis`, the trivial zeros and the functional equation
