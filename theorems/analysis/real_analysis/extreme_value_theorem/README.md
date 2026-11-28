# Extreme value theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [5 · Upper undergraduate](../../../../levels/level-5.md) · **Areas:** [Real analysis and calculus](../../../../categories/real_analysis.md) · [General topology](../../../../categories/general_topology.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

A function that is continuous on a closed interval $[a, b]$ has a largest value and a smallest value there.

$$
\text{there are } c, d \in [a, b] \text{ with } f(d) \le f(x) \le f(c) \text{ for every } x \in [a, b]
$$

## What it means

The largest value $f(c)$ is the **maximum** of $f$ on $[a, b]$, and the smallest value $f(d)$ is the **minimum**. The theorem says both are actually reached, at some points $c$ and $d$ of the interval. They can be inside the interval or at its ends.

![The graph of a continuous function on [a, b], with its largest value at a point c inside the interval and its smallest value at the end point a.](figures/max_min.svg)

Example: $f(x) = x^2 - 2x$ on $[0, 3]$. It equals $(x - 1)^2 - 1$, so its smallest value is $f(1) = -1$, inside the interval, and its largest value is $f(3) = 3$, at the right end.

Every condition is needed:

- **Closed interval.** $f(x) = x$ on the open interval $(0, 1)$ gets as close to 1 as we like, but never reaches it: there is no largest value.
- **Bounded interval.** $f(x) = x$ on $[0, \infty)$ has no largest value at all.
- **Continuity.** On $[0, 1]$, let $f(x) = x$ for $x < 1$ and $f(1) = 0$. The values come closer and closer to 1, but the jump at the end means 1 is never reached.

## Why it matters

Many existence proofs start with "take the point where $f$ is largest". That is how **Rolle's theorem** is proved (a function with equal values at $a$ and $b$ has a highest or lowest point inside, where the tangent is horizontal), and Rolle's theorem gives the [mean value theorem](../mean_value_theorem/). Together with the [intermediate value theorem](../intermediate_value_theorem/), it shows that a continuous function maps $[a, b]$ onto a closed interval $[f(d), f(c)]$. Its general form, "a continuous real function on a compact set has a maximum and a minimum", is used throughout optimization. Bernard Bolzano proved it in the 1830s, but the work stayed unpublished until 1930; the theorem became known through Karl Weierstrass.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Proof with convergent subsequences](proofs/subsequences/) | Points where $f$ comes closer and closer to its least upper bound have a convergent subsequence ([Bolzano–Weierstrass](../bolzano_weierstrass/)); by continuity, $f$ reaches the bound at its limit | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (f : ℝ → ℝ) (a b : ℝ), a ≤ b → ContinuousOn f (Set.Icc a b) →
    (∃ c ∈ Set.Icc a b, ∀ x ∈ Set.Icc a b, f x ≤ f c) ∧
    (∃ d ∈ Set.Icc a b, ∀ x ∈ Set.Icc a b, f d ≤ f x)
```

Read in plain English:

- `∀ (f : ℝ → ℝ) (a b : ℝ),` "for every function `f` from the real numbers to the real numbers, and all real numbers `a`, `b`",
- `a ≤ b →` "if `a` is at most `b`" (so the interval is not empty),
- `ContinuousOn f (Set.Icc a b) →` "and `f` is continuous on the closed interval $[a, b]$" (`Set.Icc a b` is the set of `x` with `a ≤ x ≤ b`). What `f` does outside $[a, b]$ doesn't matter,
- `(∃ c ∈ Set.Icc a b, ∀ x ∈ Set.Icc a b, f x ≤ f c)` "then there is a `c` in $[a, b]$ such that every `x` in $[a, b]$ has `f x ≤ f c`": `f c` is the largest value,
- `∧` "and",
- `(∃ d ∈ Set.Icc a b, ∀ x ∈ Set.Icc a b, f d ≤ f x)` "there is a `d` in $[a, b]$ such that every `x` in $[a, b]$ has `f d ≤ f x`": `f d` is the smallest value.

The hypothesis `a ≤ b` matters: if `a > b`, the interval is empty and there is no point `c` in it at all.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Builds on:** [Bolzano–Weierstrass theorem](../bolzano_weierstrass/README.md)
- **Related:** [Fundamental theorem of algebra](../../complex_analysis/fundamental_theorem_of_algebra/README.md) · [Mean value theorem](../mean_value_theorem/README.md)
- **Wanted (not in the library yet):** Boundedness theorem: a continuous function on [a, b] is bounded
- **Wanted (not in the library yet):** A continuous function on a compact set attains a maximum and a minimum
- **Wanted (not in the library yet):** Heine–Cantor theorem: a continuous function on [a, b] is uniformly continuous
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Extreme Value Theorem](https://proofwiki.org/wiki/Extreme_Value_Theorem): statement for a real function on $[a, b]$, the general version for compact spaces
- [Wikipedia: Extreme value theorem](https://en.wikipedia.org/wiki/Extreme_value_theorem): statement, the boundedness theorem and the proof with the Bolzano–Weierstrass theorem, the examples on $(0, 1]$ and $[0, \infty)$, the use for Rolle's theorem, history
