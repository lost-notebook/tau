# Liouville's theorem: proof with Cauchy's integral formula at two points

[← Back to the theorem](../../)

## Idea

[Cauchy's integral formula](../../../cauchy_integral_formula/) gives $f(a)$ and $f(b)$ as integrals around the same circle $|z| = R$. Subtracting, $f(a) - f(b)$ is the integral of $f(z) \left( \frac{1}{z - a} - \frac{1}{z - b} \right) = \frac{f(z)(a - b)}{(z - a)(z - b)}$. On a huge circle the denominator is about $R^2$, while the circle only has length $2\pi R$. So the integral is of size about $\frac{1}{R}$, and letting $R \to \infty$ shows $f(a) = f(b)$.

![The big circle |z| = R, the points a and b inside the circle of radius R/2, and a point z on the big circle.](../../figures/two_points.svg)

## Proof

Let $f$ be entire with $|f(z)| \le M$ for all $z$, and let $a$, $b$ be two complex numbers. Suppose, for a contradiction, that $d = |f(a) - f(b)| > 0$. (Since $|f(0)| \le M$, the bound $M$ is at least $0$.)

1. **A large radius.** Choose a radius $R$ so large that $|a| \le \frac{R}{2}$, $|b| \le \frac{R}{2}$ and $\frac{4 M |a - b|}{R} < d$. For instance $R = 2 \max(|a|, |b|) + 1 + \frac{4 M |a - b|}{d}$ works. Then $a$ and $b$ lie inside the circle $|z| = R$.
2. **Cauchy's integral formula at $a$ and at $b$.** $f$ is continuous on the closed disc $|z| \le R$ and complex differentiable inside, so
   $$\oint_{|z| = R} \frac{f(z)}{z - a} \, dz = 2\pi i \, f(a), \qquad \oint_{|z| = R} \frac{f(z)}{z - b} \, dz = 2\pi i \, f(b).$$
3. **Subtract.** Both integrands are continuous on the circle, so the integrals can be subtracted:
   $$2\pi i \bigl( f(a) - f(b) \bigr) = \oint_{|z| = R} \left( \frac{f(z)}{z - a} - \frac{f(z)}{z - b} \right) dz.$$
4. **Bound the integrand.** For $|z| = R$ we have $|z - a| \ge |z| - |a| \ge R - \frac{R}{2} = \frac{R}{2}$, and in the same way $|z - b| \ge \frac{R}{2}$. Putting the two fractions over a common denominator,
   $$\left| \frac{f(z)}{z - a} - \frac{f(z)}{z - b} \right| = \frac{|f(z)| \, |a - b|}{|z - a| \, |z - b|} \le \frac{M |a - b|}{(R/2)^2}.$$
5. **Bound the integral.** The integral of a function around a circle of radius $R$ has size at most the length $2\pi R$ of the circle times a bound for the function. So
   $$2\pi d = \bigl| 2\pi i (f(a) - f(b)) \bigr| \le 2\pi R \cdot \frac{M |a - b|}{(R/2)^2} = 2\pi \cdot \frac{4 M |a - b|}{R},$$
   that is, $d \le \frac{4 M |a - b|}{R}$.
6. **Contradiction.** By the choice of $R$ in Step 1, $\frac{4 M |a - b|}{R} < d$. So $d < d$, which is impossible. Hence $f(a) = f(b)$. ∎

Example of the bound: for $|f| \le 1$, $a = 0$ and $b = 1$, Step 5 gives $|f(0) - f(1)| \le \frac{4}{R}$; with $R = 400$ the two values differ by at most $0.01$, and with $R = 4 \cdot 10^6$ by at most $10^{-6}$. Since every $R \ge 2$ is allowed, the difference is $0$.

The textbook proof bounds the derivative instead: Cauchy's formula for $f'$ gives $|f'(z)| \le \frac{M}{R}$ for every $R$, so $f' = 0$ and $f$ is constant. The proof here needs only the formula for $f$ itself, which is the theorem in the library.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| Set-up | `by_contra hne`; `d := ‖f a - f b‖ > 0`; `hM0 : 0 ≤ M` | `norm_pos_iff` |
| 1 | `R := 2 * max ‖a‖ ‖b‖ + 1 + 4 * M * ‖a - b‖ / d`; `haR`, `hbR`: $2\lvert a\rvert, 2\lvert b\rvert \le R$; `ha`, `hb`: $a$, $b$ are in the open ball of radius $R$ | `le_max_left`, `mem_ball_zero_iff` |
| 2 | `h1`, `h2`: the library's Cauchy integral formula, `Tau.cauchy_integral_formula.difference_quotient`, at `a` and at `b` | `Differentiable.continuous`, `Differentiable.differentiableOn` |
| 3 | `hia`, `hib`: both integrands are continuous on the circle; `hsub`: the integral of the difference is `2πi (f a - f b)` | `ContinuousOn.circleIntegrable`, `circleIntegral.integral_sub` |
| 4 | `hbound`: `hza`, `hzb` give $\lvert z - a\rvert, \lvert z - b\rvert \ge R/2$; `heq` is the common denominator; then `gcongr` | `norm_sub_norm_le`, `norm_div`, `norm_mul` |
| 5 | `hest`: the integral is at most $2\pi R$ times the bound; `hnorm`: $\lvert 2\pi i (f(a) - f(b))\rvert = 2\pi d$; `hkey`: $d \le 4M\lvert a - b\rvert / R$ | `circleIntegral.norm_integral_le_of_norm_le_const` |
| 6 | `hlt`: $4M\lvert a - b\rvert / R < d$ from the choice of `R`; `linarith` closes the contradiction | `div_lt_iff₀` |

Mathlib's own Liouville theorem, `Differentiable.apply_eq_apply_of_bounded`, is proved with Cauchy's estimate for the derivative; it is not used here.

[View the Lean proof](Proof.lean)
