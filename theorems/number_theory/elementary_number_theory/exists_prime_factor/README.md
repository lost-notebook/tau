# Every number greater than 1 has a prime factor

<!-- BEGIN GENERATED: badges -->
**Level:** [1 · Arithmetic](../../../../levels/level-1.md) · **Areas:** [Elementary number theory](../../../../categories/elementary_number_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

Every natural number $n \geq 2$ is divisible by at least one prime.

$$
n \geq 2 \implies \text{there is a prime } p \text{ with } p \mid n
$$

## What it means

A **prime** is a natural number greater than 1 whose only divisors are 1 and itself: 2, 3, 5, 7, 11, 13, … A number greater than 1 that isn't prime is **composite**, like $4 = 2 \cdot 2$ or $15 = 3 \cdot 5$.

The theorem says every number from 2 upward has a prime "inside" it:

| $n$ | 2 | 9 | 12 | 35 | 60 | 97 |
|---|---|---|---|---|---|---|
| a prime factor | 2 | 3 | 2 or 3 | 5 or 7 | 2, 3 or 5 | 97 (itself prime) |

The idea: if $n$ isn't prime, it has a smaller factor. If that isn't prime, it has a smaller factor still. Numbers can't keep getting smaller forever, so you eventually reach a prime:

![60 is not prime, with factor 15. 15 is not prime, with factor 5. 5 is prime, so 5 is a prime factor of 60.](figures/chain.svg)

## Why it matters

This is the first step toward the [fundamental theorem of arithmetic](../fundamental_theorem_of_arithmetic/) (every number is a product of primes), and the key ingredient in Euclid's proof that [there are infinitely many primes](../infinitely_many_primes/).

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Strong induction proof](proofs/strong_induction/) | If $n$ is prime we're done; otherwise take a smaller factor and use the result for it | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∃ p : ℕ, p.Prime ∧ p ∣ n
```

Read in plain English:

- `∀ n : ℕ,` "for every natural number `n`" (`ℕ` is 0, 1, 2, 3, …),
- `2 ≤ n →` "if `n` is at least 2, then",
- `∃ p : ℕ,` "there is a natural number `p`",
- `p.Prime ∧ p ∣ n` "that is prime and divides `n`".

The condition `2 ≤ n` matters: 1 has no prime factor, and 0 is divisible by every prime.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Used by:** [Fundamental theorem of arithmetic](../fundamental_theorem_of_arithmetic/README.md) · [There are infinitely many primes](../infinitely_many_primes/README.md) · [There are infinitely many primes of the form 4k + 3](../infinitely_many_primes_3_mod_4/README.md)
- **Related:** [Divisibility is transitive](../divisibility_transitive/README.md)
- **Wanted (not in the library yet):** The smallest factor greater than 1 of any number is prime
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Positive Integer Greater than 1 has Prime Divisor](https://proofwiki.org/wiki/Positive_Integer_Greater_than_1_has_Prime_Divisor): statement and proofs
- [ProofWiki: Existence of Prime Divisor](https://proofwiki.org/wiki/Existence_of_Prime_Divisor): statement
