# Bézout's identity

<!-- BEGIN GENERATED: badges -->
**Level:** [1 · Arithmetic](../../../../levels/level-1.md) · **Areas:** [Elementary number theory](../../../../categories/elementary_number_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

For any integers $a$ and $b$, there are integers $x$ and $y$ such that

$$
\gcd(a, b) = a x + b y.
$$

## What it means

The **greatest common divisor** $\gcd(a, b)$ is the largest number that divides both $a$ and $b$. For example $\gcd(12, 18) = 6$ and $\gcd(8, 15) = 1$.

Bézout's identity says the gcd can always be built from $a$ and $b$ by multiplying each by some integer (possibly negative) and adding:

| $a$ | $b$ | $\gcd(a, b)$ | $x$ | $y$ | check |
|---|---|---|---|---|---|
| 12 | 18 | 6 | $-1$ | $1$ | $-12 + 18 = 6$ |
| 8 | 15 | 1 | $2$ | $-1$ | $16 - 15 = 1$ |
| 240 | 46 | 2 | $-9$ | $47$ | $-2160 + 2162 = 2$ |

A way to picture it: with only a 12-litre jug and an 18-litre jug, the amounts you can measure by filling and pouring out are exactly the multiples of 6.

## Why it matters

Bézout's identity is the key to [Euclid's lemma](../euclid_lemma/) (if a prime divides a product, it divides a factor), and through it to [unique prime factorization](../fundamental_theorem_of_arithmetic/). It is also how computers find inverses in modular arithmetic, which public-key cryptography such as RSA relies on.

**Note on zero:** most sources state the identity for $a, b$ not both zero. This version also includes $a = b = 0$: Lean defines $\gcd(0, 0) = 0$, and $0 = 0 \cdot x + 0 \cdot y$ holds.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Euclidean algorithm proof](proofs/euclidean_algorithm/) | Run Euclid's algorithm and carry the combination back up through each step | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ a b : ℤ, ∃ x y : ℤ, (Int.gcd a b : ℤ) = a * x + b * y
```

Read in plain English:

- `∀ a b : ℤ,` "for all integers `a` and `b`",
- `∃ x y : ℤ,` "there are integers `x` and `y`",
- `(Int.gcd a b : ℤ)` "the greatest common divisor of `a` and `b`". `Int.gcd` gives a natural number, and `( … : ℤ)` treats it as an integer so it can be compared with the right-hand side,
- `= a * x + b * y` "equals `a·x + b·y`".

<!-- BEGIN GENERATED: connections -->
## Connections

- **Used by:** [Chinese remainder theorem](../chinese_remainder_theorem/README.md) · [Euclid's lemma](../euclid_lemma/README.md)
- **Wanted (not in the library yet):** gcd(a, b) is the smallest positive number of the form a·x + b·y
- **Wanted (not in the library yet):** The Euclidean algorithm computes gcd(a, b) and always stops
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Bézout's Identity](https://proofwiki.org/wiki/B%C3%A9zout%27s_Identity): statement and proofs
- [Wikipedia: Bézout's identity](https://en.wikipedia.org/wiki/B%C3%A9zout%27s_identity): statement, extended Euclidean algorithm, examples
