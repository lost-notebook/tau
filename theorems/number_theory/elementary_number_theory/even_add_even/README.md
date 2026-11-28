# The sum of two even numbers is even

<!-- BEGIN GENERATED: badges -->
**Level:** [1 · Arithmetic](../../../../levels/level-1.md) · **Areas:** [Elementary number theory](../../../../categories/elementary_number_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

If $m$ and $n$ are even integers, then $m + n$ is even.

$$
m \text{ even and } n \text{ even} \implies m + n \text{ even}
$$

## What it means

An integer is **even** if it can be split into two equal whole halves: $6 = 3 + 3$, $0 = 0 + 0$, $-4 = (-2) + (-2)$. An integer that can't be split this way is **odd**.

Example: $6 + 4 = 10$, and $10 = 5 + 5$ is even. Picture each even number as dots in two equal rows. Adding two such pictures keeps both rows equal:

![Six dots in two rows of three, plus four dots in two rows of two, make ten dots in two equal rows of five.](figures/pairs.svg)

## Why it matters

This is one of the basic **parity** rules (even + even = even, odd + odd = even, even + odd = odd). Parity arguments are among the simplest and most powerful tools in number theory and puzzles. They show, for example, that some equations have no whole-number solutions, or that some games or tilings are impossible.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Pairing proof](proofs/pairing/) | Split both numbers into equal halves and regroup | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ m n : ℤ, Even m → Even n → Even (m + n)
```

Read in plain English:

- `∀ m n : ℤ,` "for all integers `m` and `n`" (`ℤ` is the integers: …, −2, −1, 0, 1, 2, …),
- `Even m → Even n →` "if `m` is even and `n` is even, then",
- `Even (m + n)` "`m + n` is even".

Mathlib defines `Even x` as "there is an integer `r` with `x = r + r`", which is exactly "x splits into two equal halves". This is the same as "x = 2r".

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [The sum of two odd numbers is even](../odd_add_odd/README.md)
- **Wanted (not in the library yet):** The sum of an even number and an odd number is odd
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Sum of Even Integers is Even](https://proofwiki.org/wiki/Sum_of_Even_Integers_is_Even): statement and proof
- [Wikipedia: Parity (mathematics)](https://en.wikipedia.org/wiki/Parity_(mathematics)): definitions and the parity rules for addition
