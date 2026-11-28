# Roth's theorem on arithmetic progressions: proof from the corners theorem

[← Back to the theorem](../../)

## Idea

Draw a copy of $A$ along each diagonal line $x - y = a$, $a \in A$, of a grid of side $2N$. The resulting set $B$ of grid points has density at least $\delta/4$, so by the [corners theorem](../../../corners_theorem/) it contains a corner $(x, y), (x + d, y), (x, y + d)$. The three points of the corner lie on the diagonals of three elements of $A$, and those three elements are $a, a + d, a + 2d$.

![A = {0, 1, 3, 5} turned into the grid set B; the corner (3, 0), (5, 0), (3, 2) gives the progression 1, 3, 5.](../../figures/from_corners.svg)

## Proof

Let $\delta > 0$. The corners theorem, applied with density $\delta/4$, gives a threshold $N_0$: for every $M \ge N_0$, every set of at least $\frac{\delta}{4} M^2$ points of $\{0, \ldots, M - 1\}^2$ contains a corner $(x, y), (x + d, y), (x, y + d)$ with $d \ne 0$. We show that the same $N_0$ works for Roth's theorem. Let $N \ge N_0$ and $A \subseteq \{0, \ldots, N - 1\}$ with $|A| \ge \delta N$.

1. **The grid set.** Let
   $$B = \{ (t + a,\ t) : a \in A,\ 0 \le t < N \}.$$
   Since $a < N$ and $t < N$, both coordinates are below $2N$, so $B$ lies in the grid $\{0, \ldots, 2N - 1\}^2$. The point $(t + a, t)$ lies on the diagonal line $x - y = a$.
2. **Its size.** Different pairs $(a, t)$ give different points (the second coordinate gives $t$, and then the first gives $a$), so
   $$|B| = N \cdot |A| \ge N \cdot \delta N = \frac{\delta}{4} (2N)^2.$$
3. **A corner.** Since $2N \ge N \ge N_0$, the corners theorem gives $x, y, d$ with $d \ne 0$ and $(x, y), (x + d, y), (x, y + d) \in B$.
4. **Three elements of $A$.** By Step 1 each point lies on the diagonal of some element of $A$:
   $$x - y = a_1, \qquad (x + d) - y = a_2, \qquad x - (y + d) = a_3,$$
   with $a_1, a_2, a_3 \in A$. Then $a_1 = a_3 + d$ and $a_2 = a_3 + 2d$.
5. **The progression.** If $d > 0$, then $a_3,\ a_3 + d,\ a_3 + 2d$ are $a_3, a_1, a_2$, all in $A$. If $d < 0$, put $d' = -d > 0$; then $a_2,\ a_2 + d',\ a_2 + 2d'$ are $a_2, a_1, a_3$, all in $A$. ∎

In the figure, $N = 6$, $A = \{0, 1, 3, 5\}$ and the corner $(3, 0), (5, 0), (3, 2)$ has $d = 2$: its points lie on the diagonals $x - y = 3, 5, 1$, so $a_1 = 3$, $a_2 = 5$, $a_3 = 1$, and $1, 3, 5$ is the progression.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| Set-up | `Tau.corners_theorem.triangle_removal (δ / 4)` gives `N₀`, imported from the library's corners theorem | `positivity` |
| 1 | `cornerSet A N`, the image of $A \times \{0, \ldots, N - 1\}$ under $(a, t) \mapsto (t + a, t)$; `hsub`: it lies in the grid of side $2N$ | `Finset.image`, `Finset.mem_Ico`, `omega` |
| 2 | `hinj`: the map is one-to-one; `hcardB`: $\lvert B \rvert = \lvert A \rvert N$; `hdense`: $\frac{\delta}{4} (2N)^2 \le \lvert B \rvert$ | `Finset.card_image_of_injOn`, `Finset.card_product`, `nlinarith` |
| 3 | `hN₀ (2 * N) …` gives `x`, `y`, `d` | the library's corners theorem |
| 4 | `exists_of_mem_cornerSet` applied to the three points gives `a₁`, `a₂`, `a₃` with $x = y + a_1$, and so on | `omega` |
| 5 | The two cases `hneg` ($d < 0$) and `hpos` ($d > 0$), with $d' = (-d)$ or $d$ as a natural number (`Int.toNat`) | `omega` |

The Lean proof does not use Mathlib's `roth_3ap_theorem_nat`; it uses only the library's corners theorem, which in turn applies Mathlib's corners theorem.

[View the Lean proof](Proof.lean)
