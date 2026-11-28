# Square of a sum

<!-- BEGIN GENERATED: badges -->
**Level:** [2 · School mathematics](../../../../levels/level-2.md) · **Areas:** [Elementary algebra](../../../../categories/elementary_algebra.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

For all real numbers $a$ and $b$, the square of their sum is the sum of their squares plus twice their product.

$$
(a + b)^2 = a^2 + 2ab + b^2
$$

## What it means

Squaring a sum is **not** the same as adding the squares: $(a + b)^2$ has an extra term $2ab$.

Example: $a = 3$, $b = 2$. Then $(3 + 2)^2 = 5^2 = 25$, while $3^2 + 2^2 = 9 + 4 = 13$. The missing $12$ is exactly $2 \cdot 3 \cdot 2$, and $9 + 12 + 4 = 25$. ✓

For positive $a$ and $b$ there is a picture. A square with side $a + b$ has area $(a + b)^2$. Cut it across and down at the point where $a$ ends and $b$ begins. You get a square of side $a$, a square of side $b$, and two $a \times b$ rectangles:

![A square of side a + b cut into a square of area a², a square of area b², and two rectangles of area ab each.](figures/area_model.svg)

The formula also works for negative numbers and zero, where the picture no longer makes sense. For example $a = 5$, $b = -2$: $(5 - 2)^2 = 9$ and $25 + 2 \cdot 5 \cdot (-2) + 4 = 25 - 20 + 4 = 9$. ✓

It also gives a quick way to square numbers in your head: $31^2 = (30 + 1)^2 = 900 + 60 + 1 = 961$.

## Why it matters

This is one of the most used identities in algebra. It is the key step in **completing the square**, which is how the quadratic formula is found. It is the case $n = 2$ of the binomial theorem, which expands $(a + b)^n$ for every $n$. And it appears in one of the classic proofs of the Pythagorean theorem, where four triangles are arranged inside a square of side $a + b$.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Distributive law proof](proofs/distributive_law/) | Multiply out $(a + b)(a + b)$ term by term | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ a b : ℝ, (a + b) ^ 2 = a ^ 2 + 2 * a * b + b ^ 2
```

Read in plain English:

- `∀ a b : ℝ,` "for all real numbers `a` and `b`" (`ℝ` is the set of real numbers),
- `(a + b) ^ 2` "`a + b` to the power 2", that is, $(a + b)^2$,
- `= a ^ 2 + 2 * a * b + b ^ 2` "equals $a^2 + 2 \cdot a \cdot b + b^2$". Lean writes multiplication as `*` and powers as `^`.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Used by:** [The quadratic formula](../quadratic_formula/README.md)
- **Generalized by:** [The binomial theorem](../../../combinatorics/enumerative_combinatorics/binomial_theorem/README.md)
- **Related:** [AM–GM inequality for two numbers](../../../analysis/inequalities/am_gm_two/README.md) · [Difference of two squares](../difference_of_squares/README.md) · [Pythagorean theorem](../../../geometry/euclidean_geometry/pythagorean_theorem/README.md)
- **Wanted (not in the library yet):** Square of a difference: (a − b)² = a² − 2ab + b²
- **Wanted (not in the library yet):** The binomial theorem: (a + b)ⁿ expanded with binomial coefficients (generalizes this theorem)
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Square of Sum](https://proofwiki.org/wiki/Square_of_Sum): statement, the proof by the distributive law, and Euclid's geometric version
- [Wikipedia: Binomial theorem](https://en.wikipedia.org/wiki/Binomial_theorem): the case $n = 2$ and the picture of the cut square
