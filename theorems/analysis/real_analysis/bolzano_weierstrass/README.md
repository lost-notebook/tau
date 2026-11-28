# Bolzano–Weierstrass theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [5 · Upper undergraduate](../../../../levels/level-5.md) · **Areas:** [Real analysis and calculus](../../../../categories/real_analysis.md) · [Sequences and series](../../../../categories/sequences_and_series.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

Every bounded sequence of real numbers has a subsequence that converges.

$$
|u_n| \le M \text{ for all } n \quad \Longrightarrow \quad u_{\varphi(0)}, u_{\varphi(1)}, u_{\varphi(2)}, \ldots \to L \ \text{ for some } \varphi(0) < \varphi(1) < \varphi(2) < \cdots \text{ and some } L
$$

## What it means

A **sequence** $u_0, u_1, u_2, \ldots$ is **bounded** if all its terms stay between $-M$ and $M$ for some number $M$. A **subsequence** keeps some of the terms, infinitely many, in their original order: $u_{\varphi(0)}, u_{\varphi(1)}, u_{\varphi(2)}, \ldots$ with $\varphi(0) < \varphi(1) < \varphi(2) < \cdots$. For example, the terms with even index, $u_0, u_2, u_4, \ldots$, form a subsequence ($\varphi(k) = 2k$). A sequence **converges** to $L$ (tends to $L$) if its terms eventually stay as close to $L$ as we like.

A bounded sequence need not converge. The sequence $u_n = (-1)^n \left(1 + \frac{1}{n+1}\right)$, that is

$$
2,\ -\tfrac{3}{2},\ \tfrac{4}{3},\ -\tfrac{5}{4},\ \tfrac{6}{5},\ \ldots
$$

keeps jumping between positive and negative values, so it has no limit. But it stays between $-2$ and $2$, and the theorem promises a convergent subsequence. Here the terms with even index, $2, \frac{4}{3}, \frac{6}{5}, \ldots$, tend to $1$.

![The first sixteen terms of the sequence; the terms with even index are peaks and tend to 1.](figures/peaks.svg)

Both conditions matter. The unbounded sequence $0, 1, 2, 3, \ldots$ has no convergent subsequence. And on the rational numbers the theorem fails: the decimal approximations $1, 1.4, 1.41, 1.414, \ldots$ of $\sqrt 2$ are bounded fractions, but every subsequence tends to $\sqrt 2$, which is not a fraction.

## Why it matters

It is the standard way to produce a limit when nothing tells us where it is: from any bounded sequence of approximate solutions, pick a convergent subsequence and take its limit. This is how one proves that a continuous function on $[a, b]$ attains a maximum (the extreme value theorem), that such a function is uniformly continuous, and, in topological form, that closed bounded sets are compact. Bernard Bolzano used it in 1817, in his proof of the [intermediate value theorem](../intermediate_value_theorem/), and Karl Weierstrass proved it again about fifty years later and made it a standard tool.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Peak point proof](proofs/peak_points/) | Every sequence has a monotone subsequence (sort indices by whether they are "peaks"), and a bounded monotone sequence converges | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ u : ℕ → ℝ, (∃ M : ℝ, ∀ n, |u n| ≤ M) →
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ L : ℝ, Tendsto (u ∘ φ) atTop (𝓝 L)
```

Read in plain English:

- `∀ u : ℕ → ℝ,` "for every sequence `u` of real numbers" (a sequence is a function from the natural numbers $0, 1, 2, \ldots$ to the reals; `u n` is $u_n$),
- `(∃ M : ℝ, ∀ n, |u n| ≤ M) →` "if there is a real number `M` with $|u_n| \le M$ for every `n`", that is, if the sequence is bounded,
- `∃ φ : ℕ → ℕ, StrictMono φ` "then there is a strictly increasing function `φ` from the natural numbers to themselves" (`StrictMono φ` means `m < n` implies `φ m < φ n`); it picks the indices of the subsequence,
- `∃ L : ℝ,` "and a real number `L`",
- `Tendsto (u ∘ φ) atTop (𝓝 L)` "such that the subsequence `u ∘ φ`, whose `k`-th term is `u (φ k)`, tends to `L` as `k` goes to infinity". `atTop` stands for "as the index grows without bound" and `𝓝 L` for "closer and closer to `L`".

<!-- BEGIN GENERATED: connections -->
## Connections

- **Used by:** [Extreme value theorem](../extreme_value_theorem/README.md)
- **Related:** [Heine–Borel theorem](../../../topology/general_topology/heine_borel/README.md)
- **Wanted (not in the library yet):** Monotone convergence theorem: a bounded monotone sequence of real numbers converges
- **Wanted (not in the library yet):** Every sequence of real numbers has a monotone subsequence (the peak point lemma)
- **Wanted (not in the library yet):** Bolzano–Weierstrass theorem in ℝⁿ: every bounded sequence of points has a convergent subsequence
- **Wanted (not in the library yet):** Every Cauchy sequence of real numbers converges
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Bolzano-Weierstrass Theorem](https://proofwiki.org/wiki/Bolzano-Weierstrass_Theorem): statement, the proof with the peak point lemma and monotone convergence, a proof by halving intervals
- [Wikipedia: Bolzano–Weierstrass theorem](https://en.wikipedia.org/wiki/Bolzano%E2%80%93Weierstrass_theorem): statement, the peak index proof, the nested intervals proof, history
