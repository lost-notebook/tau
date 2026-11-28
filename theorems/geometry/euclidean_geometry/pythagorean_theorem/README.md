# Pythagorean theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [2 · School mathematics](../../../../levels/level-2.md) · **Areas:** [Euclidean geometry](../../../../categories/euclidean_geometry.md) · [Elementary algebra](../../../../categories/elementary_algebra.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

In a right triangle, the square of the longest side (the **hypotenuse**) equals the sum of the squares of the other two sides.

$$
a^2 + b^2 = c^2
$$

Here the triangle is $ABC$ with the right angle at $C$, the two shorter sides (the **legs**) are $a = BC$ and $b = AC$, and the hypotenuse is $c = AB$, the side opposite the right angle.

## What it means

If you know two sides of a right triangle, you know the third.

Example: legs $3$ and $4$. Then $c^2 = 9 + 16 = 25$, so the hypotenuse is $c = 5$. As areas: the squares drawn on the two legs together have exactly the area of the square drawn on the hypotenuse.

![A right triangle with legs 3 and 4 and hypotenuse 5, with a square on each side: areas 9 and 16 on the legs, 25 on the hypotenuse.](figures/right_triangle.svg)

| $a$ | $b$ | $a^2 + b^2$ | $c$ |
|---|---|---|---|
| 3 | 4 | 25 | 5 |
| 5 | 12 | 169 | 13 |
| 1 | 1 | 2 | $\sqrt{2} \approx 1.414$ |
| 1 | 2 | 5 | $\sqrt{5} \approx 2.236$ |

The right angle matters. If the angle at $C$ is smaller than $90°$, then $c^2 < a^2 + b^2$; if it is larger, $c^2 > a^2 + b^2$.

### The classic picture proof

This is not the proof checked by Lean (that one uses vectors, see [Proofs](#proofs)), but it is the best-known reason why the theorem is true.

Take a square with side $a + b$ and fill it in two ways with four copies of the triangle:

![Two squares of side a + b. Left: four triangles in the corners leave a tilted square of area c². Right: the four triangles form two rectangles, leaving squares of area a² and b².](figures/rearrangement.svg)

Both big squares have the same area, and both contain the same four triangles. So what is left over must also have the same area: on the left $c^2$, on the right $a^2 + b^2$. Hence $a^2 + b^2 = c^2$.

The same idea as a calculation, using the [square of a sum](../../../algebra/elementary_algebra/square_of_sum/): the big square has area $(a + b)^2 = a^2 + 2ab + b^2$, and also $4 \cdot \frac{ab}{2} + c^2 = 2ab + c^2$. Cancelling $2ab$ gives $a^2 + b^2 = c^2$.

## Why it matters

It is probably the most famous theorem in mathematics. It is how distances are computed from coordinates: the distance between $(x_1, y_1)$ and $(x_2, y_2)$ is $\sqrt{(x_2 - x_1)^2 + (y_2 - y_1)^2}$, which is the theorem applied to a right triangle with horizontal and vertical legs. Builders use the 3-4-5 triangle to lay out right angles. It also led to the discovery of irrational numbers: the diagonal of a unit square is $\sqrt{2}$, which [is not a fraction](../../../number_theory/elementary_number_theory/sqrt_two_irrational/). The **law of cosines** extends it to triangles without a right angle.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Vector proof](proofs/vectors/) | Write the sides as arrows $u$, $v$, $u - v$; a right angle means the dot product $u \cdot v$ is 0, and $\lVert u - v \rVert^2 = \lVert u \rVert^2 - 2\,u \cdot v + \lVert v \rVert^2$ | explanatory |

## The Lean statement

```lean
open EuclideanGeometry

abbrev statement : Prop :=
  ∀ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = Real.pi / 2 →
    dist B C ^ 2 + dist A C ^ 2 = dist A B ^ 2
```

Read in plain English:

- `EuclideanSpace ℝ (Fin 2)` "the Euclidean plane": points with two real coordinates, with the usual distances and angles,
- `∀ A B C : …,` "for all points `A`, `B`, `C` of the plane",
- `∠ A C B = Real.pi / 2 →` "if the angle at `C` between the directions to `A` and to `B` is $\frac{\pi}{2}$", that is, a right angle ($90°$; Lean measures angles in radians, where $180° = \pi$),
- `dist B C ^ 2 + dist A C ^ 2` "then $BC^2 + AC^2$", that is $a^2 + b^2$ (`dist` is the ordinary straight-line distance),
- `= dist A B ^ 2` "equals $AB^2$", that is $c^2$.

**Degenerate triangles.** The statement doesn't ask for the three points to be different. In Lean, an angle with a missing side, such as `∠ A C B` when $A = C$, counts as $\frac{\pi}{2}$ by convention. In that case the statement says $BC^2 + 0 = CB^2$, which is true. So these cases are included, harmlessly, and the theorem covers every genuine right triangle.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Generalized by:** [Law of cosines](../law_of_cosines/README.md)
- **Related:** [Fermat's Last Theorem for n = 4](../../../number_theory/diophantine_equations/fermat_last_theorem_four/README.md) · [The Pythagorean identity](../../trigonometry/pythagorean_identity/README.md) · [Square of a sum](../../../algebra/elementary_algebra/square_of_sum/README.md)
- **Wanted (not in the library yet):** Converse of the Pythagorean theorem: if a² + b² = c², the angle opposite c is a right angle
- **Wanted (not in the library yet):** Pythagorean triples: all whole-number solutions of a² + b² = c²
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Pythagoras's Theorem](https://proofwiki.org/wiki/Pythagoras%27s_Theorem): statement and the proof with four triangles in a square of side $a + b$
- [Wikipedia: Pythagorean theorem](https://en.wikipedia.org/wiki/Pythagorean_theorem): statement, rearrangement proofs, the version for vectors in inner product spaces
