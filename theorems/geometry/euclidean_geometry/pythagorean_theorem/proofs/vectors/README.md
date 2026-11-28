# Pythagorean theorem: vector proof

[← Back to the theorem](../../)

## Idea

Describe the two legs as arrows (**vectors**) $u$ and $v$ starting at the right-angle corner $C$. The hypotenuse is then the arrow $u - v$. Squaring the length of $u - v$ works like squaring a difference of numbers: $\lVert u - v \rVert^2 = \lVert u \rVert^2 - 2\,u \cdot v + \lVert v \rVert^2$. The middle term is the **dot product** $u \cdot v$, which is $0$ exactly when the arrows are at right angles. What is left is $c^2 = b^2 + a^2$.

This is a different proof from the [picture proof on the theorem page](../../#the-classic-picture-proof). That one compares areas; this one computes lengths, and it is the one the Lean proof follows step by step.

## Background: vectors and the dot product

- A **vector** is an arrow, recorded by how far it goes in each direction: $u = (u_1, u_2)$. The arrow from point $P$ to point $Q$ is $Q - P$ (subtract the coordinates).
- The **length** of $u$ is $\lVert u \rVert = \sqrt{u_1^2 + u_2^2}$. So the distance between two points is the length of the arrow between them.
- The **dot product** of $u$ and $v$ is the number $u \cdot v = u_1 v_1 + u_2 v_2$. It behaves like multiplication: $u \cdot v = v \cdot u$, it distributes over $+$ and $-$, and $u \cdot u = \lVert u \rVert^2$.
- The angle $\theta$ between two arrows satisfies $u \cdot v = \lVert u \rVert \, \lVert v \rVert \cos\theta$. Mathlib takes this as the definition of the angle. Since $\cos 90° = 0$ and $90°$ is the only angle between $0°$ and $180°$ with cosine $0$, two arrows are at right angles exactly when $u \cdot v = 0$.

Example: $u = (4, 0)$ and $v = (0, 3)$ give $u \cdot v = 4 \cdot 0 + 0 \cdot 3 = 0$: they are at right angles.

## Proof

Let $ABC$ have a right angle at $C$, with $a = BC$, $b = AC$, $c = AB$.

1. **Arrows from $C$.** Let $u = A - C$ (the arrow from $C$ to $A$) and $v = B - C$ (from $C$ to $B$).
2. **The hypotenuse.** The arrow from $B$ to $A$ is $A - B = (A - C) - (B - C) = u - v$.
3. **Lengths.** Side lengths are arrow lengths: $a = \lVert v \rVert$, $b = \lVert u \rVert$ and $c = \lVert u - v \rVert$.
4. **The right angle.** The angle at $C$ is the angle between $u$ and $v$. It is $90°$, so $u \cdot v = 0$.
5. **Expand and finish.** Multiply out like the square of a difference:
   $$c^2 = \lVert u - v \rVert^2 = (u - v) \cdot (u - v) = u \cdot u - 2\,u \cdot v + v \cdot v = \lVert u \rVert^2 - 2\,u \cdot v + \lVert v \rVert^2.$$
   With $u \cdot v = 0$ this is $c^2 = b^2 + a^2$. ∎

Example: $C = (0, 0)$, $A = (4, 0)$, $B = (0, 3)$. Then $u = (4, 0)$, $v = (0, 3)$, $u - v = (4, -3)$, and $\lVert u - v \rVert^2 = 16 + 9 = 25 = \lVert u \rVert^2 + \lVert v \rVert^2$.

![The right triangle with arrows u from C to A, v from C to B, and u − v from B to A.](../../figures/vectors.svg)

## How the Lean proof follows it

Lean writes the arrow from `C` to `A` as `A -ᵥ C`, the length as `‖u‖`, and the dot product as `inner ℝ u v` (also written $\langle u, v \rangle$).

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `set u := A -ᵥ C`, `set v := B -ᵥ C` | — |
| 2 | `huv : A -ᵥ B = u - v` | `vsub_sub_vsub_cancel_right` |
| 3 | `hBC : dist B C = ‖v‖`, `hAC : dist A C = ‖u‖`, `hAB : dist A B = ‖u - v‖` | `dist_eq_norm_vsub` |
| 4 | `hperp : inner ℝ u v = 0`, from the hypothesis `∠ A C B = π / 2` (by definition, `∠ A C B` is the angle between `A -ᵥ C` and `B -ᵥ C`) | `InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two` |
| 5 | Rewrite the distances as lengths, expand `‖u - v‖ ^ 2`, set the dot product to 0, and `ring` tidies up | `norm_sub_sq_real`, `ring` |

Step 5 uses Mathlib's expansion `norm_sub_sq_real`, which is the vector version of the square of a difference. The library's [square of a sum](../../../../../algebra/elementary_algebra/square_of_sum/) is about real numbers, not vectors, so it isn't imported here.

Mathlib's own version is `EuclideanGeometry.dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two`, which also includes the converse.

[View the Lean proof](Proof.lean)
