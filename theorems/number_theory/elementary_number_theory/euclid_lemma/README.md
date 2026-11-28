# Euclid's lemma

<!-- BEGIN GENERATED: badges -->
**Level:** [1 · Arithmetic](../../../../levels/level-1.md) · **Areas:** [Elementary number theory](../../../../categories/elementary_number_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

If a prime $p$ divides a product $a \cdot b$, then $p$ divides $a$ or $p$ divides $b$.

$$
p \text{ prime and } p \mid a b \implies p \mid a \text{ or } p \mid b
$$

## What it means

A prime can't "hide" in a product: if it divides the product, it must already divide one of the factors.

Example: $7 \mid 4 \cdot 21 = 84$, and indeed $7 \mid 21$.

The word **prime** is essential. With $6$, which is not prime: $6 \mid 4 \cdot 9 = 36$, but $6 \nmid 4$ and $6 \nmid 9$. The 6 is split across the two factors, the 2 inside the 4 and the 3 inside the 9. A prime can't be split like that.

| $p$ | $a \cdot b$ | $p \mid ab$? | $p \mid a$ or $p \mid b$? |
|---|---|---|---|
| 7 (prime) | $4 \cdot 21 = 84$ | yes | yes: $7 \mid 21$ |
| 5 (prime) | $15 \cdot 8 = 120$ | yes | yes: $5 \mid 15$ |
| 6 (not prime) | $4 \cdot 9 = 36$ | yes | **no** |

## Why it matters

Euclid's lemma is the heart of [unique prime factorization](../fundamental_theorem_of_arithmetic/): it is what makes two different factorizations of the same number impossible. It also gives the classic proof that [√2 is irrational](../sqrt_two_irrational/) (with $p = 2$: if $2 \mid n^2$ then $2 \mid n$).

This version is for natural numbers. The same holds for integers, because signs don't affect divisibility.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Proof using Bézout's identity](proofs/bezout/) | If $p \nmid a$, write $1 = p x + a y$ and multiply by $b$ | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ p a b : ℕ, p.Prime → p ∣ a * b → p ∣ a ∨ p ∣ b
```

Read in plain English:

- `∀ p a b : ℕ,` "for all natural numbers `p`, `a` and `b`",
- `p.Prime →` "if `p` is prime, then",
- `p ∣ a * b →` "if `p` divides `a · b`, then",
- `p ∣ a ∨ p ∣ b` "`p` divides `a`, or `p` divides `b`".

<!-- BEGIN GENERATED: connections -->
## Connections

- **Builds on:** [Bézout's identity](../bezout_identity/README.md)
- **Used by:** [Fermat's little theorem](../fermat_little_theorem/README.md) · [Fundamental theorem of arithmetic](../fundamental_theorem_of_arithmetic/README.md) · [√2 is irrational](../sqrt_two_irrational/README.md)
- **Wanted (not in the library yet):** Euclid's lemma for integers (a and b allowed to be negative)
- **Wanted (not in the library yet):** Generalized Euclid's lemma: if n divides a·b and gcd(n, a) = 1, then n divides b
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Euclid's Lemma for Prime Divisors](https://proofwiki.org/wiki/Euclid%27s_Lemma_for_Prime_Divisors): statement and general result
- [Wikipedia: Euclid's lemma](https://en.wikipedia.org/wiki/Euclid%27s_lemma): statement, proof via Bézout's identity, history
