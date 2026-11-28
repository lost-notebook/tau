# Fundamental theorem of algebra: minimum modulus proof (d'Alembert's lemma)

[← Back to the theorem](../../)

## Idea

Look for the point where $|p(z)|$ is smallest. Far away from $0$, $|p(z)|$ is huge, so a smallest value exists, at some point $z_0$. If $p(z_0)$ were not $0$, we could move a little away from $z_0$ in a well-chosen direction and make $|p|$ smaller (**d'Alembert's lemma**). That would contradict the choice of $z_0$, so $p(z_0) = 0$.

![Left: the inputs z, with a small step from z₀ = i. Right: the values; p(z₀) lies on the circle of radius |p(z₀)|, and the step moves the value inside it, closer to 0.](../../figures/dalembert.svg)

## Proof

Let $p$ be a polynomial of degree $n \ge 1$ with complex coefficients.

1. **$|p(z)|$ grows without bound.** For large $|z|$ the top term $a_n z^n$ outweighs all the others, so $|p(z)| \to \infty$ as $|z| \to \infty$.
2. **A smallest value.** By Step 1 there is a radius $R$ such that $|p(z)| > |p(0)|$ whenever $|z| > R$. On the closed disk $|z| \le R$, the continuous function $|p|$ has a smallest value, at some $z_0$ (the [extreme value theorem](../../../../real_analysis/extreme_value_theorem/) in two dimensions: a closed disk is compact). Outside the disk $|p|$ is bigger than $|p(0)| \ge |p(z_0)|$. So $|p(z_0)| \le |p(z)|$ for **every** complex $z$.

Now suppose $a = p(z_0) \ne 0$. Steps 3–7 find a point where $|p|$ is smaller than $|a|$ (d'Alembert's lemma).

3. **Expand around $z_0$.** Writing $z = z_0 + w$ and multiplying out, $p(z_0 + w)$ is a polynomial in $w$ with constant term $a$, and it is not constant. Let $k \ge 1$ be the lowest power of $w$ that appears after the constant. Then
   $$p(z_0 + w) = a + w^k s(w),$$
   where $s$ is a polynomial with $b = s(0) \ne 0$. (So $p(z_0 + w) = a + b w^k + \text{higher powers}$.)
4. **Choose a direction.** Let $c$ be a complex number with $c^k = -\frac{a}{b}$. Such a $k$-th root exists: write $-\frac{a}{b} = r(\cos\theta + i \sin\theta)$ and take $c = r^{1/k}\left(\cos\frac{\theta}{k} + i \sin\frac{\theta}{k}\right)$.
5. **$s(w)$ stays close to $b$.** The polynomial $s$ is continuous, so there is $\delta > 0$ with $|s(w) - b| < \frac{|b|}{2}$ whenever $|w| < \delta$.
6. **A small step.** Take a real number $t$ with $0 < t \le \frac{1}{2}$, small enough that $w = t c$ has $|w| < \delta$. Then $w^k = t^k c^k = -t^k \frac{a}{b}$, and
   $$p(z_0 + w) = a - t^k \frac{a}{b} s(w) = a \left( (1 - t^k) - t^k \cdot \frac{s(w) - b}{b} \right).$$
7. **The step lowers $|p|$.** By the triangle inequality and Step 5,
   $$|p(z_0 + w)| \le |a| \left( (1 - t^k) + t^k \cdot \frac{|s(w) - b|}{|b|} \right) < |a| \left( 1 - t^k + \frac{t^k}{2} \right) = |a| \left( 1 - \frac{t^k}{2} \right) < |a|.$$
8. **Conclusion.** Step 7 contradicts Step 2. So $p(z_0) = 0$: $z_0$ is a root. ∎

**Why the direction matters.** Near $z_0$, $p(z_0 + w) \approx a + b w^k$. Choosing $w^k$ to point opposite to $\frac{a}{b}$ makes $b w^k$ point from $a$ straight towards $0$. In the figure, $p(z) = z^3 - 1$ and $z_0 = i$: $a = -1 - i$, $k = 1$, $b = -3$, $c = -\frac{1 + i}{3}$, and the value moves from $a$ towards $0$, inside the circle $|p| = |a| = \sqrt 2$. Over the real numbers this step can fail: for $p(x) = x^2 + 1$ at $x_0 = 0$, $p(0 + w) = 1 + w^2$, and we would need $w^2 = -1$; that is why $x^2 + 1$ has a smallest value $1$ on the real line but no real root.

## How the Lean proof follows it

Steps 3–7 are the lemma `exists_norm_lt`; the main theorem `minimum_modulus` carries out Steps 1, 2 and 8. Lean writes $|z|$ as `‖z‖`.

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `htend`: `‖p(z)‖ → ∞` as `z` leaves every compact set | `Polynomial.tendsto_norm_atTop`, `tendsto_norm_cocompact_atTop` |
| 2 | `z₀` with `‖p(z₀)‖ ≤ ‖p(z)‖` for all `z` | `Continuous.exists_forall_le` (a continuous function that tends to ∞ has a minimum, by compactness of closed disks), `Polynomial.continuous` |
| 3 | `q := p.comp (X + C z₀)`, so `q(w) = p(w + z₀)`; `hqa`: `q - a ≠ 0`, because `q` has the same degree as `p`; `q - a = X ^ k * s` with `k` the multiplicity of the root `0`, `hk : 0 < k`, `hb : s(0) ≠ 0`; `hformula` | `Polynomial.natDegree_comp`, `Polynomial.exists_eq_pow_rootMultiplicity_mul_and_not_dvd`, `Polynomial.rootMultiplicity_pos`, `Polynomial.dvd_iff_isRoot` |
| 4 | `c := (-a / b) ^ (1 / k)` with the complex power function; `hc : c ^ k = -a / b` | `Complex.cpow_nat_inv_pow` |
| 5 | `δ` from the continuity of `s` at `0` with `ε = ‖b‖ / 2` | `Metric.continuousAt_iff` |
| 6 | `t := min (1/2) (δ / (2 (‖c‖ + 1)))`, `w := t * c`; `hw : ‖w‖ < δ`; `key`: the formula for `p(z₀ + w)` | `field_simp`, `ring` |
| 7 | `hnorm1`, `hnorm2`, the triangle inequality `htri`, and the final `calc` | `norm_sub_le`, `norm_mul`, `Complex.norm_real` |
| 8 | `by_contra`, then `exists_norm_lt` gives a smaller value, contradicting `hz₀` | |

The $k$-th root in Step 4 comes from Mathlib's complex power function (built from the complex exponential and logarithm), not from the fundamental theorem itself. Mathlib's own proof of the theorem, `Complex.exists_root`, is different: it uses Liouville's theorem from complex analysis. It is not used here.

[View the Lean proof](Proof.lean)
