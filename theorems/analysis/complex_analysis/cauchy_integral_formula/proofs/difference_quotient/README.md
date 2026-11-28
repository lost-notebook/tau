# Cauchy's integral formula: proof with Cauchy's integral theorem applied to the difference quotient

[← Back to the theorem](../../)

## Idea

Split $f(z)$ as $f(w) + \bigl(f(z) - f(w)\bigr)$. The first part contributes $f(w) \oint \frac{dz}{z - w} = 2\pi i \, f(w)$. The second part contributes the integral of the **difference quotient** $\frac{f(z) - f(w)}{z - w}$, which looks dangerous at $z = w$ but is in fact harmless there: it tends to $f'(w)$. So it is a well-behaved function on the whole disc, and **Cauchy's integral theorem** says its integral around the circle is $0$.

![The disc, the point w inside, and a point z on the circle.](../../figures/cauchy_formula.svg)

## Proof

Let $f$ be continuous on the closed disc $|z - c| \le R$ and complex differentiable on the open disc $|z - c| < R$, and let $|w - c| < R$. All integrals are once counterclockwise around the circle $|z - c| = R$.

1. **The difference quotient.** Define
   $$g(z) = \frac{f(z) - f(w)}{z - w} \quad (z \ne w), \qquad g(w) = f'(w).$$
   At points $z \ne w$, $g$ is continuous wherever $f$ is, and complex differentiable wherever $f$ is (a quotient of differentiable functions with nonzero denominator). At $z = w$, $g$ is continuous: that is exactly the definition of $f'(w)$. So $g$ is continuous on the closed disc and complex differentiable at every point of the open disc except possibly $w$.
2. **Cauchy's integral theorem.** We use the integral theorem in the following form: *if $g$ is continuous on the closed disc and complex differentiable at all points of the open disc except finitely many (in fact, countably many), then $\oint g(z) \, dz = 0$.* The exceptional points are allowed because $g$ is still continuous there, hence bounded nearby, say by $B$: a small loop of length $\ell$ around such a point has an integral of size at most $B \ell$, which tends to $0$ as the loop shrinks. With the single exception $w$, Step 1 gives
   $$\oint g(z) \, dz = 0.$$
3. **Back to $f$ on the circle.** On the circle $z \ne w$ (because $w$ is strictly inside), so there
   $$g(z) = \frac{f(z)}{z - w} - f(w) \cdot \frac{1}{z - w}.$$
   Both terms are continuous on the circle, so the integral splits:
   $$0 = \oint \frac{f(z)}{z - w} \, dz - f(w) \oint \frac{dz}{z - w}.$$
4. **The integral of $\frac{1}{z - w}$ is $2\pi i$.** For $w = c$ this is the computation in the theorem's README: with $z = c + R e^{i\theta}$ the integrand becomes $i$. For other $w$ inside, write
   $$\frac{1}{z - w} = \frac{1}{z - c} \cdot \frac{1}{1 - \frac{w - c}{z - c}} = \sum_{n \ge 0} \frac{(w - c)^n}{(z - c)^{n + 1}},$$
   a geometric series that converges uniformly on the circle, since $\left|\frac{w - c}{z - c}\right| = \frac{|w - c|}{R} < 1$. Integrate term by term: the term $n = 0$ gives $2\pi i$, and for $n \ge 1$ the integral of $(z - c)^{-n-1}$ is $\int_0^{2\pi} i R^{-n} e^{-in\theta} \, d\theta = 0$.
5. **Conclusion.** Steps 3 and 4 give $\oint \frac{f(z)}{z - w} \, dz = 2\pi i \, f(w)$. ∎

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| Set-up | `hR : 0 < R` from `w ∈ ball c R` | `Metric.pos_of_mem_ball` |
| 1 | `g := dslope f w`, Mathlib's difference quotient (equal to `slope f w z` for `z ≠ w` and to the derivative at `w`); `hcg`: continuous on the closed disc; `hdg`: differentiable on the open disc minus `{w}` | `dslope`, `continuousOn_dslope`, `differentiableAt_dslope_of_ne` |
| 2 | `h0 : ∮ g = 0`, with the exceptional set `{w}` (countable) | `Complex.circleIntegral_eq_zero_of_differentiable_on_off_countable` |
| 3 | `hgeq`: on the sphere, `g z = f z / (z - w) - f w * (z - w)⁻¹` (`field_simp`); `hi1`, `hi2`: both parts are integrable because they are continuous on the circle; then `integral_congr`, `integral_sub`, `integral_const_mul` | `dslope_of_ne`, `slope_def_field`, `ContinuousOn.circleIntegrable`, `circleIntegral.integral_sub` |
| 4 | `hI : ∮ (z - w)⁻¹ = 2πi` | `circleIntegral.integral_sub_inv_of_mem_ball` |
| 5 | rewrite `h0` to `∮ f z / (z - w) = f w * (2πi)` and rearrange with `ring` | `sub_eq_zero` |

Cauchy's integral theorem (Step 2) and the value $2\pi i$ (Step 4) are taken from Mathlib as building blocks. Mathlib proves Step 4 with the geometric series, as above, and proves the integral theorem for a disc from its version for rectangles, through the change of variables $z = c + e^{\zeta}$. Mathlib's own statement of the formula is `Complex.circleIntegral_div_sub_of_differentiable_on_off_countable`; it is not used here.

[View the Lean proof](Proof.lean)
