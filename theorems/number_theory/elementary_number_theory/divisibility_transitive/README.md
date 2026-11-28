# Divisibility is transitive

<!-- BEGIN GENERATED: badges -->
**Level:** [1 · Arithmetic](../../../../levels/level-1.md) · **Areas:** [Elementary number theory](../../../../categories/elementary_number_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

For integers $a$, $b$ and $c$: if $a$ divides $b$ and $b$ divides $c$, then $a$ divides $c$.

$$
a \mid b \text{ and } b \mid c \implies a \mid c
$$

## What it means

"$a$ **divides** $b$", written $a \mid b$, means $b$ is a whole multiple of $a$: $b = a \cdot k$ for some integer $k$. For example $3 \mid 12$ because $12 = 3 \cdot 4$, but $5 \nmid 12$.

The theorem says divisibility passes along a chain. Since $3 \mid 6$ and $6 \mid 24$, also $3 \mid 24$. If a bar of length 24 splits into blocks of 6, and each block of 6 splits into blocks of 3, then the whole bar splits into blocks of 3:

![A bar of length 24 split into four blocks of 6, and each block of 6 split into two blocks of 3, giving eight blocks of 3.](figures/blocks.svg)

A relation with this "passes along a chain" property is called **transitive**. "Is less than" is another example: $1 < 2$ and $2 < 5$ give $1 < 5$.

## Why it matters

This is used all the time, usually without comment. A typical case: to show a prime divides a number, find a prime that divides one of its factors. That's exactly the last step of the proof that [every number greater than 1 has a prime factor](../exists_prime_factor/).

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Direct proof](proofs/direct/) | Substitute one multiple into the other | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ a b c : ℤ, a ∣ b → b ∣ c → a ∣ c
```

Read in plain English:

- `∀ a b c : ℤ,` "for all integers `a`, `b` and `c`",
- `a ∣ b → b ∣ c →` "if `a` divides `b` and `b` divides `c`, then",
- `a ∣ c` "`a` divides `c`".

The symbol `∣` is a special vertical bar typed as `\mid`, not the ordinary `|` key. Lean defines `a ∣ b` as "there is an integer `k` with `b = a * k`".

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [Every number greater than 1 has a prime factor](../exists_prime_factor/README.md)
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Divisor Relation is Transitive](https://proofwiki.org/wiki/Divisor_Relation_is_Transitive): statement for integers and proof
- [Wikipedia: Divisor](https://en.wikipedia.org/wiki/Divisor): definition and basic properties
