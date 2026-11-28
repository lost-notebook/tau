# The sum of two odd numbers is even

<!-- BEGIN GENERATED: badges -->
**Level:** [1 · Arithmetic](../../../../levels/level-1.md) · **Areas:** [Elementary number theory](../../../../categories/elementary_number_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

If $m$ and $n$ are odd integers, then $m + n$ is even.

$$
m \text{ odd and } n \text{ odd} \implies m + n \text{ even}
$$

## What it means

An integer is **odd** if it is one more than an even number: $5 = 2 \cdot 2 + 1$, $7 = 2 \cdot 3 + 1$, $-3 = 2 \cdot (-2) + 1$. As dots in two rows, an odd number always has exactly one dot left over.

Example: $5 + 7 = 12$, which is even. The leftover dot from 5 and the leftover dot from 7 make a new pair:

![Five dots (two pairs plus one extra) and seven dots (three pairs plus one extra). Added together, the two extra dots form a new pair, giving twelve dots in two equal rows.](figures/pairs.svg)

It can be surprising at first: adding two "odd" things gives an "even" one. The two leftovers cancel each other's oddness.

## Why it matters

This is one of the basic **parity** rules. A classic use: the sum of an **odd count** of odd numbers is odd, which is why, for example, you can't make a total of 30 by adding five odd numbers. Parity is also the idea behind the handshake lemma, planned for Level 4.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Pairing proof](proofs/pairing/) | Write each number as pairs plus one, and pair up the two leftovers | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ m n : ℤ, Odd m → Odd n → Even (m + n)
```

Read in plain English:

- `∀ m n : ℤ,` "for all integers `m` and `n`",
- `Odd m → Odd n →` "if `m` is odd and `n` is odd, then",
- `Even (m + n)` "`m + n` is even".

Mathlib defines `Odd x` as "there is an integer `k` with `x = 2 * k + 1`", and `Even x` as "there is an integer `r` with `x = r + r`".

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [The sum of two even numbers is even](../even_add_even/README.md)
<!-- END GENERATED: connections -->

## Sources

- [Wikipedia: Parity (mathematics)](https://en.wikipedia.org/wiki/Parity_(mathematics)): definitions and the parity rules for addition
