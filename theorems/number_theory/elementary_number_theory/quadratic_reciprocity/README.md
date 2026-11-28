# Law of quadratic reciprocity

<!-- BEGIN GENERATED: badges -->
**Level:** [5 · Upper undergraduate](../../../../levels/level-5.md) · **Areas:** [Elementary number theory](../../../../categories/elementary_number_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

For two different odd primes $p$ and $q$, "is $p$ a square modulo $q$?" and "is $q$ a square modulo $p$?" have the same answer, unless both primes leave remainder 3 when divided by 4, in which case the answers are opposite:

$$
\left(\frac{p}{q}\right) \left(\frac{q}{p}\right) = (-1)^{\frac{p-1}{2} \cdot \frac{q-1}{2}}
$$

## What it means

A number $a$ is a **square modulo $q$** (a *quadratic residue*) if $a \equiv x^2 \pmod q$ for some whole number $x$. For example, the squares $1^2, 2^2, \ldots, 6^2$ leave the remainders $1, 4, 2, 2, 4, 1$ when divided by 7, so the nonzero squares modulo 7 are $1, 2, 4$, and $3, 5, 6$ are not squares modulo 7.

The **Legendre symbol** records the answer as a number: for a prime $q$,

$$
\left(\frac{a}{q}\right) = \begin{cases} 1 & \text{if } a \text{ is a square modulo } q \text{ and } q \nmid a, \\ -1 & \text{if } a \text{ is not a square modulo } q, \\ 0 & \text{if } q \mid a. \end{cases}
$$

The exponent $\frac{p-1}{2} \cdot \frac{q-1}{2}$ is odd exactly when both $\frac{p-1}{2}$ and $\frac{q-1}{2}$ are odd, that is, when $p \equiv q \equiv 3 \pmod 4$. So the law says:

- if $p \equiv 1$ or $q \equiv 1 \pmod 4$, then $\left(\frac{p}{q}\right) = \left(\frac{q}{p}\right)$;
- if $p \equiv q \equiv 3 \pmod 4$, then $\left(\frac{p}{q}\right) = -\left(\frac{q}{p}\right)$.

Examples:

| $p$, $q$ | $p$ modulo $q$ | $q$ modulo $p$ | product | $(-1)^{\frac{p-1}{2} \cdot \frac{q-1}{2}}$ |
|---|---|---|---|---|
| 5, 11 | $5 \equiv 4^2$: square, $+1$ | $11 \equiv 1 = 1^2$: square, $+1$ | $+1$ | $(-1)^{2 \cdot 5} = +1$ |
| 3, 13 | $3 \equiv 16 = 4^2$: square, $+1$ | $13 \equiv 1$: square, $+1$ | $+1$ | $(-1)^{1 \cdot 6} = +1$ |
| 3, 7 | squares mod 7 are $1, 2, 4$: $-1$ | $7 \equiv 1$: square, $+1$ | $-1$ | $(-1)^{1 \cdot 3} = -1$ |
| 7, 11 | squares mod 11 are $1, 3, 4, 5, 9$: $-1$ | $11 \equiv 4 = 2^2$: square, $+1$ | $-1$ | $(-1)^{3 \cdot 5} = -1$ |

The surprise is that two questions about different primes, "is $p$ a square modulo $q$" and "is $q$ a square modulo $p$", are linked at all.

## Why it matters

It makes the Legendre symbol computable by hand. To decide whether 7 is a square modulo 11, flip the symbol, $\left(\frac{7}{11}\right) = -\left(\frac{11}{7}\right) = -\left(\frac{4}{7}\right) = -1$, and repeat with smaller numbers. Gauss called it the "fundamental theorem" of the subject, and privately his "golden theorem"; he published the first proofs in his *Disquisitiones Arithmeticae* (1801), and over 240 proofs have been published since. Finding similar laws for cubes and higher powers drove much of algebraic number theory.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Eisenstein's lattice point proof](proofs/eisenstein/) | By Eisenstein's lemma each symbol is $-1$ to the number of lattice points on one side of the diagonal of a $\frac{p-1}{2} \times \frac{q-1}{2}$ rectangle; together they are all the points | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (p q : ℕ) [Fact p.Prime] [Fact q.Prime], p ≠ 2 → q ≠ 2 → p ≠ q →
    legendreSym q p * legendreSym p q = (-1) ^ ((p - 1) / 2 * ((q - 1) / 2))
```

Read in plain English:

- `∀ (p q : ℕ) [Fact p.Prime] [Fact q.Prime],` "for all prime numbers `p` and `q`". The primality is passed in square brackets (as a `Fact`) because Mathlib's Legendre symbol needs to know that its modulus is prime,
- `p ≠ 2 → q ≠ 2 → p ≠ q →` "if both are odd and they are different",
- `legendreSym q p` is $\left(\frac{p}{q}\right)$: Mathlib writes the prime modulus first. It is the integer 1, −1 or 0 described above,
- `legendreSym p q` is $\left(\frac{q}{p}\right)$,
- `(-1) ^ ((p - 1) / 2 * ((q - 1) / 2))` "$(-1)$ to the power $\frac{p-1}{2} \cdot \frac{q-1}{2}$". The subtraction and division are between natural numbers, but since $p$ and $q$ are odd, $p - 1$ and $q - 1$ are even and nothing is rounded.

The textbook writes the exponent as $\frac{(p-1)(q-1)}{4}$, which is the same number. The hypothesis $p \neq q$ is needed: for $p = q$ both symbols are 0.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [Fermat's little theorem](../fermat_little_theorem/README.md)
- **Wanted (not in the library yet):** Euler's criterion: (a/p) ≡ a^((p − 1)/2) (mod p) for an odd prime p
- **Wanted (not in the library yet):** Gauss's lemma on the Legendre symbol
- **Wanted (not in the library yet):** First supplement: −1 is a square modulo an odd prime p exactly when p ≡ 1 (mod 4)
- **Wanted (not in the library yet):** Second supplement: 2 is a square modulo an odd prime p exactly when p ≡ ±1 (mod 8)
- **Wanted (not in the library yet):** Quadratic reciprocity for the Jacobi symbol
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Law of Quadratic Reciprocity](https://proofwiki.org/wiki/Law_of_Quadratic_Reciprocity): the statement, Eisenstein's lattice point proof, history
- [ProofWiki: Eisenstein's Lemma](https://proofwiki.org/wiki/Eisenstein%27s_Lemma): the lemma used in the proof, and its proof
- [Wikipedia: Gauss's lemma (number theory)](https://en.wikipedia.org/wiki/Gauss%27s_lemma_(number_theory)): Gauss's lemma, an example, and its proof
- [Wikipedia: Quadratic reciprocity](https://en.wikipedia.org/wiki/Quadratic_reciprocity): statement, meaning, history
