# The angles of a triangle add up to 180°: parallel line proof

[← Back to the theorem](../../)

> **Proof style: `mathlib`.** The human proof below is the classic one with a parallel line. The Lean proof does **not** follow it step by step: it applies Mathlib's theorem `EuclideanGeometry.angle_add_angle_add_angle_eq_pi`, which is proved with vectors (see the end of this page). Mathlib does know about alternate angles, but only for *oriented* angles and only "up to a half turn" (it compares twice the angles, e.g. `EuclideanGeometry.two_zsmul_oangle_iff_parallel`). Turning those into the ordinary angles of this statement, and then adding three angles along a line, would be a long detour, so this proof uses Mathlib's angle-sum theorem directly.

## Idea

Draw the line through $A$ parallel to the opposite side $BC$. The two sides $AB$ and $AC$ cross both parallel lines, so the angles $\beta$ and $\gamma$ at $B$ and $C$ reappear at $A$, on either side of $\alpha$. There, $\beta$, $\alpha$ and $\gamma$ sit side by side along a straight line, so they add up to $180°$.

## Proof

Let $ABC$ be a triangle with angles $\alpha$ at $A$, $\beta$ at $B$ and $\gamma$ at $C$.

1. **Draw a parallel.** Through $A$, draw the line $DE$ parallel to $BC$, with $D$ on the same side of $A$ as $B$ and $E$ on the same side as $C$.
2. **Alternate angles at $B$.** The side $AB$ crosses the two parallel lines $DE$ and $BC$. Where a line crosses two parallel lines, the **alternate angles** (on opposite sides of the crossing line, between the parallels) are equal. So $\angle DAB = \angle ABC = \beta$.
3. **Alternate angles at $C$.** In the same way, $AC$ crosses $DE$ and $BC$, so $\angle EAC = \angle ACB = \gamma$.
4. **A straight angle at $A$.** Going from $D$ round to $E$ at the point $A$, we pass through $\angle DAB = \beta$, then $\angle BAC = \alpha$, then $\angle CAE = \gamma$. Together they make the straight angle $DAE$, which is $180°$. So
   $$\beta + \alpha + \gamma = 180°. \quad \blacksquare$$

![Triangle ABC with the parallel line through A; β and γ reappear at A next to α.](../../figures/parallel_line.svg)

Step 2 is where Euclid's parallel postulate is used: equal alternate angles is a property of *parallel* lines, and it fails in geometries without that postulate, such as on a sphere.

## How the Lean proof follows it

The Lean proof is short, because it uses Mathlib's version of the theorem:

| Part | In `Proof.lean` | Main Lean tools |
|---|---|---|
| The theorem itself | `angle_add_angle_add_angle_eq_pi C hAB.symm` gives `∠ A B C + ∠ B C A + ∠ C A B = π` (it only needs `B ≠ A`) | `EuclideanGeometry.angle_add_angle_add_angle_eq_pi` |
| Match the statement's order | `angle_comm` turns `∠ B C A` into `∠ A C B` and `∠ C A B` into `∠ B A C`; `linarith` reorders the sum | `EuclideanGeometry.angle_comm`, `linarith` |

None of Steps 1–4 appears in the Lean code; they happen inside Mathlib's proof, in a different form. That proof works with **vectors**: the angle $\angle BAC$ is the angle between the arrows $\vec{AB}$ and $\vec{AC}$. Its key step (`InnerProductGeometry.angle_eq_angle_add_add_angle_add`) says that in a parallelogram spanned by two arrows $x$ and $y$, the diagonal $x + y$ splits the angle between $x$ and $y$ into two parts. Those two parts are equal to two angles of the triangle, much like the alternate angles in Steps 2–3. Mathlib proves that step by computing the cosine and sine of the angles from dot products and lengths.

[View the Lean proof](Proof.lean)
