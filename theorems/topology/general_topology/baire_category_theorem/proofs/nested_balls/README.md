# Baire category theorem: proof with nested closed balls

[← Back to the theorem](../../)

## Idea

To show that $\bigcap_n U_n$ is dense, take any ball $B(x, \varepsilon)$ and find a point of it that lies in every $U_n$. Since $U_1$ is open and dense, a small closed ball fits inside $B(x, \varepsilon) \cap U_1$; since $U_2$ is open and dense, an even smaller closed ball fits inside that one and $U_2$; and so on. The balls shrink to a single point, which completeness guarantees exists, and that point is in all of them.

![Closed balls B₁ ⊇ B₂ ⊇ B₃ ⊇ ⋯, each avoiding the next missing line, shrink to a point z.](../../figures/nested_balls.svg)

## Proof

Let $X$ be a complete metric space and $U_0, U_1, U_2, \ldots$ open dense subsets. Write $B(c, r)$ for the open ball and $\overline{B}(c, r) = \{ y : d(c, y) \le r \}$ for the closed ball. Fix $x \in X$ and $\varepsilon > 0$; we find a point of $B(x, \varepsilon)$ in every $U_n$.

1. **One step.** *Given an open ball $B(c, r)$ and an open dense set $V$, there is a closed ball $\overline{B}(c', r')$ with $0 < r' \le \frac{r}{2}$ inside $B(c, r) \cap V$.* Since $V$ is dense, it meets $B(c, r)$ at some point $y$. The set $B(c, r) \cap V$ is open (both are open), so it contains a ball $B(y, \delta)$. Take $c' = y$ and $r' = \min\left(\frac{\delta}{2}, \frac{r}{2}\right)$: then $\overline{B}(y, r') \subseteq B(y, \delta)$ because $r' < \delta$.
2. **The sequence of balls.** Start with $c_0 = x$ and $r_0 = \frac{\varepsilon}{2}$. Given $(c_n, r_n)$, apply Step 1 to $B(c_n, r_n)$ and $V = U_n$ to get $(c_{n+1}, r_{n+1})$ with
   $$\overline{B}(c_{n+1}, r_{n+1}) \subseteq B(c_n, r_n) \cap U_n, \qquad 0 < r_{n+1} \le \frac{r_n}{2}.$$
   So $r_n \le \frac{\varepsilon}{2} \cdot \frac{1}{2^n}$. (Making infinitely many choices one after the other like this uses the axiom of dependent choice.)
3. **Nested balls.** Each closed ball lies in the previous open ball, hence in the previous closed ball: $\overline{B}(c_m, r_m) \subseteq \overline{B}(c_n, r_n)$ for $m \ge n$. In particular $c_m \in \overline{B}(c_n, r_n)$, that is, $d(c_n, c_m) \le r_n$, for all $m \ge n$.
4. **A limit point.** By Step 3, $d(c_n, c_{n+1}) \le r_n \le \frac{\varepsilon}{2} \cdot \frac{1}{2^n}$, so the centres form a Cauchy sequence (as in the Banach fixed-point theorem). $X$ is complete, so $c_n \to z$ for some $z \in X$.
5. **$z$ is in every ball.** For a fixed $n$, all $c_m$ with $m \ge n$ lie in the closed set $\overline{B}(c_n, r_n)$, so their limit $z$ does too.
6. **Conclusion.** $z \in \overline{B}(c_0, r_0) = \overline{B}\left(x, \frac{\varepsilon}{2}\right) \subseteq B(x, \varepsilon)$, and for every $n$, $z \in \overline{B}(c_{n+1}, r_{n+1}) \subseteq U_n$. So $B(x, \varepsilon)$ meets $\bigcap_n U_n$. As $x$ and $\varepsilon$ were arbitrary, $\bigcap_n U_n$ is dense. ∎

The closed balls in Step 2 matter: with open balls, the limit $z$ could sit on the boundary of a ball and miss it. In $\mathbb{Q}$ the proof breaks at Step 4: the centres can converge to an irrational number, which is not a point of the space.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| Set-up | density means every ball `ball x ε` meets the set | `Metric.dense_iff` |
| 1 | `exists_closedBall_subset`: `y` in `ball c r ∩ V`, a ball `ball y δ` inside it, and the closed ball of radius `min (δ / 2) (r / 2)` | `Dense.inter_open_nonempty`, `Metric.isOpen_iff`, `closedBall_subset_ball` |
| 2 | `hstep` and `choose F hF`: a choice function for Step 1; `s n = (cₙ, rₙ)` defined by recursion from `(x, ε / 2)`; `hpos`, `hrad`: $0 < r_n \le \frac{\varepsilon}{2} (\frac{1}{2})^n$; `hsub`: the inclusion of Step 2 | `Nat.rec`, `gcongr` |
| 3 | `hnest` by induction on `m ≥ n`; `hmem`: later centres lie in earlier closed balls | `Nat.le_induction`, `ball_subset_closedBall` |
| 4 | `hcauchy`: consecutive centres are at most $r_n$ apart, a geometric bound; the limit `z` | `cauchySeq_of_le_geometric`, `cauchySeq_tendsto_of_complete` |
| 5 | `hzball`: closed balls are closed sets, so they contain the limit | `isClosed_closedBall`, `IsClosed.mem_of_tendsto` |
| 6 | `z ∈ ball x ε` from `hzball 0`; `z ∈ U n` from `hsub n` and `hzball (n + 1)` | `mem_iInter` |

Mathlib proves the theorem in the same way (`BaireSpace.of_pseudoEMetricSpace_completeSpace`, with extended distances); it is not used here.

[View the Lean proof](Proof.lean)
