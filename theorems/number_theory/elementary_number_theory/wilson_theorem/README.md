# Wilson's theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [5 · Upper undergraduate](../../../../levels/level-5.md) · **Areas:** [Elementary number theory](../../../../categories/elementary_number_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

For every prime number $p$, the product $1 \cdot 2 \cdots (p - 1)$ is one less than a multiple of $p$:

$$
(p - 1)! \equiv -1 \pmod{p}
$$

## What it means

Here $n! = 1 \cdot 2 \cdots n$ ("$n$ factorial"), and $x \equiv y \pmod p$ means that $p$ divides $x - y$ (see [Fermat's little theorem](../fermat_little_theorem/)). So the theorem says that $p$ divides $(p - 1)! + 1$.

| $p$ | 2 | 3 | 5 | 7 | 11 |
|---|---|---|---|---|---|
| $(p - 1)!$ | 1 | 2 | 24 | 720 | 3628800 |
| $(p - 1)! + 1$ | 2 | 3 | 25 | 721 | 3628801 |
| divided by $p$ | 1 | 1 | 5 | 103 | 329891 |

The prime matters. For $n = 6$: $5! = 120$, and $121$ is not a multiple of 6; in fact $5!$ is itself a multiple of 6. For every composite $n > 4$, $(n - 1)!$ is a multiple of $n$.

Why it is true: modulo a prime $p$, every number $1, \ldots, p - 1$ has an **inverse**, a partner whose product with it leaves remainder 1. The numbers pair off with their partners, and each pair multiplies to 1. Only $1$ and $p - 1$ are their own partners, so the whole product is $1 \cdot (p - 1) \equiv -1$.

![The numbers 1 to 10 paired with their inverses modulo 11: 2 with 6, 3 with 4, 5 with 9, 7 with 8; 1 and 10 are their own inverses.](figures/inverse_pairs.svg)

## Why it matters

It is a characterization of primes: its converse is also true (if $(n - 1)! \equiv -1 \pmod n$ with $n > 1$, then $n$ is prime), so it gives a test for primality, though computing $(n - 1)!$ is far too slow to be practical. It is used to find square roots of $-1$ modulo primes $p \equiv 1 \pmod 4$: $\left(\left(\tfrac{p-1}{2}\right)!\right)^2 \equiv -1$. It was stated around the year 1000 by Ibn al-Haytham; Edward Waring published it in 1770, crediting his student John Wilson, and Lagrange gave the first proof in 1771.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Pairing with inverses](proofs/inverse_pairs/) | Pair each of $2, \ldots, p - 2$ with its inverse modulo $p$; each pair multiplies to 1, leaving $1 \cdot (p - 1) \equiv -1$ | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ p : ℕ, p.Prime → ((p - 1).factorial : ℤ) ≡ -1 [ZMOD p]
```

Read in plain English:

- `∀ p : ℕ, p.Prime →` "for every prime number `p`",
- `(p - 1).factorial` "$(p - 1)!$". The subtraction is between natural numbers, where $a - b$ is cut off at 0; since a prime is at least 2, `p - 1` is the true $p - 1 \geq 1$ here,
- `(… : ℤ) ≡ -1 [ZMOD p]` "is congruent to $-1$ modulo $p$". The factorial is turned into an integer so that $-1$ makes sense, and `Int.ModEq` means $p$ divides $(p - 1)! - (-1) = (p - 1)! + 1$.

Only this direction is stated (the converse is listed under "wanted" below).

<!-- BEGIN GENERATED: connections -->
## Connections

- **Used by:** [Fermat's theorem on sums of two squares](../../diophantine_equations/fermat_two_squares/README.md)
- **Related:** [Fermat's little theorem](../fermat_little_theorem/README.md)
- **Wanted (not in the library yet):** Converse of Wilson's theorem: if n > 1 and (n − 1)! ≡ −1 (mod n), then n is prime
- **Wanted (not in the library yet):** Every nonzero remainder modulo a prime has a multiplicative inverse
- **Wanted (not in the library yet):** −1 is a square modulo an odd prime p exactly when p ≡ 1 (mod 4)
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Wilson's Theorem/Necessary Condition](https://proofwiki.org/wiki/Wilson%27s_Theorem/Necessary_Condition): the statement for primes and the proof by pairing inverses
- [Wikipedia: Wilson's theorem](https://en.wikipedia.org/wiki/Wilson%27s_theorem): statement and converse, the pairing proof, a table of examples, history
