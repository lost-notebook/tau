# Roth's theorem on arithmetic progressions

<!-- BEGIN GENERATED: badges -->
**Level:** [7 · Research](../../../../levels/level-7.md) · **Areas:** [Combinatorial structures](../../../../categories/combinatorial_structures.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

Every set containing a fixed positive fraction of the numbers $0, 1, \ldots, N - 1$ contains three numbers in arithmetic progression, once $N$ is large enough.

$$
\forall \delta > 0\ \exists N_0\ \forall N \ge N_0:\quad A \subseteq \{0, \ldots, N - 1\},\ |A| \ge \delta N \ \Longrightarrow\ \exists\, a,\ d > 0:\ a,\ a + d,\ a + 2d \in A.
$$

## What it means

A **three-term arithmetic progression** is a list $a, a + d, a + 2d$ of equally spaced numbers, such as $3, 7, 11$ ($d = 4$). The theorem says that progressions cannot be avoided by a set that keeps a fixed share $\delta$ of the numbers below $N$, as $N$ grows.

Sets without such progressions exist, and they can be fairly large:

| $N$ | a large set in $\{0, \ldots, N - 1\}$ with no progression $a, a + d, a + 2d$ | size |
|---|---|---|
| 5 | $\{0, 1, 3, 4\}$ | 4 |
| 14 | $\{0, 1, 3, 4, 9, 10, 12, 13\}$ | 8 |
| 41 | the numbers whose base-3 digits are only 0 and 1: $0, 1, 3, 4, 9, 10, 12, 13, 27, \ldots, 40$ | 16 |

(The last set avoids progressions because $a + (a + 2d) = 2(a + d)$: in base 3, adding two numbers with digits 0 and 1 never carries, so the left side has a digit 1 where the two numbers differ, while $2(a + d)$ has only digits 0 and 2.) But their share of $\{0, \ldots, N - 1\}$ goes to 0: here $16 / 41$, then $32 / 122$, and so on. Roth's theorem says that this happens for **every** family of progression-free sets: the largest progression-free subset of $\{0, \ldots, N - 1\}$ has $o(N)$ elements.

![The set A = {0, 1, 3, 5} turned into grid points (t + a, t) on the lines x − y = a; the corner (3, 0), (5, 0), (3, 2) lies on the lines for 3, 5 and 1, giving the progression 1, 3, 5.](figures/from_corners.svg)

## Why it matters

In 1936 Paul Erdős and Pál Turán conjectured that every set of integers with positive density contains arbitrarily long arithmetic progressions. Klaus Roth proved the case of length 3 in 1953 with Fourier analysis, and Endre Szemerédi proved the full conjecture in 1975 (Szemerédi's theorem). Roth's density increment method and the later combinatorial proofs, through the regularity lemma and the [corners theorem](../corners_theorem/), became central tools of additive combinatorics, and finding the right size of the largest progression-free set is still an active research problem.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [From the corners theorem](proofs/from_corners/) | Spread $A$ along the diagonal lines $x - y = a$ of a grid; a corner in that set is a progression in $A$ | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ δ : ℝ, 0 < δ → ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
    ∀ A : Finset ℕ, A ⊆ Finset.range N → δ * N ≤ A.card →
      ∃ a d : ℕ, 0 < d ∧ a ∈ A ∧ a + d ∈ A ∧ a + 2 * d ∈ A
```

Read in plain English:

- `∀ δ : ℝ, 0 < δ → ∃ N₀ : ℕ,` "for every density $\delta > 0$ there is a threshold $N_0$" (depending only on $\delta$),
- `∀ N : ℕ, N₀ ≤ N →` "such that for every $N \ge N_0$",
- `∀ A : Finset ℕ, A ⊆ Finset.range N →` "and every set $A$ of natural numbers below $N$" (`Finset.range N` is $\{0, 1, \ldots, N - 1\}$),
- `δ * N ≤ A.card →` "with at least $\delta N$ elements",
- `∃ a d : ℕ, 0 < d ∧ a ∈ A ∧ a + d ∈ A ∧ a + 2 * d ∈ A` "there are $a$ and $d > 0$ with $a$, $a + d$, $a + 2d$ all in $A$".

The condition $d > 0$ rules out the trivial progression $a, a, a$. This is the "finitary" form of the theorem. Wikipedia states it as $r_3(N) = o(N)$, where $r_3(N)$ is the size of the largest progression-free subset of $\{1, \ldots, N\}$; the two say the same thing, since $r_3(N) < \delta N$ for all large $N$ means that every set with at least $\delta N$ elements has a progression. Using $\{0, \ldots, N - 1\}$ instead of $\{1, \ldots, N\}$ only shifts every number by 1, which does not affect progressions.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Builds on:** [Corners theorem](../corners_theorem/README.md)
- **Wanted (not in the library yet):** Szemerédi's theorem: every subset of the integers with positive upper density contains arbitrarily long arithmetic progressions
- **Wanted (not in the library yet):** Roth's Fourier-analytic proof with a density increment, giving r₃(N) = O(N / log log N)
- **Wanted (not in the library yet):** Behrend's construction: subsets of {1, …, N} without three-term progressions of size N · e^(−c √log N)
- **Wanted (not in the library yet):** Van der Waerden's theorem: every finite colouring of the integers has arbitrarily long monochromatic arithmetic progressions
<!-- END GENERATED: connections -->

## Sources

- [Wikipedia: Roth's theorem on arithmetic progressions](https://en.wikipedia.org/wiki/Roth%27s_theorem_on_arithmetic_progressions): the statements, the history, and the proof methods
- [Wikipedia: Corners theorem](https://en.wikipedia.org/wiki/Corners_theorem): Roth's theorem follows directly from the corners theorem
- [Mathlib: `Combinatorics/Additive/Corner/Roth.lean`](https://github.com/leanprover-community/mathlib4/blob/master/Mathlib/Combinatorics/Additive/Corner/Roth.lean): the deduction from the corners theorem, as in the proof here
