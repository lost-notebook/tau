# There are infinitely many primes

<!-- BEGIN GENERATED: badges -->
**Level:** [1 · Arithmetic](../../../../levels/level-1.md) · **Areas:** [Elementary number theory](../../../../categories/elementary_number_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

There are infinitely many prime numbers.

$$
\{\, p \in \mathbb{N} : p \text{ is prime} \,\} \text{ is infinite}
$$

## What it means

The primes start 2, 3, 5, 7, 11, 13, 17, 19, 23, … and get rarer as numbers grow: there are 25 primes below 100, but only 21 between 100 and 200. You might guess they eventually run out. They never do: however far you go, there is always another prime.

The proof doesn't find "the next prime" directly. It shows that for any number $n$, the number $n! + 1$ (where $n! = 1 \cdot 2 \cdot 3 \cdots n$) has a prime factor bigger than $n$:

| $n$ | $n! + 1$ | a prime factor | bigger than $n$? |
|---|---|---|---|
| 1 | 2 | 2 | ✓ |
| 2 | 3 | 3 | ✓ |
| 3 | 7 | 7 | ✓ |
| 4 | 25 | 5 | ✓ |
| 5 | 121 | 11 | ✓ |
| 6 | 721 = 7 · 103 | 7 | ✓ |

## Why it matters

This is one of the oldest theorems in mathematics, from Euclid's *Elements* (about 300 BC), and its proof is a model of elegance. It opened the question of *how* the primes are spread out, which leads to the prime number theorem and the Riemann hypothesis, one of the most famous open problems in mathematics.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Euclid's proof](proofs/euclid/) | Assume a largest bound on the primes; $n! + 1$ has a prime factor beyond it | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  {p : ℕ | p.Prime}.Infinite
```

Read in plain English:

- `{p : ℕ | p.Prime}` "the set of natural numbers `p` such that `p` is prime",
- `.Infinite` "is infinite".

Mathlib defines "infinite" as "not finite". The proof uses a convenient equivalent for sets of natural numbers: a set is infinite if no number is bigger than all of its elements.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Builds on:** [Every number greater than 1 has a prime factor](../exists_prime_factor/README.md)
- **Generalized by:** [Dirichlet's theorem on primes in arithmetic progressions](../../analytic_number_theory/dirichlet_primes_in_ap/README.md)
- **Related:** [There are infinitely many primes of the form 4k + 3](../infinitely_many_primes_3_mod_4/README.md) · [Twin prime conjecture](../twin_prime_conjecture/README.md)
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Euclid's Theorem](https://proofwiki.org/wiki/Euclid%27s_Theorem): statement and proofs
- [Wikipedia: Euclid's theorem](https://en.wikipedia.org/wiki/Euclid%27s_theorem): statement, Euclid's proof and the $n! + 1$ variation, history
