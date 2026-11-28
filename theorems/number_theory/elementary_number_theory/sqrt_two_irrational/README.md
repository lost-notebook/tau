# √2 is irrational

<!-- BEGIN GENERATED: badges -->
**Level:** [1 · Arithmetic](../../../../levels/level-1.md) · **Areas:** [Elementary number theory](../../../../categories/elementary_number_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

The square root of 2 is **irrational**: it cannot be written as a fraction $\frac{a}{b}$ of integers.

$$
\sqrt{2} \neq \frac{a}{b} \quad \text{for all integers } a, b \text{ with } b \neq 0
$$

## What it means

A number is **rational** if it is a fraction of integers, like $\frac{1}{2}$, $-\frac{7}{3}$ or $5 = \frac{5}{1}$. Otherwise it is **irrational**.

$\sqrt{2} \approx 1.41421356\ldots$ is the number whose square is 2. It is the length of the diagonal of a square with side 1:

![A square with sides of length 1. Its diagonal has length √2, since 1² + 1² = 2.](figures/diagonal.svg)

Fractions can get very close to $\sqrt{2}$: $\frac{7}{5} = 1.4$, $\frac{17}{12} \approx 1.4167$, $\frac{99}{70} \approx 1.41429$. The theorem says none of them is ever *exactly* right, however large the numbers. For example $\frac{99}{70}$ squared is $\frac{9801}{4900}$, just over 2.

## Why it matters

According to tradition, the discovery that $\sqrt{2}$ is irrational shocked the ancient Greek followers of Pythagoras, who believed all lengths could be measured as whole-number ratios. It showed that the rational numbers have "gaps", and so led eventually to the real numbers. The proof is also the classic first example of a **proof by contradiction**.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Lowest terms proof](proofs/lowest_terms/) | A fraction in lowest terms equal to $\sqrt{2}$ would have both an even top and an even bottom | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  Irrational (Real.sqrt 2)
```

Read in plain English:

- `Real.sqrt 2` "the square root of 2, as a real number" (Lean's `Real.sqrt` is the non-negative square root),
- `Irrational x` "`x` is not equal to any rational number". Mathlib defines it as "`x` is not in the range of the map from rationals to reals".

<!-- BEGIN GENERATED: connections -->
## Connections

- **Builds on:** [Euclid's lemma](../euclid_lemma/README.md)
- **Related:** [e is irrational](../e_irrational/README.md)
- **Wanted (not in the library yet):** The square root of any prime is irrational
- **Wanted (not in the library yet):** The square root of a natural number is either a whole number or irrational
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Square Root of 2 is Irrational](https://proofwiki.org/wiki/Square_Root_of_2_is_Irrational): statement and the classic proof
- [Wikipedia: Square root of 2](https://en.wikipedia.org/wiki/Square_root_of_2): statement, history, several proofs
