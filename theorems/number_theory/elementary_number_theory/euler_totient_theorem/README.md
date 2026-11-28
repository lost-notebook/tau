# Euler's theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [5 · Upper undergraduate](../../../../levels/level-5.md) · **Areas:** [Elementary number theory](../../../../categories/elementary_number_theory.md) · [Group theory](../../../../categories/group_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

If $a$ and $n$ have no common factor, then $a$ raised to the power $\varphi(n)$ leaves remainder 1 when divided by $n$:

$$
\gcd(a, n) = 1 \quad \Longrightarrow \quad a^{\varphi(n)} \equiv 1 \pmod{n}
$$

## What it means

**Euler's totient** $\varphi(n)$ counts the numbers from $1$ to $n$ that have no common factor with $n$ (are **coprime** to $n$). For $n = 10$ these are $1, 3, 7, 9$, so $\varphi(10) = 4$. For a prime $p$, every number from 1 to $p - 1$ is coprime to $p$, so $\varphi(p) = p - 1$.

The congruence $x \equiv y \pmod n$ means that $x$ and $y$ leave the same remainder when divided by $n$ (see [Fermat's little theorem](../fermat_little_theorem/)).

Example with $n = 10$, so $\varphi(10) = 4$: the theorem says that $a^4$ ends in the digit 1 whenever $a$ is coprime to 10.

| $a$ | 1 | 3 | 7 | 9 | 11 | 13 |
|---|---|---|---|---|---|---|
| $a^4$ | 1 | 81 | 2401 | 6561 | 14641 | 28561 |
| remainder of $a^4$ mod 10 | 1 | 1 | 1 | 1 | 1 | 1 |

The condition matters: $2$ shares the factor 2 with 10, and $2^4 = 16$ leaves remainder 6, not 1.

A use: the last digit of $3^{100}$. Since $3^4 \equiv 1 \pmod{10}$, we get $3^{100} = (3^4)^{25} \equiv 1^{25} = 1$. So $3^{100}$ ends in 1.

## Why it matters

When $n$ is a prime $p$, it says $a^{p-1} \equiv 1 \pmod p$ for every $a$ not divisible by $p$; this is [Fermat's little theorem](../fermat_little_theorem/), which Euler's theorem therefore generalizes. It makes huge powers modulo $n$ easy to compute, by reducing the exponent modulo $\varphi(n)$. It is the reason the RSA encryption system works: there $n$ is the product of two large primes, and decrypting undoes encrypting because of this theorem. Euler proved it in a paper published in 1763, where he also introduced the function now called $\varphi$.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Lagrange's theorem in the group of units](proofs/lagrange_units/) | The remainders coprime to $n$ form a group with $\varphi(n)$ elements; the powers of $a$ form a subgroup, so by [Lagrange's theorem](../../../algebra/group_theory/lagrange_theorem/) their number divides $\varphi(n)$ | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ n a : ℕ, Nat.Coprime a n → a ^ Nat.totient n ≡ 1 [MOD n]
```

Read in plain English:

- `∀ n a : ℕ,` "for all natural numbers `n` and `a`",
- `Nat.Coprime a n →` "if $\gcd(a, n) = 1$",
- `a ^ Nat.totient n ≡ 1 [MOD n]` "then $a^{\varphi(n)}$ and 1 leave the same remainder when divided by $n$". `Nat.totient n` is Mathlib's $\varphi(n)$: the number of $k$ with $0 \le k < n$ and $\gcd(k, n) = 1$. For $n \ge 2$ this is the same count as "from 1 to $n$", because $0$ and $n$ are not coprime to $n$; for $n = 1$ both counts give 1.

The statement allows every natural number $n$, including the edge cases, where it is still true for simple reasons:

- $n = 1$: every number leaves remainder 0 when divided by 1, so any two numbers are congruent modulo 1.
- $n = 0$: Mathlib sets $\varphi(0) = 0$, so the claim is $a^0 = 1 \equiv 1$. (Congruence modulo 0 means equality.)

So no hypothesis $n \ge 1$ is needed. The numbers are natural numbers; for a negative integer $a$ the theorem follows by adding a multiple of $n$ to make $a$ positive.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Builds on:** [Lagrange's theorem](../../../algebra/group_theory/lagrange_theorem/README.md)
- **Generalizes:** [Fermat's little theorem](../fermat_little_theorem/README.md)
- **Wanted (not in the library yet):** The group of units of the integers modulo n has φ(n) elements
- **Wanted (not in the library yet):** Carmichael's theorem: a^λ(n) ≡ 1 (mod n), with the Carmichael function λ
- **Wanted (not in the library yet):** Correctness of RSA encryption
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Euler's Theorem (Number Theory)](https://proofwiki.org/wiki/Euler%27s_Theorem_(Number_Theory)): the statement, and the proof with the order of the residue class of $a$
- [Wikipedia: Euler's theorem](https://en.wikipedia.org/wiki/Euler%27s_theorem): statement, the proof with Lagrange's theorem, history, use in RSA
