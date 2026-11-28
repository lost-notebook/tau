# Sum of the first n odd numbers

<!-- BEGIN GENERATED: badges -->
**Level:** [2 · School mathematics](../../../../levels/level-2.md) · **Areas:** [Sequences and series](../../../../categories/sequences_and_series.md) · [Elementary algebra](../../../../categories/elementary_algebra.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

For every natural number $n$, the first $n$ odd numbers add up to $n^2$.

$$
1 + 3 + 5 + \cdots + (2n - 1) = n^2
$$

## What it means

Add up odd numbers, starting from 1, and you always land on a perfect square:

| $n$ | sum | $n^2$ |
|---|---|---|
| 1 | $1$ | 1 |
| 2 | $1 + 3$ | 4 |
| 3 | $1 + 3 + 5$ | 9 |
| 4 | $1 + 3 + 5 + 7$ | 16 |
| 5 | $1 + 3 + 5 + 7 + 9$ | 25 |

The $n$-th odd number is $2n - 1$: the 1st is $1$, the 2nd is $3$, the 5th is $9$.

A picture shows why. Build a square out of small squares, one layer at a time. To grow a $k \times k$ square into a $(k + 1) \times (k + 1)$ square you add an L-shaped layer: $k$ squares down the side, $k$ along the bottom, and one in the corner. That is $2k + 1$ squares, the next odd number.

![A 5 × 5 square split into L-shaped layers of 1, 3, 5, 7 and 9 small squares.](figures/l_shapes.svg)

## Why it matters

It is a neat link between two simple sequences, the odd numbers and the squares, and a classic first example of a **proof by induction**. Read backwards, it says the gaps between consecutive squares are the odd numbers: $(k + 1)^2 - k^2 = 2k + 1$. Galileo met this pattern in falling bodies: the distances an object falls in successive equal time intervals grow like $1, 3, 5, 7, \ldots$, so the total distance grows like the square of the time.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Induction proof](proofs/induction/) | Adding the next odd number $2k + 1$ to $k^2$ gives $(k + 1)^2$ | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ n : ℕ, ∑ i ∈ Finset.range n, (2 * i + 1) = n ^ 2
```

Read in plain English:

- `∀ n : ℕ,` "for every natural number `n`",
- `Finset.range n` "the numbers $0, 1, \ldots, n - 1$" (there are $n$ of them),
- `∑ i ∈ Finset.range n, (2 * i + 1)` "the sum of $2i + 1$ over those $i$", that is, $1 + 3 + \cdots + (2(n-1) + 1)$,
- `= n ^ 2` "equals $n^2$".

The textbook writes the odd numbers as $2j - 1$ for $j = 1, \ldots, n$. Lean writes the same numbers as $2i + 1$ for $i = 0, \ldots, n - 1$ (with $i = j - 1$). This avoids subtraction, which in Lean's natural numbers is cut off at 0. For $n = 0$ the sum is empty, equal to $0 = 0^2$.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [Sum of the first n natural numbers](../sum_first_n_naturals/README.md)
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Odd Number Theorem](https://proofwiki.org/wiki/Odd_Number_Theorem): statement, the proof by induction, the picture
- [Wikipedia: Square number](https://en.wikipedia.org/wiki/Square_number): statement and the growing-square picture
