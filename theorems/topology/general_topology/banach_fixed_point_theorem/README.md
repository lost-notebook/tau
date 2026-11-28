# Banach fixed-point theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [6 · Graduate](../../../../levels/level-6.md) · **Areas:** [General topology](../../../../categories/general_topology.md) · [Functional analysis](../../../../categories/functional_analysis.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

A contraction of a non-empty complete metric space has exactly one fixed point, and iterating the map from any starting point converges to it:

$$
d\bigl(T(x), T(y)\bigr) \le K \, d(x, y) \text{ with } 0 \le K < 1 \quad \Longrightarrow \quad \text{there is a unique } p \text{ with } T(p) = p, \text{ and } T^n(x_0) \to p \text{ for every } x_0.
$$

## What it means

A **metric space** is a set $X$ with a distance $d(x, y)$ that is symmetric, zero only when $x = y$, and satisfies the triangle inequality. It is **complete** if every Cauchy sequence (a sequence whose terms eventually stay arbitrarily close to each other) converges to a point of $X$. The real numbers, closed intervals $[a, b]$ and $\mathbb{R}^n$ are complete; the open interval $(0, 1]$ without $0$ is not.

A map $T : X \to X$ is a **contraction** if it brings every two points closer together by at least a fixed factor $K < 1$. A **fixed point** of $T$ is a point $p$ with $T(p) = p$.

**Example 1.** $T(x) = \frac{x}{2} + 1$ on $\mathbb{R}$ is a contraction with $K = \frac{1}{2}$: $|T(x) - T(y)| = \frac{1}{2}|x - y|$. Its fixed point is $p = 2$. Starting at $x_0 = 0$, the iterates are $0, 1, 1.5, 1.75, 1.875, \ldots$, halving the distance to $2$ at every step.

**Example 2.** $T(x) = \cos x$ maps $[0, 1]$ into itself (its values lie between $\cos 1 \approx 0.54$ and $1$), and by the mean value theorem $|\cos x - \cos y| \le \sin 1 \cdot |x - y|$ with $\sin 1 \approx 0.84 < 1$. So pressing the cosine key of a calculator again and again, starting from $1$, gives $1, 0.540, 0.858, 0.654, 0.794, 0.701, \ldots$, which converges to the only solution $p \approx 0.739$ of $\cos p = p$ in $[0, 1]$.

![The cobweb diagram of x ↦ cos x on [0, 1]: the iterates from x₀ = 1 spiral in to the fixed point p ≈ 0.739 where the graph meets the diagonal.](figures/cobweb.svg)

Each hypothesis is needed:

- **Complete.** $T(x) = \frac{x}{2}$ is a contraction of $(0, 1]$, but the iterates $x_0 / 2^n$ head for $0$, which is missing: there is no fixed point.
- **$K < 1$ uniformly.** $T(x) = x + \frac{1}{x}$ on $[1, \infty)$ satisfies $|T(x) - T(y)| < |x - y|$ for $x \ne y$, but $T(x) > x$ always: no fixed point. The factor $\frac{|T(x) - T(y)|}{|x - y|} = 1 - \frac{1}{xy}$ comes arbitrarily close to $1$.
- **Non-empty.** The empty space is complete and every map on it is a contraction, but it has no points at all.

## Why it matters

The theorem turns "solve the equation $x = T(x)$" into "iterate $T$", and it comes with an error bound, so it is both an existence theorem and an algorithm. It is the standard way to prove the Picard–Lindelöf theorem on solutions of differential equations and the existence and uniqueness of solutions of integral equations, and it gives conditions under which Newton's method of successive approximations converges. Stefan Banach proved it in 1922, in a paper on abstract spaces and their application to integral equations.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Iteration](proofs/iteration/) | The iterates $T^n(x_0)$ approach each other geometrically, so they form a Cauchy sequence; its limit is a fixed point, and two fixed points would contradict $K < 1$ | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (X : Type) [MetricSpace X] [CompleteSpace X] [Nonempty X] (T : X → X) (K : ℝ),
    0 ≤ K → K < 1 → (∀ x y, dist (T x) (T y) ≤ K * dist x y) →
    ∃ p, T p = p ∧ (∀ q, T q = q → q = p) ∧
      ∀ x₀, Tendsto (fun n => T^[n] x₀) atTop (𝓝 p)
```

Read in plain English:

- `∀ (X : Type) [MetricSpace X] [CompleteSpace X] [Nonempty X]` "for every non-empty complete metric space $X$",
- `(T : X → X) (K : ℝ),` "every map $T$ from $X$ to itself and every real number $K$",
- `0 ≤ K → K < 1 → (∀ x y, dist (T x) (T y) ≤ K * dist x y) →` "if $0 \le K < 1$ and $d(T(x), T(y)) \le K \, d(x, y)$ for all $x, y$",
- `∃ p, T p = p` "there is a fixed point $p$",
- `∀ q, T q = q → q = p` "every fixed point $q$ is $p$" (uniqueness),
- `∀ x₀, Tendsto (fun n => T^[n] x₀) atTop (𝓝 p)` "for every starting point $x_0$, the sequence $x_0, T(x_0), T(T(x_0)), \ldots$ tends to $p$". Here `T^[n]` is $T$ applied $n$ times.

Mathlib states the theorem for its structure `ContractingWith K T` (with `K` a non-negative real and `T` Lipschitz with constant `K`), as `ContractingWith.exists_fixedPoint` and `ContractingWith.fixedPoint_unique`. The statement here spells out the contraction condition with distances.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Used by:** [Picard–Lindelöf theorem](../../../analysis/differential_equations/picard_lindelof/README.md)
- **Wanted (not in the library yet):** Error estimate for the iteration: d(xₙ, p) ≤ Kⁿ / (1 − K) · d(x₀, x₁)
- **Wanted (not in the library yet):** If some iterate Tⁿ of a map T on a complete metric space is a contraction, then T has a unique fixed point
- **Wanted (not in the library yet):** Brouwer fixed-point theorem: every continuous map of a closed ball in ℝⁿ to itself has a fixed point
- **Wanted (not in the library yet):** Inverse function theorem (proved with the contraction mapping theorem)
<!-- END GENERATED: connections -->

## Sources

- [Wikipedia: Banach fixed-point theorem](https://en.wikipedia.org/wiki/Banach_fixed-point_theorem): statement, proof by iteration, error estimates, the counterexample $x + \frac{1}{x}$, applications, Banach's 1922 paper
- [ProofWiki: Banach Fixed-Point Theorem](https://proofwiki.org/wiki/Banach_Fixed-Point_Theorem): statement, uniqueness argument, other names, history
