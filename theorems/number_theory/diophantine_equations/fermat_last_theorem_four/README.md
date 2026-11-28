# Fermat's Last Theorem for n = 4

<!-- BEGIN GENERATED: badges -->
**Level:** [7 · Research](../../../../levels/level-7.md) · **Areas:** [Diophantine equations](../../../../categories/diophantine_equations.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

The sum of the fourth powers of two positive whole numbers is never the fourth power of a whole number.

$$
a^4 + b^4 \ne c^4 \qquad \text{for all whole numbers } a, b, c \ge 1.
$$

## What it means

For squares, the equation has many solutions: $3^2 + 4^2 = 5^2$, $5^2 + 12^2 = 13^2$, and in general the sides of every right triangle with whole-number sides (see the [Pythagorean theorem](../../../geometry/euclidean_geometry/pythagorean_theorem/)). For fourth powers there are none. The fourth powers are

$$
1,\ 16,\ 81,\ 256,\ 625,\ 1296,\ 2401,\ 4096,\ \ldots
$$

and adding two of them never lands on another one:

| $a$ | $b$ | $a^4 + b^4$ | nearest fourth powers |
|---|---|---|---|
| 1 | 1 | 2 | $1 < 2 < 16$ |
| 1 | 2 | 17 | $16 < 17 < 81$ |
| 2 | 3 | 97 | $81 < 97 < 256$ |
| 3 | 4 | 337 | $256 < 337 < 625$ |
| 4 | 5 | 881 | $625 < 881 < 1296$ |
| 5 | 6 | 1921 | $1296 < 1921 < 2401$ |

A table can only check finitely many cases. The theorem says that no pair, however large, works.

The proof shows something stronger: $x^4 + y^4$ is never even a **square** $z^2$ when $x, y \ge 1$. Since $c^4 = (c^2)^2$ is a square, this rules out $a^4 + b^4 = c^4$. The method is Fermat's **infinite descent**: from any solution one builds a smaller one, and positive whole numbers cannot get smaller forever.

![One step of the descent: from x⁴ + y⁴ = z², two Pythagorean triples lead to j⁴ + k⁴ = i² with i smaller than z.](figures/descent.svg)

## Why it matters

In 1637 Pierre de Fermat noted in the margin of his copy of Diophantus's *Arithmetica* that $x^n + y^n = z^n$ has no solutions in positive whole numbers for any exponent $n \ge 3$, without giving a proof. The case $n = 4$ is the only part for which a proof by Fermat survives, and it is one of the first uses of infinite descent. It also reduces the general problem: every $n \ge 3$ is a multiple of 4 or of an odd prime $p$, and a solution for $n = 4k$ or $n = pk$ would give one for 4 or for $p$ (replace $a$ by $a^k$, and so on). So after this case only odd prime exponents remained, starting with $n = 3$. The full theorem was proved by Andrew Wiles in 1995.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Infinite descent](proofs/infinite_descent/) | Parametrize two Pythagorean triples to turn a solution of $x^4 + y^4 = z^2$ into a smaller one | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ a b c : ℕ, a ≠ 0 → b ≠ 0 → c ≠ 0 → a ^ 4 + b ^ 4 ≠ c ^ 4
```

Read in plain English:

- `∀ a b c : ℕ` "for all natural numbers $a$, $b$, $c$" (in Lean the natural numbers are $0, 1, 2, \ldots$),
- `a ≠ 0 → b ≠ 0 → c ≠ 0 →` "if none of them is 0", so all three are positive,
- `a ^ 4 + b ^ 4 ≠ c ^ 4` "then $a^4 + b^4$ is not equal to $c^4$".

The conditions $a, b, c \ne 0$ are needed: $0^4 + 1^4 = 1^4$. The statement is the same as Mathlib's `FermatLastTheoremFor 4`, written out. Allowing negative integers would change nothing, because fourth powers ignore signs.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [Fermat's Last Theorem for n = 3](../fermat_last_theorem_three/README.md) · [Pythagorean theorem](../../../geometry/euclidean_geometry/pythagorean_theorem/README.md)
- **Wanted (not in the library yet):** Fermat's Last Theorem: xⁿ + yⁿ = zⁿ has no solutions in positive integers for n ≥ 3 (Wiles, 1995)
- **Wanted (not in the library yet):** Fermat's right triangle theorem: no right triangle with whole-number sides has an area that is a perfect square
- **Wanted (not in the library yet):** x⁴ − y⁴ = z² has no solutions in positive integers
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Fermat's Right Triangle Theorem](https://proofwiki.org/wiki/Fermat%27s_Right_Triangle_Theorem): the statement that $x^4 + y^4 = z^2$ has no solutions in positive integers, and Fermat's proof by descent with two Pythagorean triples
- [ProofWiki: Sum of two Fourth Powers cannot be Fourth Power](https://proofwiki.org/wiki/Sum_of_two_Fourth_Powers_cannot_be_Fourth_Power): the statement, and the history (Fermat's outline, Euler's complete proof)
- [Wikipedia: Proof of Fermat's Last Theorem for specific exponents](https://en.wikipedia.org/wiki/Proof_of_Fermat%27s_Last_Theorem_for_specific_exponents): the case $n = 4$ as Fermat's surviving proof by infinite descent, and the reduction of the general theorem to $n = 4$ and the odd primes
