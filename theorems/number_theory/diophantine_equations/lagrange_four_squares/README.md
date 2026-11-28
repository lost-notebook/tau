# Lagrange's four-square theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [6 · Graduate](../../../../levels/level-6.md) · **Areas:** [Diophantine equations](../../../../categories/diophantine_equations.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

Every natural number is a sum of four squares of whole numbers:

$$
n = a^2 + b^2 + c^2 + d^2 \quad \text{for some } a, b, c, d \in \{0, 1, 2, \ldots\}.
$$

## What it means

Squares may be repeated and may be $0$. Some small examples:

| $n$ | as a sum of four squares |
|---|---|
| 0 | $0^2 + 0^2 + 0^2 + 0^2$ |
| 3 | $1^2 + 1^2 + 1^2 + 0^2$ |
| 7 | $2^2 + 1^2 + 1^2 + 1^2$ |
| 15 | $3^2 + 2^2 + 1^2 + 1^2$ |
| 31 | $5^2 + 2^2 + 1^2 + 1^2$ |
| 2026 | $45^2 + 1^2 + 0^2 + 0^2$ |

Four is the right number: $7$ is not a sum of three squares (the only squares below 7 are 0, 1 and 4, and no three of them add up to 7), and neither is any number $8m + 7$. Two squares are not enough either: by [Fermat's theorem on sums of two squares](../fermat_two_squares/), the prime 3 is not a sum of two squares.

## Why it matters

It answers the question "how many squares are needed to write every number?", the case $k = 2$ of Waring's problem about $k$-th powers. The examples in Diophantus's *Arithmetica* show that he knew the statement; Bachet stated it in the notes of his Latin translation of that book in 1621, and it was first proved by Lagrange in 1770. The proof uses Euler's four-square identity. Later results refine it: Legendre found which numbers need all four squares (those of the form $4^k (8m + 7)$), and Jacobi counted the number of ways to write $n$ as a sum of four squares.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Lagrange's descent](proofs/lagrange_descent/) | Euler's identity reduces the theorem to primes; for a prime $p$, the smallest multiple $m p$ that is a sum of four squares must have $m = 1$, since any $m > 1$ yields a smaller one | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ n : ℕ, ∃ a b c d : ℕ, a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 = n
```

Read in plain English: "for every natural number $n$ there are natural numbers $a$, $b$, $c$, $d$ with $a^2 + b^2 + c^2 + d^2 = n$".

Natural numbers include 0, so $0 = 0^2 + 0^2 + 0^2 + 0^2$ is covered, and squares of zero are allowed in general. Using natural numbers instead of integers changes nothing, since $(-a)^2 = a^2$.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [Fermat's theorem on sums of two squares](../fermat_two_squares/README.md)
- **Wanted (not in the library yet):** Euler's four-square identity: a product of two sums of four squares is a sum of four squares
- **Wanted (not in the library yet):** Legendre's three-square theorem: n is a sum of three squares exactly when n is not of the form 4ᵏ(8m + 7)
- **Wanted (not in the library yet):** Jacobi's four-square theorem: the number of ways to write n as a sum of four squares of integers
- **Wanted (not in the library yet):** Waring's problem: for every k, every natural number is a sum of a bounded number of k-th powers
<!-- END GENERATED: connections -->

## Sources

- [Wikipedia: Lagrange's four-square theorem](https://en.wikipedia.org/wiki/Lagrange%27s_four-square_theorem): the statement, examples, the descent proof, history and refinements
- [ProofWiki: Lagrange's Four Square Theorem](https://proofwiki.org/wiki/Lagrange%27s_Four_Square_Theorem): the statement and a descent proof, including the case of an even multiplier
- [Wikipedia: Euler's four-square identity](https://en.wikipedia.org/wiki/Euler%27s_four-square_identity): the identity behind the reduction to primes
