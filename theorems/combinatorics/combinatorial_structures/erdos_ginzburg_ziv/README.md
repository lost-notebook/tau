# Erdős–Ginzburg–Ziv theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [7 · Research](../../../../levels/level-7.md) · **Areas:** [Combinatorial structures](../../../../categories/combinatorial_structures.md) · [Elementary number theory](../../../../categories/elementary_number_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

Among any $2n - 1$ integers, some $n$ of them have a sum divisible by $n$.

$$
a_1, \ldots, a_{2n-1} \in \mathbb{Z} \quad \Longrightarrow \quad n \ \Big|\ a_{i_1} + a_{i_2} + \cdots + a_{i_n} \ \text{ for some } i_1 < i_2 < \cdots < i_n.
$$

## What it means

The integers may repeat; what matters is that we choose $n$ of the $2n - 1$ **positions**.

- $n = 2$: among any 3 integers, two have an even sum. Indeed, two of the three have the same parity (both even or both odd), and their sum is even.
- $n = 3$: among any 5 integers, three have a sum divisible by 3. For $1, 1, 2, 2, 4$: $1 + 1 + 4 = 6$. Check the remainders modulo 3: if three of them have the same remainder, take those; otherwise all three remainders $0, 1, 2$ occur, and one of each adds up to $0 + 1 + 2 = 3$.

The number $2n - 1$ cannot be lowered. The $2n - 2$ integers

$$
\underbrace{0, \ldots, 0}_{n - 1}, \ \underbrace{1, \ldots, 1}_{n - 1}
$$

contain no good choice: any $n$ of them include between 1 and $n - 1$ ones, so their sum is between 1 and $n - 1$, not a multiple of $n$.

Compare the easier fact, a classic use of the [pigeonhole principle](../../enumerative_combinatorics/pigeonhole_principle/): among any $n$ integers, *some nonempty group* of them (of no fixed size) has a sum divisible by $n$. Asking for exactly $n$ terms is what makes the theorem hard.

The proof first handles prime $n$ with an algebraic counting theorem, then builds every $n$ from its prime factors. The figure shows how the cases $2$ and $3$ combine into the case $6$:

![Eleven integers 1, 3, 9, 5, 7, 4, 6, 2, 8, 10, 12: five pairs with even sums give halves 2, 7, 5, 5, 11; three halves 2 + 5 + 5 = 12 are divisible by 3, and the three pairs give six numbers with sum 24 = 6 · 4.](figures/composite_step.svg)

## Why it matters

Paul Erdős, Abraham Ginzburg and Abraham Ziv published the theorem in 1961. It started **zero-sum theory**: for a finite abelian group $G$, how long must a sequence of elements be to contain $n$ terms that add up to 0? The theorem answers this for the integers modulo $n$: the answer is $2n - 1$. Many generalizations followed, among them Kemnitz's conjecture, proved by Christian Reiher in 2003. The theorem can also be derived from the Cauchy–Davenport theorem on sums of sets modulo a prime.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Chevalley–Warning](proofs/chevalley_warning/) | For a prime $p$, count the common zeros of two polynomials over the integers modulo $p$; then combine the cases $m$ and $n$ into $mn$ | mathlib |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ n : ℕ, 0 < n → ∀ a : Fin (2 * n - 1) → ℤ,
    ∃ t : Finset (Fin (2 * n - 1)), t.card = n ∧ (n : ℤ) ∣ ∑ i ∈ t, a i
```

Read in plain English:

- `∀ n : ℕ, 0 < n →` "for every positive whole number $n$",
- `Fin (2 * n - 1)` is the set of positions $\{0, 1, \ldots, 2n - 2\}$, which has $2n - 1$ elements, and `a : Fin (2 * n - 1) → ℤ` is a list of $2n - 1$ integers $a_0, \ldots, a_{2n-2}$ (they may repeat),
- `∃ t : Finset (Fin (2 * n - 1)), t.card = n` "there is a set $t$ of exactly $n$ positions",
- `(n : ℤ) ∣ ∑ i ∈ t, a i` "such that $n$ divides the sum of the integers at those positions".

Choosing a set of **positions** is what makes repeated values count separately: for the list $1, 1, 2, 2, 4$ the set $t = \{0, 1, 4\}$ picks $1 + 1 + 4$. The condition $0 < n$ keeps away from $n = 0$, where `2 * n - 1` would be $0$ in Lean (subtraction of natural numbers stops at 0); Mathlib's version covers that case too, trivially.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [Cauchy–Davenport theorem](../cauchy_davenport/README.md) · [Fermat's little theorem](../../../number_theory/elementary_number_theory/fermat_little_theorem/README.md) · [The pigeonhole principle](../../enumerative_combinatorics/pigeonhole_principle/README.md)
- **Wanted (not in the library yet):** Chevalley–Warning theorem: if polynomials over a finite field of characteristic p have total degrees adding up to less than the number of variables, the number of common zeros is divisible by p
- **Wanted (not in the library yet):** Among any n integers there are some (at least one) whose sum is divisible by n
- **Wanted (not in the library yet):** Kemnitz's conjecture (Reiher's theorem): any 4n − 3 points of the integer lattice ℤ² contain n whose centroid is a lattice point
<!-- END GENERATED: connections -->

## Sources

- [Wikipedia: Zero-sum problem](https://en.wikipedia.org/wiki/Zero-sum_problem): the statement, the example showing that $2n - 2$ is not enough, the 1961 paper, later results (Reiher), and the link to the Cauchy–Davenport theorem
- [MathWorld: Erdős-Ginzburg-Ziv Theorem](https://mathworld.wolfram.com/Erdos-Ginzburg-ZivTheorem.html): the statement, in integers and in the cyclic group of order $n$, and its sharpness
- [Wikipedia: Chevalley–Warning theorem](https://en.wikipedia.org/wiki/Chevalley%E2%80%93Warning_theorem): the theorem used in the prime case
