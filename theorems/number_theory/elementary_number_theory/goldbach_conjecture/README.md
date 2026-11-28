# Goldbach's conjecture

<!-- BEGIN GENERATED: badges -->
> **Statement only: not proven in this library.** Open problem since 1742. It has been checked by computer for every even number up to 4 × 10¹⁸, but no proof is known.

**Level:** [7 · Research](../../../../levels/level-7.md) · **Areas:** [Elementary number theory](../../../../categories/elementary_number_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

Every even whole number greater than 2 is the sum of two prime numbers.

$$
n \text{ even},\ n > 2 \quad\Longrightarrow\quad n = p + q \ \text{ for some primes } p, q.
$$

## What it means

A **prime** is a whole number greater than 1 whose only divisors are 1 and itself: 2, 3, 5, 7, 11, 13, … The conjecture says that each of the even numbers 4, 6, 8, 10, … can be split into two primes. The two primes may be the same.

| $n$ | as a sum of two primes |
|---|---|
| 4 | $2 + 2$ |
| 6 | $3 + 3$ |
| 8 | $3 + 5$ |
| 10 | $3 + 7 = 5 + 5$ |
| 12 | $5 + 7$ |
| 28 | $5 + 23 = 11 + 17$ |
| 60 | $7 + 53 = 13 + 47 = 17 + 43 = 19 + 41 = 23 + 37 = 29 + 31$ |
| 100 | $3 + 97 = 11 + 89 = 17 + 83 = 29 + 71 = 41 + 59 = 47 + 53$ |

Small even numbers have only a few ways; larger ones tend to have many more. The chart counts the ways for every even number up to 100. The counts are irregular, but they grow on the whole, so it seems more and more unlikely that some large even number has no way at all. Seeming unlikely is not a proof, though.

![Bar chart of the number of ways to write each even number from 4 to 100 as p + q with primes p ≤ q; every bar has height at least 1, and 30, 60 and 90 stand out with 3, 6 and 9 ways](figures/goldbach_ways.svg)

The conditions matter:

- **Greater than 2:** the number 2 is even but is not a sum of two primes, because the smallest prime is 2 and $2 + 2 = 4$.
- **Even:** an odd number $n$ can be a sum of two primes only if one of them is 2 (two odd primes add up to an even number). So 11 is not a sum of two primes, since $11 - 2 = 9$ is not prime.

## Why it matters

The question goes back to letters between Christian Goldbach and Leonhard Euler in June 1742. Euler wrote that he regarded it as certainly true but could not prove it. It is one of the oldest unsolved problems in mathematics. It is easy to state and to check by hand, yet nobody has found a way to prove it. Work on it produced lasting tools for studying sums of primes, such as Vinogradov's method and sieve methods.

## What is known

None of the following proves the conjecture. They show that it holds in many cases, or that weaker versions are true.

- **Computer checks:** every even number from 4 up to $4 \times 10^{18}$ is a sum of two primes (a distributed computer search led by Tomás Oliveira e Silva, reported in 2013). This is evidence, not a proof: it says nothing about larger numbers.
- **Almost all even numbers:** Chudakov, van der Corput and Estermann showed in 1937–1938 that the share of even numbers up to $N$ that are sums of two primes tends to 1 as $N$ grows. Montgomery and Vaughan (1975) showed that the exceptions up to $N$, if there are any, number at most $C N^{1-c}$ for some constants $c, C > 0$.
- **Almost primes:** Chen Jingrun proved in 1973 that every sufficiently large even number is a prime plus a number that is either a prime or a product of two primes.
- **Three primes for odd numbers:** the "weak" Goldbach conjecture says that every odd number greater than 5 is a sum of three primes. Vinogradov proved it in 1937 for all sufficiently large odd numbers. In 2013 Harald Helfgott submitted a proof for all of them; it was accepted, and he has been revising it as the referee suggested. A consequence is that every even number from 4 on is a sum of at most four primes. Goldbach's conjecture would imply it (write $n = 3 + (n - 3)$), but not the other way round.

## Proofs

**None in this library.** This is a *statement-only* entry: the statement below is checked by Lean, but no Lean proof of it is given, because no proof is known. Nothing else in the library depends on it.

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ n : ℕ, 2 < n → Even n → ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = n
```

Read in plain English:

- `∀ n : ℕ,` "for every natural number $n$" (in Lean the natural numbers are $0, 1, 2, \ldots$),
- `2 < n → Even n →` "if $n$ is greater than 2 and $n$ is even",
- `∃ p q : ℕ,` "then there are natural numbers $p$ and $q$",
- `p.Prime ∧ q.Prime ∧ p + q = n` "such that $p$ is prime, $q$ is prime, and $p + q = n$".

Nothing says $p \ne q$, so $4 = 2 + 2$ and $10 = 5 + 5$ count, as in the usual statement. Mathlib's `Nat.Prime` excludes 0 and 1, and `Even n` means $n = r + r$ for some natural number $r$. Without the condition $2 < n$ the statement would be false (for $n = 0$ and $n = 2$), and without `Even n` it would be false for $n = 11$.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Wanted (not in the library yet):** The weak (ternary) Goldbach conjecture: every odd number greater than 5 is the sum of three primes (Helfgott, 2013)
- **Wanted (not in the library yet):** Chen's theorem: every sufficiently large even number is the sum of a prime and a number that is a prime or a product of two primes
- **Wanted (not in the library yet):** Vinogradov's theorem: every sufficiently large odd number is the sum of three primes
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Goldbach Conjecture](https://proofwiki.org/wiki/Goldbach_Conjecture): the statement, its origin in Goldbach's 1742 letter to Euler, and the related results of Vinogradov (1937) and Chen (1973)
- [Wikipedia: Goldbach's conjecture](https://en.wikipedia.org/wiki/Goldbach%27s_conjecture): the statement, the 1742 letters, the computer verification up to $4 \times 10^{18}$, the partial results (almost all even numbers, Chen, Montgomery–Vaughan), the weak conjecture, and the growth of the number of ways
