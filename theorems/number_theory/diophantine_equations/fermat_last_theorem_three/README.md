# Fermat's Last Theorem for n = 3

<!-- BEGIN GENERATED: badges -->
**Level:** [7 · Research](../../../../levels/level-7.md) · **Areas:** [Diophantine equations](../../../../categories/diophantine_equations.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

The sum of the cubes of two positive whole numbers is never the cube of a whole number.

$$
a^3 + b^3 \ne c^3 \qquad \text{for all whole numbers } a, b, c \ge 1.
$$

## What it means

The cubes are $1, 8, 27, 64, 125, 216, 343, 512, 729, 1000, \ldots$. Two of them never add up to a third, although they can come within 1:

$$
6^3 + 8^3 = 216 + 512 = 728 = 9^3 - 1, \qquad 9^3 + 10^3 = 729 + 1000 = 1729 = 12^3 + 1.
$$

Near misses like these show that no simple size argument can work: the proof has to use arithmetic.

One part of the proof is short. Every cube leaves remainder $0$, $1$ or $8$ when divided by $9$, and remainder $0$ only when the number is a multiple of 3:

| $n \bmod 9$ | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|---|---|---|
| $n^3 \bmod 9$ | 0 | 1 | 8 | 0 | 1 | 8 | 0 | 1 | 8 |

So if none of $a$, $b$, $c$ is a multiple of 3, then $a^3 + b^3 - c^3$ is $\pm 1 \pm 1 \pm 1$ modulo 9, which is $\pm 1$ or $\pm 3$ and never $0$. The hard part is when 3 divides one of the numbers. There the proof moves to the **Eisenstein integers** $a + b\omega$, where $\omega$ is a complex cube root of 1, because in them $a^3 + b^3$ splits into three linear factors.

![The Eisenstein integers a + bω form a triangular lattice; the six units ±1, ±ω, ±ω² form a hexagon around 0, and the prime λ = ω − 1 satisfies λ² = −3ω.](figures/eisenstein.svg)

## Why it matters

After [the case n = 4](../fermat_last_theorem_four/), which Fermat settled himself, Fermat's Last Theorem only had to be proved for odd prime exponents, and 3 is the first. Leonhard Euler published a proof in 1770. It had a gap, but Euler had proved the missing lemma (about numbers of the form $u^2 + 3v^2$) in other work, so he is credited with the first proof. The idea of factoring $x^p + y^p$ with roots of unity led Gabriel Lamé and Ernst Kummer, in the 1840s, to the question of when such number systems still have unique factorization into primes, and from there to ideal numbers and much of algebraic number theory. The full theorem, for every exponent, was proved by Andrew Wiles in 1995.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Descent in the Eisenstein integers](proofs/eisenstein_descent/) | Cubes modulo 9 when 3 divides none of $a, b, c$; otherwise factor $a^3 + b^3 = (a + b)(a + \omega b)(a + \omega^2 b)$ and descend on the power of $\lambda = \omega - 1$ dividing $c$ | mathlib |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ a b c : ℕ, a ≠ 0 → b ≠ 0 → c ≠ 0 → a ^ 3 + b ^ 3 ≠ c ^ 3
```

Read in plain English:

- `∀ a b c : ℕ` "for all natural numbers $a$, $b$, $c$" (in Lean the natural numbers are $0, 1, 2, \ldots$),
- `a ≠ 0 → b ≠ 0 → c ≠ 0 →` "if none of them is 0", so all three are positive,
- `a ^ 3 + b ^ 3 ≠ c ^ 3` "then $a^3 + b^3$ is not equal to $c^3$".

The conditions $a, b, c \ne 0$ are needed: $0^3 + 1^3 = 1^3$. The statement is the same as Mathlib's `FermatLastTheoremFor 3`, written out. It also rules out solutions in nonzero integers of either sign, since a cube changes sign with its base and the equation can be rearranged (for example $a^3 + (-b)^3 = c^3$ is $c^3 + b^3 = a^3$), but the Lean statement does not say this separately.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [Fermat's Last Theorem for n = 4](../fermat_last_theorem_four/README.md)
- **Wanted (not in the library yet):** Fermat's Last Theorem: xⁿ + yⁿ = zⁿ has no solutions in positive integers for n ≥ 3 (Wiles, 1995)
- **Wanted (not in the library yet):** The Eisenstein integers ℤ[ω] have unique factorization into primes (they form a Euclidean domain)
- **Wanted (not in the library yet):** Fermat's Last Theorem for n = 5 (Dirichlet and Legendre, around 1825)
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Fermat's Last Theorem/Cubic](https://proofwiki.org/wiki/Fermat%27s_Last_Theorem/Cubic): the statement, and that Euler proved it
- [Wikipedia: Fermat's Last Theorem](https://en.wikipedia.org/wiki/Fermat%27s_Last_Theorem): history (Euler's 1770 proof and its gap; Lamé, Kummer and unique factorization; Wiles)
- [Wikipedia: Eisenstein integer](https://en.wikipedia.org/wiki/Eisenstein_integer): the ring $\mathbb{Z}[\omega]$, its six units, unique factorization, and the primes dividing 3
- [Wikipedia: Proof of Fermat's Last Theorem for specific exponents](https://en.wikipedia.org/wiki/Proof_of_Fermat%27s_Last_Theorem_for_specific_exponents): Euler's descent for $n = 3$, and later proofs
