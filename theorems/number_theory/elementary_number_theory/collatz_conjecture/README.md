# Collatz conjecture

<!-- BEGIN GENERATED: badges -->
> **Statement only: not proven in this library.** Open problem since 1937. Every starting value up to 2⁷¹ (about 2.36 × 10²¹) has been checked by computer to reach 1, but no proof is known.

**Level:** [7 · Research](../../../../levels/level-7.md) · **Areas:** [Elementary number theory](../../../../categories/elementary_number_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

Start from any positive whole number. If it is even, halve it; if it is odd, multiply it by 3 and add 1. Repeat. Whatever number you start from, you eventually reach 1.

$$
f(n) = \begin{cases} n / 2 & \text{if } n \text{ is even} \\ 3n + 1 & \text{if } n \text{ is odd} \end{cases}
\qquad\quad
\text{for every } n \ge 1 \text{ there is } k \text{ with } f^k(n) = 1,
$$

where $f^k(n)$ means $f$ applied $k$ times to $n$.

## What it means

The sequence $n, f(n), f(f(n)), \ldots$ is called the **trajectory** of $n$. Starting from 6:

$$
6 \to 3 \to 10 \to 5 \to 16 \to 8 \to 4 \to 2 \to 1.
$$

That is eight steps. Once the trajectory reaches 1 it cycles forever: $1 \to 4 \to 2 \to 1$. The conjecture says that every trajectory falls into this cycle.

Small changes in the start can change the trajectory a lot. From 26 it takes 10 steps, but from 27 it takes 111 steps, climbing as high as 9232 before it finally drops to 1:

![Top: the trajectory of 6 as a chain of eight steps, halving even numbers and sending odd ones to 3n + 1. Bottom: a chart of the trajectory of 27, which wanders, peaks at 9232 at step 77, and reaches 1 at step 111](figures/trajectories.svg)

So the conjecture rules out two things that might happen for some starting number: a trajectory that grows forever, or a trajectory that falls into a different cycle that never visits 1.

The starting value 0 is excluded: $0$ is even and $0 / 2 = 0$, so the trajectory of 0 stays at 0 forever and never reaches 1.

## Why it matters

Lothar Collatz introduced the problem in 1937. It became famous because anyone can try it by hand, yet nobody can prove it. Paul Erdős said that "mathematics may not be ready for such problems", and Jeffrey Lagarias called it completely out of reach of present-day mathematics. It is a model of how simple rules can produce behaviour that is very hard to predict, and it has led to work in number theory, dynamical systems and the theory of computation.

## What is known

None of the following proves the conjecture; it remains open.

- **Computer checks:** every starting value up to $2^{71} \approx 2.36 \times 10^{21}$ reaches 1. This is evidence, not a proof: a counterexample could start beyond any checked range.
- **A heuristic:** if you look only at the odd numbers in a trajectory, each is on average about $3/4$ of the previous one, so "typical" trajectories should shrink. This is a reason to believe the conjecture, not a proof.
- **Almost all trajectories get small (proved):** Terence Tao showed in 2019 that almost all starting values (in a precise sense of density) have trajectories that fall below any function of the starting value that tends to infinity, however slowly. This is about "almost all" starting values, not every one.
- **Many starting values reach 1 (proved):** Krasikov and Lagarias showed, with a computer-aided proof, that for all large enough $x$, at least $x^{0.84}$ of the numbers from 1 to $x$ reach 1.
- **No short extra cycles (proved):** any cycle other than $1 \to 4 \to 2 \to 1$ would have to be extremely long. As of 2025 it would need more than 355 billion steps of the map above, and cycles made of at most 91 "rise-then-fall" stretches have been ruled out (Hercher).
- **A warning sign:** John Conway proved in 1972 that a natural generalization of the problem, with other rules of the same kind, is algorithmically undecidable: no computer program can answer every such question.

## Proofs

**None in this library.** This is a *statement-only* entry: the statement below is checked by Lean, but no Lean proof of it is given, because no proof is known. Nothing else in the library depends on it.

## The Lean statement

```lean
def collatzStep (n : ℕ) : ℕ :=
  if n % 2 = 0 then n / 2 else 3 * n + 1

abbrev statement : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∃ k : ℕ, collatzStep^[k] n = 1
```

Mathlib has no Collatz map, so `Statement.lean` defines one. Read in plain English:

- `def collatzStep (n : ℕ) : ℕ :=` "for a natural number $n$, `collatzStep n` is the natural number":
  - `if n % 2 = 0 then n / 2` "if $n$ leaves remainder 0 when divided by 2 (that is, $n$ is even), then $n / 2$",
  - `else 3 * n + 1` "and otherwise ($n$ is odd) $3n + 1$".
- `∀ n : ℕ, 1 ≤ n →` "for every natural number $n$ with $n \ge 1$",
- `∃ k : ℕ,` "there is a natural number $k$",
- `collatzStep^[k] n = 1` "such that applying `collatzStep` to $n$ exactly $k$ times gives 1". (`f^[k]` is Mathlib's notation for $f$ composed with itself $k$ times; `f^[0] n = n`.)

Two possible traps, and why they don't apply:

- In Lean, `n / 2` on natural numbers rounds down. Here it is only used when $n$ is even, so it is exact division.
- Lean's natural numbers include 0, and the trajectory of 0 stays at 0. The hypothesis `1 ≤ n` excludes it, as the usual statement ("every positive integer") does. Starting from 1 is allowed and is fine: $k = 0$ steps already gives 1.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Wanted (not in the library yet):** Tao's theorem (2019): almost all Collatz trajectories attain almost bounded values
- **Wanted (not in the library yet):** Conway's theorem (1972): a natural generalization of the Collatz problem is algorithmically undecidable
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Collatz Conjecture](https://proofwiki.org/wiki/Collatz_Conjecture): the map, the statement, the trajectories of 17 and 27, and earlier computer checks
- [Wikipedia: Collatz conjecture](https://en.wikipedia.org/wiki/Collatz_conjecture): the statement, its history from Collatz in 1937, the trajectory of 27, the computer verification up to $2^{71}$, the $3/4$ heuristic, the results of Tao, of Krasikov and Lagarias and on cycles, Conway's undecidable generalization, and the remarks of Erdős and Lagarias
