# Law of cosines: vector proof

[← Back to the theorem](../../)

## Idea

Describe the two sides at $C$ as arrows (**vectors**) $u$ (from $C$ to $A$) and $v$ (from $C$ to $B$). The third side, from $B$ to $A$, is the arrow $u - v$. Squaring its length works like squaring a difference of numbers: $\lVert u - v \rVert^2 = \lVert u \rVert^2 - 2\,u \cdot v + \lVert v \rVert^2$. The middle term is the **dot product**, and $u \cdot v = \lVert u \rVert\,\lVert v \rVert \cos\gamma = ab\cos\gamma$. Putting this in gives the law.

This is the same proof as the library's [vector proof of the Pythagorean theorem](../../../pythagorean_theorem/proofs/vectors/), except that there the angle is right, so the middle term is $0$. Here it is kept.

## Background: vectors and the dot product

- A **vector** is an arrow, recorded by how far it goes in each direction: $u = (u_1, u_2)$. The arrow from point $P$ to point $Q$ is $Q - P$ (subtract the coordinates).
- The **length** of $u$ is $\lVert u \rVert = \sqrt{u_1^2 + u_2^2}$, so the distance between two points is the length of the arrow between them.
- The **dot product** of $u$ and $v$ is the number $u \cdot v = u_1 v_1 + u_2 v_2$. It behaves like multiplication: $u \cdot v = v \cdot u$, it distributes over $+$ and $-$, and $u \cdot u = \lVert u \rVert^2$.
- The angle $\gamma$ between two arrows satisfies $u \cdot v = \lVert u \rVert\,\lVert v \rVert \cos\gamma$. Mathlib uses this to define the angle: $\gamma$ is the angle between $0$ and $\pi$ whose cosine is $\frac{u \cdot v}{\lVert u \rVert\,\lVert v \rVert}$.

## Proof

Let $ABC$ be a triangle with $a = BC$, $b = AC$, $c = AB$ and angle $\gamma$ at $C$.

1. **Arrows from $C$.** Let $u = A - C$ (the arrow from $C$ to $A$) and $v = B - C$ (from $C$ to $B$).
2. **The third side.** The arrow from $B$ to $A$ is $A - B = (A - C) - (B - C) = u - v$.
3. **Lengths.** Side lengths are arrow lengths: $a = \lVert v \rVert$, $b = \lVert u \rVert$ and $c = \lVert u - v \rVert$.
4. **The angle.** The angle at $C$ is the angle between $u$ and $v$, so $u \cdot v = \lVert u \rVert\,\lVert v \rVert \cos\gamma = b\,a\cos\gamma$.
5. **Expand and finish.** Multiply out like the square of a difference:
   $$c^2 = (u - v) \cdot (u - v) = \lVert u \rVert^2 - 2\,u \cdot v + \lVert v \rVert^2 = b^2 - 2ab\cos\gamma + a^2.$$
   Reordering, $c^2 = a^2 + b^2 - 2ab\cos\gamma$. ∎

![Triangle ABC with arrows u from C to A, v from C to B, and u − v from B to A.](../../figures/vectors.svg)

Example: $C = (0, 0)$, $A = (8, 0)$, $B = (2.5, 2.5\sqrt3)$, so that $a = 5$, $b = 8$, $\gamma = 60°$. Then $u = (8, 0)$, $v = (2.5, 2.5\sqrt3)$, $u \cdot v = 20 = 8 \cdot 5 \cdot \frac12$, and $u - v = (5.5, -2.5\sqrt3)$ has $\lVert u - v \rVert^2 = 30.25 + 18.75 = 49 = 64 - 40 + 25$.

## How the Lean proof follows it

Lean writes the arrow from `C` to `A` as `A -ᵥ C`, the length as `‖u‖`, and the dot product as `inner ℝ u v`.

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `set u := A -ᵥ C`, `set v := B -ᵥ C` | — |
| 2 | `huv : A -ᵥ B = u - v` | `vsub_sub_vsub_cancel_right` |
| 3 | `hBC : dist B C = ‖v‖`, `hAC : dist A C = ‖u‖`, `hAB : dist A B = ‖u - v‖` | `dist_eq_norm_vsub` |
| 4 | `hangle : ∠ A C B = InnerProductGeometry.angle u v` holds by definition (`rfl`); then `hdot : inner ℝ u v = ‖u‖ * ‖v‖ * Real.cos (∠ A C B)` | `InnerProductGeometry.cos_angle_mul_norm_mul_norm` |
| 5 | Rewrite the distances as lengths, expand `‖u - v‖ ^ 2`, put in `hdot`, and `ring` reorders | `norm_sub_sq_real`, `ring` |

The Lean proof doesn't import the library's Pythagorean theorem: that theorem is the special case $\gamma = 90°$, not a step of this proof. Mathlib's own version is `EuclideanGeometry.law_cos`, stated with the angle at the middle point and products `dist p q * dist p q` instead of squares.

[View the Lean proof](Proof.lean)
