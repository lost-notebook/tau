# Fermat's Last Theorem

<!-- BEGIN GENERATED: badges -->
> **Statement only: not proven in this library.** Proved by Andrew Wiles, with Richard Taylor, in 1994–95. That proof is not yet formalized in Lean (a formalization project is underway), so this library states the theorem without proving it.

**Level:** [7 · Research](../../../../levels/level-7.md) · **Areas:** [Diophantine equations](../../../../categories/diophantine_equations.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

For every exponent $n \ge 3$, the $n$-th power of a positive whole number is never the sum of the $n$-th powers of two positive whole numbers.

$$
a^n + b^n \ne c^n \qquad \text{for all whole numbers } n \ge 3 \text{ and } a, b, c \ge 1.
$$

## What it means

For $n = 2$ the equation has many solutions. They are the sides of right triangles with whole-number sides: $3^2 + 4^2 = 5^2$, $5^2 + 12^2 = 13^2$, $8^2 + 15^2 = 17^2$, and infinitely many more. Fermat's Last Theorem says that this stops completely from $n = 3$ on: no sum of two cubes is a cube, no sum of two fourth powers is a fourth power, and so on for every larger exponent.

Some sums come very close. For cubes:

| $a$ | $b$ | $a^3 + b^3$ | nearest cubes |
|---|---|---|---|
| 1 | 1 | 2 | $1 < 2 < 8$ |
| 3 | 4 | 91 | $64 < 91 < 125$ |
| 6 | 8 | 728 | $512 < 728 < 729 = 9^3$ |
| 10 | 15 | 4375 | $4096 < 4375 < 4913$ |

$6^3 + 8^3$ misses $9^3$ by just 1, but it does miss. A table can only check finitely many cases; the theorem says that no choice of $n \ge 3$, $a$, $b$, $c$, however large, ever works.

The conditions matter:

- **$n \ge 3$:** for $n = 2$ there are the Pythagorean triples above, and for $n = 1$ every sum works ($1 + 2 = 3$).
- **$a, b, c \ge 1$:** with a zero allowed there are trivial solutions, such as $0^n + 5^n = 5^n$.

## Why it matters

Pierre de Fermat wrote the claim around 1637 in the margin of his copy of Diophantus's *Arithmetica*, adding that the margin was too small for his proof. No such proof was ever found. For more than 350 years mathematicians proved it only for particular exponents: Fermat himself for $n = 4$, Euler for $n = 3$, later $n = 5$ and $n = 7$, then Kummer for all "regular" primes. Computer-assisted work extended this to every prime exponent below four million. The attempts shaped algebraic number theory: Kummer's "ideal numbers", the ancestors of ideals, grew out of work on factorizations that Lamé had tried to use to prove the theorem.

The general case was finally settled by connecting it with elliptic curves. Gerhard Frey, Jean-Pierre Serre and Ken Ribet showed that a solution would produce an elliptic curve that is not "modular". Andrew Wiles then proved that the relevant elliptic curves are all modular, so no solution can exist. His proof was announced in 1993. A gap found during review was repaired in 1994 with his former student Richard Taylor, and the proof was published in 1995. The method Wiles created to prove modularity has been influential throughout number theory since.

## What is known

**Proved by mathematicians:** the full theorem (Wiles, with Taylor, 1994–95). The general statement is accepted as a theorem.

**Formalized in Lean:** only special cases. Mathlib proves the cases $n = 3$ and $n = 4$, and it has the general statement as the definition `FermatLastTheorem`. A project to formalize Wiles's proof in Lean, building on Mathlib, is underway. This library has the two proven cases as separate entries: [Fermat's Last Theorem for n = 4](../fermat_last_theorem_four/) and [for n = 3](../fermat_last_theorem_three/).

**A useful reduction** (already known to Fermat's successors): every $n \ge 3$ is a multiple of 4 or of an odd prime $p$. If $n = mk$ and $a^n + b^n = c^n$, then $(a^k)^m + (b^k)^m = (c^k)^m$ is a solution for the exponent $m$. So it is enough to prove the theorem for $n = 4$ and for every odd prime $n$.

## Proofs

**None in this library.** This is a *statement-only* entry: the statement below is checked by Lean, but no Lean proof of it is given. Wiles's proof uses modular forms, Galois representations and elliptic curves at a depth that is not yet available in Mathlib, and its formalization is still in progress. Nothing else in the library depends on this statement.

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ n : ℕ, 3 ≤ n → ∀ a b c : ℕ, a ≠ 0 → b ≠ 0 → c ≠ 0 → a ^ n + b ^ n ≠ c ^ n
```

Read in plain English:

- `∀ n : ℕ, 3 ≤ n →` "for every natural number $n$ with $n \ge 3$",
- `∀ a b c : ℕ,` "and all natural numbers $a$, $b$, $c$" (in Lean the natural numbers are $0, 1, 2, \ldots$),
- `a ≠ 0 → b ≠ 0 → c ≠ 0 →` "if none of them is 0", so all three are positive,
- `a ^ n + b ^ n ≠ c ^ n` "then $a^n + b^n$ is not equal to $c^n$".

This is exactly Mathlib's definition `FermatLastTheorem` (for all $n \ge 3$, `FermatLastTheoremFor n`), written out; Lean accepts the two as the same by unfolding the definitions. Allowing negative integers would give an equivalent statement (Mathlib's `fermatLastTheoremFor_iff_int`): for $n$ odd a negative number can be moved to the other side of the equation, and for $n$ even the signs disappear.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Generalizes:** [Fermat's Last Theorem for n = 4](../fermat_last_theorem_four/README.md) · [Fermat's Last Theorem for n = 3](../fermat_last_theorem_three/README.md)
- **Wanted (not in the library yet):** The modularity theorem: every elliptic curve over the rational numbers is modular (Wiles, Taylor–Wiles, Breuil–Conrad–Diamond–Taylor)
- **Wanted (not in the library yet):** Ribet's theorem: the elliptic curve that Frey built from a solution of Fermat's equation would not be modular
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Fermat's Last Theorem](https://proofwiki.org/wiki/Fermat%27s_Last_Theorem): the statement for positive integers and $n > 2$, Fermat's note of about 1637, and Wiles's proof in 1994
- [Wikipedia: Fermat's Last Theorem](https://en.wikipedia.org/wiki/Fermat%27s_Last_Theorem): the history, the special cases and the reduction to $n = 4$ and odd primes, and the route of the proof through elliptic curves and the modularity conjecture (Frey, Serre, Ribet, Wiles, Taylor)
- [Mathlib source: `Mathlib/NumberTheory/FLT/Basic.lean`](https://github.com/leanprover-community/mathlib4/blob/master/Mathlib/NumberTheory/FLT/Basic.lean): the definition `FermatLastTheorem`, and the note that a Lean formalization of the proof is in progress
