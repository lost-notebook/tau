# Heine–Borel theorem: least upper bound proof with open covers

[← Back to the theorem](../../)

## Idea

Walk from $a$ to the right and see how far we get with finitely many sets of the cover. Call $x$ **good** if $[a, x]$ is covered by finitely many of them, and let $c$ be the least upper bound of the good points. The point $c$ lies in some open set $U_j$ of the cover, which also contains a little interval around $c$. A good point just left of $c$, plus the one extra set $U_j$, shows that points a little to the **right** of $c$ are good too. That is impossible unless $c$ is already $b$, and then $[a, b]$ is finitely covered.

![The good points, their least upper bound c, and the open set U_j around c.](../../figures/open_cover.svg)

## Proof

Let $a \le b$. (If $a > b$, the interval is empty and there is nothing to cover.)

1. **An open cover.** Let $U_i$, for $i$ in some index set, be open sets whose union contains $[a, b]$. We must find finitely many of them that cover $[a, b]$.
2. **Good points.** Call $x \in [a, b]$ **good** if $[a, x]$ is covered by finitely many of the $U_i$, and let $S$ be the set of good points. The point $a$ is good: $[a, a] = \{a\}$, and $a$ lies in some $U_i$. Also $b$ is an upper bound of $S$.
3. **The least upper bound.** By the completeness of the real numbers, $S$ has a least upper bound $c$, and $a \le c \le b$.
4. **An open set around $c$.** Since $c \in [a, b]$, it lies in some $U_j$. As $U_j$ is open, there is $\varepsilon > 0$ such that every point $z$ with $|z - c| < \varepsilon$ is in $U_j$.
5. **A good point near $c$.** Since $c - \varepsilon < c$ is not an upper bound of $S$, there is a good point $x$ with $c - \varepsilon < x \le c$. So $[a, x]$ is covered by finitely many sets, say $U_{i_1}, \ldots, U_{i_n}$.
6. **One more set.** Let $y = \min\left(b, c + \frac{\varepsilon}{2}\right)$. Then $U_j, U_{i_1}, \ldots, U_{i_n}$ cover $[a, y]$: a point $z \le x$ is covered by the $U_{i_k}$, and a point $z$ with $x < z \le y$ satisfies $c - \varepsilon < z \le c + \frac{\varepsilon}{2}$, so it is in $U_j$. Hence $y$ is good.
7. **So $c = b$.** As $y$ is good, $y \le c$. If $c < b$, then $y = \min\left(b, c + \frac{\varepsilon}{2}\right) > c$, a contradiction. So $c = b$, and then $y = \min\left(b, b + \frac{\varepsilon}{2}\right) = b$.
8. **Conclusion.** By Step 6, $[a, b] = [a, y]$ is covered by the finitely many sets $U_j, U_{i_1}, \ldots, U_{i_n}$. ∎

The proof uses completeness in Step 3, just like the proofs of the [intermediate value theorem](../../../../../analysis/real_analysis/intermediate_value_theorem/) and the [Bolzano–Weierstrass theorem](../../../../../analysis/real_analysis/bolzano_weierstrass/). On the rational numbers alone it fails: there, the rationals between 0 and 2 are covered by the sets of rationals below $\sqrt 2 - \frac{1}{n}$ and above $\sqrt 2 + \frac{1}{n}$, with no finite subcover.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| Set-up | if `b < a`, the interval is empty; otherwise `hab : a ≤ b` | `Set.Icc_eq_empty_of_lt`, `isCompact_empty` |
| 1 | `rw [isCompact_iff_finite_subcover]`, then `intro ι U hU hcover`: open sets `U i` covering `[a, b]` | `isCompact_iff_finite_subcover` |
| 2 | `S := {x \| x ∈ Set.Icc a b ∧ ∃ t : Finset ι, Set.Icc a x ⊆ ⋃ i ∈ t, U i}` (a `Finset` is a finite set of indices); `haS`, `hSbdd` | `Set.mem_iUnion` |
| 3 | `c := sSup S`; `hac`, `hcb` | `le_csSup`, `csSup_le` |
| 4 | `j` with `c ∈ U j`; `ε` with the ball of radius `ε` around `c` inside `U j` | `Metric.isOpen_iff` |
| 5 | `x ∈ S` with `c - ε < x`, and `t` covering `[a, x]` | `exists_lt_of_lt_csSup` |
| 6 | `y := min b (c + ε / 2)`; `hcover_y`: `insert j t` covers `[a, y]`, splitting into `z ≤ x` and `x < z`; `hyS : y ∈ S` | `Set.mem_iUnion₂`, `Metric.mem_ball`, `abs_lt` |
| 7 | `hyc : y ≤ c`; `hcb' : c = b` by contradiction; `hyb : y = b` | `lt_min`, `min_eq_left` |
| 8 | `⟨insert j t, hyb ▸ hcover_y⟩` | |

Mathlib's own version of the theorem is `isCompact_Icc`, proved with filters for any complete linear order. It is not used here.

[View the Lean proof](Proof.lean)
