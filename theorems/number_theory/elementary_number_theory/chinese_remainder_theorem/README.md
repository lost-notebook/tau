# Chinese remainder theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [5 · Upper undergraduate](../../../../levels/level-5.md) · **Areas:** [Elementary number theory](../../../../categories/elementary_number_theory.md) · [Rings and modules](../../../../categories/ring_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

If $m$ and $n$ have no common factor, then any remainder modulo $m$ and any remainder modulo $n$ can be achieved by one number, unique up to multiples of $mn$:

$$
\gcd(m, n) = 1 \;\Longrightarrow\; \text{the system } \begin{cases} x \equiv a \pmod m \\ x \equiv b \pmod n \end{cases} \text{ has a solution, unique modulo } mn.
$$

## What it means

The congruence $x \equiv a \pmod m$ says that $x$ leaves the same remainder as $a$ when divided by $m$ (that is, $m$ divides $x - a$). The theorem says that the two remainders of $x$, modulo $m$ and modulo $n$, can be chosen independently, and together they determine $x$ modulo $mn$.

Example with $m = 3$ and $n = 5$: which numbers leave remainder 2 when divided by 3, and remainder 3 when divided by 5? Listing the numbers $\equiv 3 \pmod 5$, namely $3, 8, 13, \ldots$, the first one that is $\equiv 2 \pmod 3$ is $8$. The solutions are $8, 23, 38, \ldots$ and $8 - 15 = -7, \ldots$: all the numbers $\equiv 8 \pmod{15}$.

A table shows the whole picture. Place each of $0, 1, \ldots, 14$ by its remainder modulo 3 (row) and modulo 5 (column). Every one of the $3 \cdot 5 = 15$ cells receives exactly one number:

![The numbers 0 to 14 placed in a 3 by 5 table by their remainders modulo 3 and modulo 5; every cell holds exactly one number, and 8 is in the cell (2, 3).](figures/remainder_table.svg)

The condition matters. With $m = 4$ and $n = 6$, which share the factor 2, the system $x \equiv 1 \pmod 4$, $x \equiv 2 \pmod 6$ has no solution: the first equation makes $x$ odd, the second makes it even.

## Why it matters

It lets one replace a computation with large numbers by several computations with small remainders, and then put the answer back together; computer algebra and the RSA encryption system use it this way. In number theory it splits a question modulo $mn$ into one question modulo $m$ and one modulo $n$. Its earliest known form is a puzzle in the Chinese book *Sunzi Suanjing* (3rd to 5th century): a number leaves remainders 2, 3 and 2 when divided by 3, 5 and 7; what is it?

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Bézout's identity](proofs/bezout/) | From [Bézout's identity](../bezout_identity/) $mu + nv = 1$, the number $x = anv + bmu$ solves both congruences; two solutions differ by a multiple of $m$ and of $n$, hence of $mn$ | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ m n : ℕ, Nat.Coprime m n → ∀ a b : ℤ,
    (∃ x : ℤ, x ≡ a [ZMOD m] ∧ x ≡ b [ZMOD n]) ∧
    ∀ x y : ℤ, x ≡ a [ZMOD m] → x ≡ b [ZMOD n] → y ≡ a [ZMOD m] → y ≡ b [ZMOD n] →
      x ≡ y [ZMOD m * n]
```

Read in plain English:

- `∀ m n : ℕ, Nat.Coprime m n →` "for all natural numbers $m$ and $n$ with $\gcd(m, n) = 1$",
- `∀ a b : ℤ,` "and all integers $a$ and $b$",
- `(∃ x : ℤ, x ≡ a [ZMOD m] ∧ x ≡ b [ZMOD n])` "there is an integer $x$ with $x \equiv a \pmod m$ and $x \equiv b \pmod n$" (**existence**). `[ZMOD m]` is congruence between integers, `Int.ModEq`; the natural number `m` is turned into an integer,
- `∧ ∀ x y : ℤ, … → x ≡ y [ZMOD m * n]` "and any two integers $x$, $y$ that both satisfy the two congruences are congruent modulo $mn$" (**uniqueness**).

The textbook usually asks for positive moduli and often allows more than two of them. Here there are two moduli (the general case follows by applying the theorem repeatedly, and is listed under "wanted"). The statement also allows $m = 0$ or $n = 0$, which needs no special treatment: $\gcd(0, n) = 1$ only for $n = 1$, and congruence modulo 0 means equality, so the theorem then says the true and simple fact that $x = a$ is the unique solution.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Builds on:** [Bézout's identity](../bezout_identity/README.md)
- **Wanted (not in the library yet):** Chinese remainder theorem for any number of pairwise coprime moduli
- **Wanted (not in the library yet):** Ring isomorphism ℤ/mnℤ ≅ ℤ/mℤ × ℤ/nℤ for coprime m and n
- **Wanted (not in the library yet):** Euler's totient is multiplicative: φ(mn) = φ(m)φ(n) for coprime m and n
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Chinese Remainder Theorem](https://proofwiki.org/wiki/Chinese_Remainder_Theorem): the statement for any number of pairwise coprime moduli, existence and uniqueness proofs, Sunzi's example
- [Wikipedia: Chinese remainder theorem](https://en.wikipedia.org/wiki/Chinese_remainder_theorem): statement, history, the construction from Bézout's identity, uniqueness, applications
