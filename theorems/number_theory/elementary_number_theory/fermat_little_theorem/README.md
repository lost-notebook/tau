# Fermat's little theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [3 · Pre-university](../../../../levels/level-3.md) · **Areas:** [Elementary number theory](../../../../categories/elementary_number_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

For every prime number $p$ and every natural number $a$:

$$
a^p \equiv a \pmod{p}
$$

That is, $a^p - a$ is a multiple of $p$.

## What it means

The notation $x \equiv y \pmod{p}$, read "$x$ is **congruent** to $y$ modulo $p$", means that $x$ and $y$ leave the same remainder when divided by $p$; equivalently, $p$ divides $x - y$. Think of a clock with $p$ hours: congruent numbers land on the same hour.

Example with $p = 7$ and $a = 2$: $2^7 = 128$, and $128 - 2 = 126 = 7 \cdot 18$. ✓

Example with $p = 5$: raise each number to the 5th power and look at the remainder when dividing by 5.

| $a$ | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---|---|---|---|---|---|---|
| $a^5$ | 0 | 1 | 32 | 243 | 1024 | 3125 | 7776 |
| remainder of $a^5$ | 0 | 1 | 2 | 3 | 4 | 0 | 1 |
| remainder of $a$ | 0 | 1 | 2 | 3 | 4 | 0 | 1 |

The last two rows agree, as the theorem says.

The prime matters. For $p = 4$, which is not prime: $2^4 = 16$, and $16 - 2 = 14$ is not a multiple of 4.

When $p$ does not divide $a$, you may cancel one factor $a$ and get the other common form of the theorem, $a^{p-1} \equiv 1 \pmod{p}$. For instance $3^4 = 81 = 5 \cdot 16 + 1$.

## Why it matters

It is one of the fundamental results of elementary number theory. It gives a fast test that catches many composite numbers: if $a^n \not\equiv a \pmod{n}$ for some $a$, then $n$ is not prime, even though the test never finds a factor. This idea is the Fermat primality test, and the Miller–Rabin primality test builds on an extension of it. Its generalization, Euler's theorem, is used in the RSA encryption system. Fermat stated it in a letter in 1640 without proof; Euler published the first proof in 1736. The word "little" distinguishes it from Fermat's Last Theorem.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Induction with the binomial theorem](proofs/binomial_induction/) | Induction on $a$: by the [binomial theorem](../../../combinatorics/enumerative_combinatorics/binomial_theorem/), $(a + 1)^p \equiv a^p + 1$, because $p$ divides every middle coefficient $\binom{p}{k}$ | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ p a : ℕ, p.Prime → a ^ p ≡ a [MOD p]
```

Read in plain English:

- `∀ p a : ℕ,` "for all natural numbers `p` and `a`",
- `p.Prime →` "if `p` is prime",
- `a ^ p ≡ a [MOD p]` "then $a^p \equiv a \pmod{p}$": `Nat.ModEq p (a ^ p) a`, which Mathlib defines as `a ^ p % p = a % p`, "$a^p$ and $a$ leave the same remainder when divided by $p$".

This is the form $a^p \equiv a$, which needs no condition on $a$. The other common form, $a^{p-1} \equiv 1 \pmod p$ for $p \nmid a$, would need natural-number subtraction in the exponent (harmless here, since $p \geq 2$) and the extra hypothesis; it follows from this one by cancelling $a$, and is listed under "wanted" below. The statement is for natural numbers $a \geq 0$; for negative integers it is also true, and follows by adding a multiple of $p$ to make $a$ positive.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Builds on:** [The binomial theorem](../../../combinatorics/enumerative_combinatorics/binomial_theorem/README.md) · [Euclid's lemma](../euclid_lemma/README.md)
- **Generalized by:** [Euler's theorem](../euler_totient_theorem/README.md)
- **Related:** [Lagrange's theorem](../../../algebra/group_theory/lagrange_theorem/README.md) · [Law of quadratic reciprocity](../quadratic_reciprocity/README.md) · [Wilson's theorem](../wilson_theorem/README.md)
- **Wanted (not in the library yet):** Fermat's little theorem in the form a^(p−1) ≡ 1 (mod p) when p does not divide a
- **Wanted (not in the library yet):** Euler's theorem: a^φ(n) ≡ 1 (mod n) when gcd(a, n) = 1
- **Wanted (not in the library yet):** Wilson's theorem: (p − 1)! ≡ −1 (mod p) for every prime p
- **Wanted (not in the library yet):** Freshman's dream: (a + b)^p ≡ a^p + b^p (mod p) for every prime p
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Fermat's Little Theorem](https://proofwiki.org/wiki/Fermat%27s_Little_Theorem): the statement $n^{p-1} \equiv 1$ for $p \nmid n$, and the corollary $n^p \equiv n$
- [Wikipedia: Fermat's little theorem](https://en.wikipedia.org/wiki/Fermat%27s_little_theorem): statement, examples, history, the primality test and RSA
- [Wikipedia: Proofs of Fermat's little theorem](https://en.wikipedia.org/wiki/Proofs_of_Fermat%27s_little_theorem): the proof by induction with the binomial theorem
