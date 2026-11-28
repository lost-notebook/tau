# Law of cosines

<!-- BEGIN GENERATED: badges -->
**Level:** [3 · Pre-university](../../../../levels/level-3.md) · **Areas:** [Euclidean geometry](../../../../categories/euclidean_geometry.md) · [Trigonometry](../../../../categories/trigonometry.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

In any triangle $ABC$, with sides $a = BC$, $b = AC$, $c = AB$ and angle $\gamma$ at the corner $C$:

$$
c^2 = a^2 + b^2 - 2ab\cos\gamma
$$

## What it means

Two sides of a triangle and the angle between them fix the triangle. The law of cosines computes the third side from them.

![A triangle with a = 5, b = 8 and γ = 60° at C; the third side is c = 7.](figures/triangle.svg)

Example: $a = 5$, $b = 8$ and $\gamma = 60°$. Since $\cos 60° = \frac12$,
$$c^2 = 25 + 64 - 2 \cdot 5 \cdot 8 \cdot \tfrac12 = 89 - 40 = 49, \quad\text{so } c = 7.$$

The term $-2ab\cos\gamma$ corrects the [Pythagorean theorem](../pythagorean_theorem/) for angles that are not right angles:

| angle $\gamma$ | $\cos\gamma$ | compared with Pythagoras |
|---|---|---|
| right ($90°$) | $0$ | $c^2 = a^2 + b^2$: exactly the Pythagorean theorem |
| acute (less than $90°$) | positive | $c^2 < a^2 + b^2$: the sides close in, $c$ is shorter |
| obtuse (more than $90°$) | negative | $c^2 > a^2 + b^2$: the sides open up, $c$ is longer |

So the law of cosines **generalizes** the Pythagorean theorem: Pythagoras is the case $\gamma = 90°$. It also works the other way round: from the three sides you can compute the angle, $\cos\gamma = \frac{a^2 + b^2 - c^2}{2ab}$. For the 5, 8, 7 triangle this gives $\frac{25 + 64 - 49}{80} = \frac12$, so $\gamma = 60°$ as expected.

## Why it matters

Together with the law of sines, it is the main tool for "solving" triangles: finding the missing sides and angles from the ones you know, so that a distance that can't be measured directly is computed from ones that can. Rewritten with vectors, it says $\lVert u - v \rVert^2 = \lVert u \rVert^2 + \lVert v \rVert^2 - 2\,u \cdot v$, which is how the angle between two vectors is defined in higher dimensions.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Vector proof](proofs/vectors/) | Write the sides at $C$ as arrows $u$, $v$; then $c^2 = \lVert u - v \rVert^2 = \lVert u \rVert^2 - 2\,u \cdot v + \lVert v \rVert^2$ and $u \cdot v = ab\cos\gamma$ | explanatory |

Another classic proof puts $C$ at the origin and $B$ on the horizontal axis, so that $A = (b\cos\gamma,\ b\sin\gamma)$, and computes $c^2$ with the distance formula; the terms $b^2\cos^2\gamma + b^2\sin^2\gamma$ collapse to $b^2$ by the [Pythagorean identity](../../trigonometry/pythagorean_identity/).

## The Lean statement

```lean
open EuclideanGeometry

abbrev statement : Prop :=
  ∀ A B C : EuclideanSpace ℝ (Fin 2),
    dist A B ^ 2 = dist B C ^ 2 + dist A C ^ 2 - 2 * dist B C * dist A C * Real.cos (∠ A C B)
```

Read in plain English:

- `EuclideanSpace ℝ (Fin 2)` "the Euclidean plane": points with two real coordinates, with the usual distances and angles,
- `∀ A B C : …,` "for all points `A`, `B`, `C` of the plane",
- `dist A B ^ 2` "$AB^2$", that is $c^2$ (`dist` is the ordinary straight-line distance),
- `= dist B C ^ 2 + dist A C ^ 2` "equals $BC^2 + AC^2$", that is $a^2 + b^2$,
- `- 2 * dist B C * dist A C * Real.cos (∠ A C B)` "minus $2 \cdot BC \cdot AC \cdot \cos(\angle ACB)$", that is $2ab\cos\gamma$; `∠ A C B` is the angle at `C` between the directions to `A` and to `B`, measured in radians ($180° = \pi$), from $0$ to $\pi$.

The names match the [Pythagorean theorem](../pythagorean_theorem/) in the library, which has its right angle at `C` too.

**Degenerate triangles.** The statement has no hypothesis, so it also covers "triangles" whose points coincide or lie on a line, and it is true for all of them:

- If $A$, $B$, $C$ lie on a line, the angle at $C$ is $0$ or $\pi$ ($180°$), and the formula becomes $c^2 = (a - b)^2$ or $c^2 = (a + b)^2$, which is right.
- If $A = C$ (or $B = C$), one side at $C$ has length 0. Lean then counts the angle as $\frac{\pi}{2}$ by convention, and the formula says $c^2 = a^2$ (or $c^2 = b^2$), which is right because then $c$ and $a$ (or $b$) are the same segment.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Generalizes:** [Pythagorean theorem](../pythagorean_theorem/README.md)
- **Related:** [The Pythagorean identity](../../trigonometry/pythagorean_identity/README.md)
- **Wanted (not in the library yet):** Law of sines: a / sin α = b / sin β = c / sin γ
- **Wanted (not in the library yet):** Converse of the Pythagorean theorem: if a² + b² = c², the angle opposite c is a right angle
- **Wanted (not in the library yet):** Parallelogram law: the sum of the squares of the diagonals equals the sum of the squares of the sides
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Law of Cosines](https://proofwiki.org/wiki/Law_of_Cosines): statement, and the proof with coordinates using $\sin^2 + \cos^2 = 1$
- [Wikipedia: Law of cosines](https://en.wikipedia.org/wiki/Law_of_cosines): statement, its use in solving triangles, its relation to the Pythagorean theorem, and the proof with vectors
