# Intermediate value theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [5 · Upper undergraduate](../../../../levels/level-5.md) · **Areas:** [Real analysis and calculus](../../../../categories/real_analysis.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

A function that is continuous on $[a, b]$ takes every value between $f(a)$ and $f(b)$ somewhere in $[a, b]$.

$$
f(a) \le y \le f(b) \ \text{ or } \ f(b) \le y \le f(a) \quad \Longrightarrow \quad f(c) = y \text{ for some } c \text{ with } a \le c \le b
$$

## What it means

A **continuous** function is one whose graph has no jumps: you can draw it without lifting the pen. If the graph starts below a horizontal line and ends above it, it has to cross the line somewhere.

![A continuous graph starting below the line at height y and ending above it; it crosses the line three times, and the last crossing is the point c of the proof.](figures/supremum.svg)

Example: $f(x) = x^2$ on $[1, 2]$ has $f(1) = 1$ and $f(2) = 4$. Taking $y = 2$, the theorem gives some $c$ between 1 and 2 with $c^2 = 2$. That $c$ is $\sqrt 2 \approx 1.414$. So the theorem proves that $\sqrt 2$ exists as a real number.

This also shows why the theorem needs the **real** numbers. On the rational numbers (fractions) only, $x^2$ goes from 1 to 4 but never equals 2, because $\sqrt 2$ is not a fraction. The real numbers have no such gaps: every set of reals that is bounded above has a **least upper bound**. This "completeness" is exactly what the proof uses.

Continuity matters too. The function that is $0$ for $x < 1$ and $1$ for $x \ge 1$, on $[0, 2]$, goes from 0 to 1 but never takes the value $\frac{1}{2}$: it jumps over it.

The theorem only says that some $c$ **exists**; there may be several (the picture shows three crossings).

## Why it matters

It is the tool for showing that equations have solutions: if $f(a) < 0 < f(b)$, then $f(x) = 0$ has a solution between $a$ and $b$. This is how one shows that every polynomial of odd degree, such as $x^3 - x - 1$, has a real root, and it is the idea behind the bisection method for finding roots numerically (halve the interval, keep the half where the sign changes). Bernard Bolzano gave the first proof in 1817, in one of the first careful treatments of continuity.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Least upper bound proof](proofs/supremum/) | Take the least upper bound $c$ of the points where $f \le y$; continuity rules out $f(c) < y$ and $f(c) > y$ | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (f : ℝ → ℝ) (a b y : ℝ), a ≤ b → ContinuousOn f (Set.Icc a b) →
    (f a ≤ y ∧ y ≤ f b) ∨ (f b ≤ y ∧ y ≤ f a) →
    ∃ c ∈ Set.Icc a b, f c = y
```

Read in plain English:

- `∀ (f : ℝ → ℝ) (a b y : ℝ),` "for every function `f` from the real numbers to the real numbers, and all real numbers `a`, `b`, `y`",
- `a ≤ b →` "if `a` is at most `b`",
- `ContinuousOn f (Set.Icc a b) →` "and `f` is continuous on the closed interval $[a, b]$" (`Set.Icc a b` is the set of `x` with `a ≤ x ≤ b`). Only the values of `f` on $[a, b]$ matter; what `f` does outside is ignored,
- `(f a ≤ y ∧ y ≤ f b) ∨ (f b ≤ y ∧ y ≤ f a) →` "and `y` lies between `f a` and `f b`, in either order" (`∧` is "and", `∨` is "or"),
- `∃ c ∈ Set.Icc a b, f c = y` "then there is a `c` with `a ≤ c ≤ b` and `f c = y`".

**Closed instead of open.** Many textbooks assume $y$ strictly between $f(a)$ and $f(b)$ and find $c$ strictly between $a$ and $b$. This statement allows $y = f(a)$ or $y = f(b)$ and only promises $a \le c \le b$. The two versions say the same thing: when $y$ is strictly between, $c$ can't be $a$ or $b$, because $f(a) \ne y$ and $f(b) \ne y$. The case $a = b$ is allowed and harmless: then $y = f(a)$ and $c = a$.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Wanted (not in the library yet):** Every polynomial of odd degree with real coefficients has a real root
- **Wanted (not in the library yet):** A continuous function from [0, 1] to [0, 1] has a fixed point (Brouwer's fixed point theorem in dimension one)
- **Wanted (not in the library yet):** The image of an interval under a continuous function is an interval (connectedness form of this theorem)
- **Wanted (not in the library yet):** Darboux's theorem: every derivative has the intermediate value property
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Intermediate Value Theorem](https://proofwiki.org/wiki/Intermediate_Value_Theorem): statement (with $k$ between $f(a)$ and $f(b)$ in either order), the name Bolzano's theorem, history
- [Wikipedia: Intermediate value theorem](https://en.wikipedia.org/wiki/Intermediate_value_theorem): statement, the proof with the supremum, the role of completeness and the counterexample over the rationals, history
