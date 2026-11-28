# Fermat's theorem on sums of two squares

<!-- BEGIN GENERATED: badges -->
**Level:** [6 · Graduate](../../../../levels/level-6.md) · **Areas:** [Diophantine equations](../../../../categories/diophantine_equations.md) · [Elementary number theory](../../../../categories/elementary_number_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

A prime number $p$ is the sum of two squares exactly when $p = 2$ or $p$ leaves remainder 1 when divided by 4:

$$
p = a^2 + b^2 \text{ for some whole numbers } a, b \quad \iff \quad p \not\equiv 3 \pmod 4.
$$

## What it means

Every odd prime leaves remainder 1 or 3 when divided by 4. The theorem sorts them by this remainder:

| Primes $p \equiv 1 \pmod 4$ | as $a^2 + b^2$ | Primes $p \equiv 3 \pmod 4$ |
|---|---|---|
| 5 | $1^2 + 2^2$ | 3 |
| 13 | $2^2 + 3^2$ | 7 |
| 17 | $1^2 + 4^2$ | 11 |
| 29 | $2^2 + 5^2$ | 19 |
| 37 | $1^2 + 6^2$ | 23 |
| 41 | $4^2 + 5^2$ | 31 |

and $2 = 1^2 + 1^2$. The primes in the right column are never sums of two squares. That half is easy: a square leaves remainder 0 or 1 when divided by 4 ($(2m)^2 = 4m^2$ and $(2m + 1)^2 = 4(m^2 + m) + 1$), so a sum of two squares leaves remainder 0, 1 or 2, never 3.

The surprising half is that **every** prime of the form $4k + 1$ is a sum of two squares. The proof below finds the two squares in two moves. First, a number $x$ with $x^2 \equiv -1 \pmod p$ exists, by [Wilson's theorem](../../elementary_number_theory/wilson_theorem/). Second, the [pigeonhole principle](../../../combinatorics/enumerative_combinatorics/pigeonhole_principle/) finds small numbers $a, b$ with $a \equiv x b \pmod p$; then $a^2 + b^2 \equiv x^2 b^2 + b^2 \equiv 0 \pmod p$, and since $a^2 + b^2$ is small, it equals $p$.

![For p = 13 and x = 5: a 4 × 4 grid of the remainders of u − 5v modulo 13. Two of the 16 cells agree, (0, 0) and (2, 3), which gives a = 2, b = 3 and 2² + 3² = 13.](figures/pigeonhole_13.svg)

## Why it matters

It is one of the first results that links primes to a quadratic form, $a^2 + b^2$, and the starting point of the theory of which numbers a quadratic form represents. Combined with the identity $(a^2 + b^2)(c^2 + d^2) = (ac - bd)^2 + (ad + bc)^2$, it shows exactly which whole numbers are sums of two squares: those in which every prime factor of the form $4k + 3$ appears to an even power. In the Gaussian integers $a + bi$ it says that $p = (a + bi)(a - bi)$ splits exactly when $p \not\equiv 3 \pmod 4$. Girard made the observation in 1625, Fermat stated the theorem in a letter to Mersenne dated 25 December 1640 (hence the name "Fermat's Christmas theorem") without a proof, and Euler gave the first proof, by infinite descent, around 1749.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Thue's lemma](proofs/thue_lemma/) | Wilson's theorem gives $x$ with $x^2 \equiv -1 \pmod p$; the pigeonhole principle gives small $a, b$ with $a \equiv x b \pmod p$, so $p$ divides $a^2 + b^2 < 2p$ | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ p : ℕ, p.Prime → (p % 4 ≠ 3 ↔ ∃ a b : ℕ, a ^ 2 + b ^ 2 = p)
```

Read in plain English:

- `∀ p : ℕ, p.Prime →` "for every prime number $p$",
- `p % 4 ≠ 3` "$p$ does not leave remainder 3 when divided by 4" (for a prime: $p = 2$ or $p \equiv 1 \pmod 4$),
- `↔ ∃ a b : ℕ, a ^ 2 + b ^ 2 = p` "exactly when $p = a^2 + b^2$ for some natural numbers $a$ and $b$".

The squares are of natural numbers, which loses nothing, since $(-a)^2 = a^2$; $a = 0$ is allowed but never happens for a prime, which is not a perfect square. The statement includes both directions; the uniqueness of the representation (up to order) is not part of it.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Builds on:** [The pigeonhole principle](../../../combinatorics/enumerative_combinatorics/pigeonhole_principle/README.md) · [Wilson's theorem](../../elementary_number_theory/wilson_theorem/README.md)
- **Related:** [There are infinitely many primes of the form 4k + 3](../../elementary_number_theory/infinitely_many_primes_3_mod_4/README.md) · [Lagrange's four-square theorem](../lagrange_four_squares/README.md)
- **Wanted (not in the library yet):** Sum of two squares theorem: n is a sum of two squares exactly when every prime factor of n of the form 4k + 3 appears to an even power
- **Wanted (not in the library yet):** The representation p = a² + b² of a prime p ≡ 1 (mod 4) is unique up to order and signs
- **Wanted (not in the library yet):** Brahmagupta–Fibonacci identity: (a² + b²)(c² + d²) = (ac − bd)² + (ad + bc)²
- **Wanted (not in the library yet):** Zagier's one-sentence proof of Fermat's theorem on sums of two squares
<!-- END GENERATED: connections -->

## Sources

- [Wikipedia: Fermat's theorem on sums of two squares](https://en.wikipedia.org/wiki/Fermat%27s_theorem_on_sums_of_two_squares): the statement, examples, the easy direction, the extension to all numbers, history
- [Wikipedia: Thue's lemma](https://en.wikipedia.org/wiki/Thue%27s_lemma): the proof with Thue's lemma, the pigeonhole principle and Wilson's theorem
- [ProofWiki: Fermat's Two Squares Theorem](https://proofwiki.org/wiki/Fermat%27s_Two_Squares_Theorem): the statement, with $p = 2$ included
