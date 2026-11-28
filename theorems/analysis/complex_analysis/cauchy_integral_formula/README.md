# Cauchy's integral formula

<!-- BEGIN GENERATED: badges -->
**Level:** [6 · Graduate](../../../../levels/level-6.md) · **Areas:** [Complex analysis](../../../../categories/complex_analysis.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

If $f$ is complex differentiable inside a disc and continuous up to its boundary circle, then the value of $f$ at any point $w$ inside the disc is an average of its values on the circle:

$$
f(w) = \frac{1}{2\pi i} \oint_{|z - c| = R} \frac{f(z)}{z - w} \, dz \qquad \text{for every } w \text{ with } |w - c| < R,
$$

where the integral goes once around the circle, counterclockwise.

## What it means

A function $f$ of a complex variable is **complex differentiable** at a point $z$ if the limit $f'(z) = \lim_{h \to 0} \frac{f(z + h) - f(z)}{h}$ exists, where $h$ may approach $0$ from any direction in the plane. This is much stronger than having partial derivatives: it says that near $z$, $f$ acts like multiplication by the single complex number $f'(z)$. Polynomials, $e^z$, $\sin z$ and $\cos z$ are complex differentiable everywhere; $\overline{z}$ and $|z|^2$ are not.

The **integral around a circle** of a function $g$ is defined by walking around the circle: write $z = c + R e^{i\theta}$ for $0 \le \theta \le 2\pi$, so $dz = i R e^{i\theta} \, d\theta$, and

$$
\oint_{|z - c| = R} g(z) \, dz = \int_0^{2\pi} g\left(c + R e^{i\theta}\right) \, i R e^{i\theta} \, d\theta.
$$

The basic example is $g(z) = \frac{1}{z - c}$: the integrand becomes $\frac{1}{R e^{i\theta}} \cdot i R e^{i\theta} = i$, and the integral is $2\pi i$. This is where the $2\pi i$ in the formula comes from.

![A disc with centre c and radius R, a point w inside, a point z on the circle, and the segment z − w.](figures/cauchy_formula.svg)

**Example.** Take $f(z) = z^2$, the unit circle ($c = 0$, $R = 1$) and $w = \frac{1}{2}$. Dividing, $\frac{z^2}{z - 1/2} = z + \frac{1}{2} + \frac{1/4}{z - 1/2}$. Around a circle, the integrals of $z$ and of a constant are $0$ (for $z$: the integrand is $e^{i\theta} \cdot i e^{i\theta} = i e^{2i\theta}$, which averages to $0$), and the last term gives $\frac{1}{4} \cdot 2\pi i$. So

$$
\oint_{|z| = 1} \frac{z^2}{z - 1/2} \, dz = \frac{\pi i}{2} = 2\pi i \cdot \left(\tfrac{1}{2}\right)^2 = 2\pi i \cdot f\left(\tfrac{1}{2}\right).
$$

**Differentiability is needed.** The function $f(z) = |z|^2$ is continuous but not complex differentiable. On the unit circle it equals $1$, so the integral of $\frac{f(z)}{z}$ around the circle is $2\pi i$, while $2\pi i \cdot f(0) = 0$.

The formula is surprising: the values of $f$ on the circle alone fix every value of $f$ inside. Nothing like this holds for real differentiable functions of two real variables.

## Why it matters

Cauchy's integral formula is the engine of complex analysis. Differentiating under the integral sign gives formulas for all derivatives, so a function that is complex differentiable once is differentiable infinitely often; expanding $\frac{1}{z - w}$ as a geometric series shows that it is even given by a power series. The same formula gives Cauchy's estimates for the derivatives, and from them Liouville's theorem (a bounded function that is complex differentiable on the whole plane is constant) and the [fundamental theorem of algebra](../fundamental_theorem_of_algebra/); it is also used to prove the residue theorem. Augustin-Louis Cauchy found it while laying the foundations of complex analysis; Karl Weierstrass discovered it independently when he rebuilt the theory from first principles.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Cauchy's integral theorem applied to the difference quotient](proofs/difference_quotient/) | The quotient $\frac{f(z) - f(w)}{z - w}$ has integral $0$ around the circle by Cauchy's integral theorem; what remains is $f(w)$ times the integral of $\frac{1}{z - w}$, which is $2\pi i$ | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (f : ℂ → ℂ) (c w : ℂ) (R : ℝ),
    ContinuousOn f (Metric.closedBall c R) →
    DifferentiableOn ℂ f (Metric.ball c R) →
    w ∈ Metric.ball c R →
    (∮ z in C(c, R), f z / (z - w)) = 2 * Real.pi * Complex.I * f w
```

Read in plain English:

- `∀ (f : ℂ → ℂ) (c w : ℂ) (R : ℝ),` "for every function $f$ from complex numbers to complex numbers, all complex numbers $c$ and $w$, and every real number $R$",
- `ContinuousOn f (Metric.closedBall c R)` "$f$ is continuous on the closed disc $|z - c| \le R$",
- `DifferentiableOn ℂ f (Metric.ball c R)` "$f$ is complex differentiable at every point of the open disc $|z - c| < R$",
- `w ∈ Metric.ball c R` "$w$ is inside the open disc", which also forces $R > 0$,
- `∮ z in C(c, R), f z / (z - w)` is Mathlib's `circleIntegral`: the integral over $\theta$ from $0$ to $2\pi$ of $\frac{f(z)}{z - w}$ at $z = c + R e^{i\theta}$, times $\frac{dz}{d\theta} = i R e^{i\theta}$, exactly the integral around the circle described above,
- `= 2 * Real.pi * Complex.I * f w` "equals $2\pi i \cdot f(w)$". Dividing by $2\pi i$ gives the form in the statement.

The hypotheses are the usual ones for a disc: differentiable inside, continuous up to the boundary. Requiring differentiability on the closed disc, or on an open set containing it, is a special case. Mathlib proves the formula under even weaker hypotheses (differentiable at all but countably many points of the open disc, `Complex.circleIntegral_div_sub_of_differentiable_on_off_countable`); the statement here keeps the textbook version. There is no junk-value issue: the integrand is continuous on the circle, because $w$ is not on it, so the integral is an honest one.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Used by:** [Liouville's theorem](../liouville_theorem/README.md)
- **Wanted (not in the library yet):** Cauchy's integral theorem: the integral of a holomorphic function around a closed curve in a simply connected domain is 0
- **Wanted (not in the library yet):** Cauchy's integral formula for derivatives: f⁽ⁿ⁾(w) = n!/(2πi) ∮ f(z)/(z − w)ⁿ⁺¹ dz
- **Wanted (not in the library yet):** A complex differentiable function on an open disc is given by a convergent power series there
- **Wanted (not in the library yet):** Gauss's mean value theorem: f(c) is the average of f over any circle around c
<!-- END GENERATED: connections -->

## Sources

- [Wikipedia: Cauchy's integral formula](https://en.wikipedia.org/wiki/Cauchy%27s_integral_formula): statement for a disc, the version "holomorphic inside, continuous on the closure", proof sketch, consequences (power series, derivatives, Cauchy's estimate, Liouville's theorem)
- [ProofWiki: Cauchy's Integral Formula](https://proofwiki.org/wiki/Cauchy%27s_Integral_Formula): statement, proof by splitting off $f(z_0)$ and computing $\oint \frac{dz}{z - z_0} = 2\pi i$, history
- [Wikipedia: Cauchy's integral theorem](https://en.wikipedia.org/wiki/Cauchy%27s_integral_theorem): the integral theorem used in the proof, Goursat's version for functions that are only assumed complex differentiable
