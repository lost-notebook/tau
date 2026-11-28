# Pascal's rule

<!-- BEGIN GENERATED: badges -->
**Level:** [3 · Pre-university](../../../../levels/level-3.md) · **Areas:** [Counting](../../../../categories/enumerative_combinatorics.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

For all natural numbers $n$ and $k$:

$$
\binom{n+1}{k+1} = \binom{n}{k} + \binom{n}{k+1}
$$

Here $\binom{m}{j}$, read "$m$ choose $j$" and also written $C(m, j)$, is the **number of $j$-element subsets of a set with $m$ elements**: the number of ways to choose $j$ things out of $m$, when the order of choosing doesn't matter.

## What it means

Example: from the four letters $a, b, c, d$ you can choose two in $\binom{4}{2} = 6$ ways: $ab, ac, ad, bc, bd, cd$. Pascal's rule says $\binom{5}{2} = \binom{4}{1} + \binom{4}{2} = 4 + 6 = 10$: adding a fifth letter $e$ gives the 6 old pairs plus 4 new pairs $ae, be, ce, de$.

That is the whole idea. To choose $k + 1$ things from $n + 1$, single out one of them, the "new" one. Either you don't pick it, and then all $k + 1$ come from the other $n$; or you pick it, and then only $k$ more come from the other $n$:

![The 2-element subsets of {0, 1, 2, 3}: three without 3, and three made by adding 3 to {0}, {1} or {2}.](figures/split_subsets.svg)

Writing the numbers $\binom{n}{k}$ in rows, one row for each $n$, gives **Pascal's triangle**. The rule says that each number is the sum of the two numbers just above it:

![Rows 0 to 6 of Pascal's triangle, with 4 + 6 = 10 highlighted.](figures/pascal_triangle.svg)

## Why it matters

The rule builds every binomial coefficient by additions alone, starting from $\binom{n}{0} = 1$, without any multiplication or division. It is the key step in the proof of the [binomial theorem](../binomial_theorem/) by induction, and it explains why the coefficients of $(x + y)^n$ form Pascal's triangle. The rule is much older than Pascal: in the 12th century al-Samawʾal recorded al-Karajī's table of binomial coefficients together with a rule for generating it that amounts to this one.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Splitting by the new element](proofs/split_by_new_element/) | Sort the $(k+1)$-element subsets by whether they contain the new element, and count each group | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ n k : ℕ,
    ((Finset.range (n + 1)).powersetCard (k + 1)).card =
      ((Finset.range n).powersetCard k).card + ((Finset.range n).powersetCard (k + 1)).card
```

Read in plain English:

- `∀ n k : ℕ,` "for all natural numbers `n` and `k`",
- `Finset.range (n + 1)` "the finite set $\{0, 1, \ldots, n\}$", which has $n + 1$ elements; similarly `Finset.range n` is $\{0, 1, \ldots, n - 1\}$, with $n$ elements,
- `s.powersetCard j` "the set of all subsets of `s` with exactly `j` elements",
- `.card` "the number of elements of",
- so the line says: the number of $(k+1)$-element subsets of $\{0, \ldots, n\}$ equals the number of $k$-element subsets of $\{0, \ldots, n - 1\}$ plus the number of $(k+1)$-element subsets of $\{0, \ldots, n - 1\}$.

**Why it is stated with subsets and not with `Nat.choose`.** Mathlib also has a function `Nat.choose n k`, but it is *defined* by Pascal's rule: Lean computes `(n + 1).choose (k + 1)` as `n.choose k + n.choose (k + 1)`. Stated with `Nat.choose`, the rule would be true by definition and the proof would show nothing. Stated with subsets, it is a real fact about counting, and its proof is the argument above. Mathlib separately proves that `Nat.choose n k` counts the $k$-element subsets (`Finset.card_powersetCard`); the [binomial theorem](../binomial_theorem/) uses that to turn this statement into $\binom{n+1}{k+1} = \binom{n}{k} + \binom{n}{k+1}$.

Using the sets $\{0, \ldots, n\}$ is no loss: any set with $n + 1$ elements can be numbered $0, \ldots, n$, with the "new" element numbered $n$.

The textbook form $\binom{n}{k} = \binom{n-1}{k-1} + \binom{n-1}{k}$ for $1 \leq k \leq n$ is the same rule with $n$ and $k$ shifted by one. The shifted form avoids subtraction, which on natural numbers in Lean would cut off at 0. It also covers the edge cases automatically: for $k \geq n + 1$ all three numbers are 0, and for $k = n$ it says $1 = 1 + 0$.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Used by:** [The binomial theorem](../binomial_theorem/README.md)
- **Related:** [A set with n elements has 2ⁿ subsets](../../../foundations/set_theory/card_powerset/README.md)
- **Wanted (not in the library yet):** Formula for binomial coefficients: C(n, k) = n! / (k! (n − k)!)
- **Wanted (not in the library yet):** Symmetry of binomial coefficients: C(n, k) = C(n, n − k)
- **Wanted (not in the library yet):** Vandermonde's identity: C(m + n, k) = Σ C(m, i) C(n, k − i)
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Pascal's Rule](https://proofwiki.org/wiki/Pascal%27s_Rule): statement and the combinatorial proof (committees of a club, with or without one member)
- [Wikipedia: Pascal's rule](https://en.wikipedia.org/wiki/Pascal%27s_rule): statement, binomial coefficients as numbers of subsets, the counting proof, Pascal's triangle
- [Wikipedia: Binomial theorem](https://en.wikipedia.org/wiki/Binomial_theorem): history (al-Karajī's table of binomial coefficients and al-Samawʾal's rule for generating it)
