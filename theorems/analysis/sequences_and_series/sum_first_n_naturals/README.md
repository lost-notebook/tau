# Sum of the first n natural numbers

<!-- BEGIN GENERATED: badges -->
**Level:** [2 · School mathematics](../../../../levels/level-2.md) · **Areas:** [Sequences and series](../../../../categories/sequences_and_series.md) · [Elementary algebra](../../../../categories/elementary_algebra.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

For every natural number $n$, adding up the numbers from 1 to $n$ gives $\frac{n(n+1)}{2}$.

$$
1 + 2 + \cdots + n = \frac{n(n+1)}{2}
$$

## What it means

Instead of adding the numbers one by one, you can multiply.

Example: $1 + 2 + 3 + \cdots + 100 = \frac{100 \cdot 101}{2} = 5050$.

| $n$ | 1 | 2 | 3 | 4 | 5 | 10 | 100 |
|---|---|---|---|---|---|---|---|
| $1 + \cdots + n$ | 1 | 3 | 6 | 10 | 15 | 55 | 5050 |

These sums are called **triangular numbers**, because $1 + 2 + \cdots + n$ dots can be stacked into a triangle.

The trick behind the formula: write the sum forwards and backwards and add. Each column gives the same total. For $n = 4$, including a harmless 0 at the start:

![Five rows of four squares. Row i has i blue squares (the sum forwards) and 4 − i orange squares (the sum backwards), so every row holds 4 squares and the whole grid holds 5 × 4 = 20.](figures/pairing.svg)

So twice the sum is $5 \times 4 = 20$, and the sum is $10$.

## Why it matters

This is the first summation formula most people meet, and the story goes that Gauss found the pairing trick as a schoolboy (the story may be exaggerated, and the formula is much older). The same idea sums any **arithmetic progression**, where each term is the previous one plus a constant. The formula also counts things: $\frac{n(n+1)}{2}$ is the number of handshakes among $n + 1$ people, and it appears in the running time of simple algorithms that compare every pair of items.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Gauss's pairing proof](proofs/pairing/) | Add the sum to itself written backwards; every pair has the same total | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ n : ℕ, 2 * (∑ i ∈ Finset.range (n + 1), i) = n * (n + 1)
```

Read in plain English:

- `∀ n : ℕ,` "for every natural number `n`" ($0, 1, 2, \ldots$),
- `Finset.range (n + 1)` "the numbers $0, 1, \ldots, n$" (the $n + 1$ natural numbers below $n + 1$),
- `∑ i ∈ Finset.range (n + 1), i` "the sum of all those numbers", that is, $0 + 1 + \cdots + n$,
- `2 * (…) = n * (n + 1)` "twice that sum equals $n(n+1)$".

Two choices differ from the textbook form, and neither changes the mathematics:

- **No division.** In Lean's natural numbers, division rounds down (`7 / 2 = 3`). That would make a statement with $\frac{n(n+1)}{2}$ harder to trust, so the statement multiplies both sides by 2 instead. Since $n(n+1)$ is always even, nothing is lost.
- **The sum starts at 0.** Adding 0 doesn't change the sum, so $0 + 1 + \cdots + n = 1 + \cdots + n$. Starting at 0 is Lean's usual convention, and it also covers $n = 0$ (the sum is just $0$, and $2 \cdot 0 = 0 \cdot 1$).

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [Sum of a geometric series](../geometric_series_sum/README.md) · [Sum of the first n odd numbers](../sum_first_n_odds/README.md)
- **Wanted (not in the library yet):** Sum of an arithmetic progression: a + (a + d) + ⋯ + (a + nd)
- **Wanted (not in the library yet):** Sum of the first n squares: 1² + 2² + ⋯ + n² = n(n + 1)(2n + 1)/6
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Closed Form for Triangular Numbers](https://proofwiki.org/wiki/Closed_Form_for_Triangular_Numbers): statement and the forwards-plus-backwards proof
- [Wikipedia: Triangular number](https://en.wikipedia.org/wiki/Triangular_number): statement, the dot picture, and the Gauss story
