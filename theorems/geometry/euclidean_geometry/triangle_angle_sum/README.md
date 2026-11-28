# The angles of a triangle add up to 180°

<!-- BEGIN GENERATED: badges -->
**Level:** [2 · School mathematics](../../../../levels/level-2.md) · **Areas:** [Euclidean geometry](../../../../categories/euclidean_geometry.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

In every triangle in the plane, the three angles add up to $180°$.

$$
\alpha + \beta + \gamma = 180° \quad (= \pi \text{ radians})
$$

Here $\alpha$, $\beta$, $\gamma$ are the angles at the corners $A$, $B$, $C$ of triangle $ABC$.

## What it means

However you draw a triangle, long and thin or nearly equilateral, its angles always use up exactly a straight angle ($180°$, half a full turn).

| Triangle | Angles | Sum |
|---|---|---|
| equilateral | $60°, 60°, 60°$ | $180°$ |
| right isosceles | $90°, 45°, 45°$ | $180°$ |
| "set square" | $90°, 60°, 30°$ | $180°$ |
| obtuse | $120°, 40°, 20°$ | $180°$ |

So two angles of a triangle decide the third: if $\beta = 50°$ and $\gamma = 70°$, then $\alpha = 60°$. And a triangle has at most one right or obtuse angle, since two of them would already reach $180°$.

The classic reason: draw the line through $A$ parallel to $BC$. The angles $\beta$ and $\gamma$ reappear at $A$, next to $\alpha$, and the three together fill the straight line.

![Triangle ABC with a dashed line through A parallel to BC. The angle β at B and the angle γ at C reappear at A on either side of α, filling a straight line.](figures/parallel_line.svg)

**Radians.** Lean measures angles in radians, where a full turn is $2\pi$ and a straight angle is $\pi \approx 3.14159$. So $180° = \pi$, $90° = \frac{\pi}{2}$, $60° = \frac{\pi}{3}$.

## Why it matters

It is the basic fact behind almost all angle calculations in school geometry, and it gives the angle sum of every polygon: a quadrilateral splits into two triangles ($360°$), a pentagon into three ($540°$). It also has a famous history. It is equivalent to Euclid's **parallel postulate** (through a point not on a line there is exactly one parallel line). On a sphere, where there are no parallel lines, triangle angles add up to *more* than $180°$; in hyperbolic geometry, to less. Trying to prove the parallel postulate led to the discovery of these non-Euclidean geometries in the 19th century.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Parallel line proof](proofs/parallel_line/) | Draw the parallel to $BC$ through $A$; alternate angles move $\beta$ and $\gamma$ next to $\alpha$. The Lean proof reuses Mathlib's theorem | mathlib |

## The Lean statement

```lean
open EuclideanGeometry

abbrev statement : Prop :=
  ∀ A B C : EuclideanSpace ℝ (Fin 2), A ≠ B → B ≠ C → C ≠ A →
    ∠ B A C + ∠ A B C + ∠ A C B = Real.pi
```

Read in plain English:

- `EuclideanSpace ℝ (Fin 2)` "the Euclidean plane": points with two real coordinates, with the usual distances and angles,
- `∀ A B C : …,` "for all points `A`, `B`, `C` of the plane",
- `A ≠ B → B ≠ C → C ≠ A →` "if the three points are all different",
- `∠ B A C` "the angle at `A` between the directions to `B` and to `C`" (the vertex is the middle letter), and likewise `∠ A B C` at `B` and `∠ A C B` at `C`. Each angle is between $0$ and $\pi$, with no direction (clockwise or anticlockwise),
- `= Real.pi` "add up to $\pi$", that is $180°$.

**Flat triangles.** The statement asks for three different points, but not that they are off a common line. If they are on one line, say $B$ between $A$ and $C$, the "triangle" is flat: its angles are $0$ at $A$, $\pi$ at $B$ and $0$ at $C$, which still add up to $\pi$. So this version includes flat triangles as well as ordinary ones.

**Why different points.** In Lean, an angle with a missing side (for example `∠ A A C`) is given the value $\frac{\pi}{2}$ by convention. Asking for three different points keeps the statement about real triangles. (Mathlib's version needs only $A \neq B$.)

<!-- BEGIN GENERATED: connections -->
## Connections

- **Wanted (not in the library yet):** Alternate angles: a line crossing two parallel lines makes equal alternate angles
- **Wanted (not in the library yet):** Exterior angle theorem: an exterior angle of a triangle equals the sum of the two opposite interior angles
- **Wanted (not in the library yet):** The angles of a convex polygon with n sides add up to (n − 2) · 180°
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Sum of Angles of Triangle equals Two Right Angles](https://proofwiki.org/wiki/Sum_of_Angles_of_Triangle_equals_Two_Right_Angles): statement (Euclid I.32) and the parallel-line proof
- [Wikipedia: Sum of angles of a triangle](https://en.wikipedia.org/wiki/Sum_of_angles_of_a_triangle): statement, link with the parallel postulate, other geometries
