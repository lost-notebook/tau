# Basel problem: Cauchy's proof with cotangent bounds

[← Back to the theorem](../../)

> **Proof style: `mathlib`.** The human proof below is Cauchy's elementary proof. The Lean proof does **not** follow it: it uses Mathlib's theorem `hasSum_zeta_two`, which Mathlib proves with Fourier series of Bernoulli polynomials (a different method; see the end of this page), and only shifts the index by one to match the statement. Formalizing Cauchy's proof would need de Moivre's formula expanded with binomial coefficients, the relation between the roots and the coefficients of a polynomial, and the squeeze, which is a long project; so this entry is a verified link to Mathlib's result.

## Idea

For $0 < x < \frac{\pi}{2}$, the number $\frac{1}{x^2}$ lies between $\cot^2 x$ and $\cot^2 x + 1$. Apply this to the $m$ angles $x_k = \frac{k\pi}{2m+1}$, $k = 1, \ldots, m$, and add up. The sum of the $\cot^2 x_k$ can be computed exactly with algebra, and the sum of the $\frac{1}{x_k^2}$ is $\frac{(2m+1)^2}{\pi^2}$ times the partial sum $1 + \frac{1}{4} + \cdots + \frac{1}{m^2}$. This traps the partial sum between two explicit numbers, and both tend to $\frac{\pi^2}{6}$.

![The partial sums of 1/k², squeezed between the two bounds of Step 5.](../../figures/squeeze.svg)

## Proof

Write $\cot x = \frac{\cos x}{\sin x}$ and $\csc x = \frac{1}{\sin x}$. Fix a whole number $m \ge 1$ and let $n = 2m + 1$.

1. **An inequality.** For $0 < x < \frac{\pi}{2}$ we have $\sin x < x < \tan x$ (compare, in the unit circle, the height of a point, the length of the arc to it, and the height of the tangent line above it). Taking reciprocals and squaring:
   $$\cot^2 x < \frac{1}{x^2} < \csc^2 x = 1 + \cot^2 x.$$
2. **A formula for $\sin(nx)$.** By de Moivre's formula, $\cos(nx) + i \sin(nx) = (\cos x + i \sin x)^n$. Divide by $\sin^n x$ to get $(\cot x + i)^n$, and expand with the [binomial theorem](../../../../../combinatorics/enumerative_combinatorics/binomial_theorem/). The imaginary part gives
   $$\frac{\sin(nx)}{\sin^n x} = \binom{n}{1} \cot^{n-1} x - \binom{n}{3} \cot^{n-3} x + \binom{n}{5} \cot^{n-5} x - \cdots.$$
3. **Roots of a polynomial.** For $x_k = \frac{k\pi}{n}$ with $k = 1, \ldots, m$, we have $\sin(n x_k) = \sin(k\pi) = 0$, while $\sin x_k \ne 0$. Since $n - 1 = 2m$, every power of $\cot x_k$ on the right is even, so $t_k = \cot^2 x_k$ is a root of
   $$P(t) = \binom{n}{1} t^m - \binom{n}{3} t^{m-1} + \binom{n}{5} t^{m-2} - \cdots.$$
   The angles $x_k$ lie in $(0, \frac{\pi}{2})$, where $\cot^2$ is decreasing, so the $m$ numbers $t_k$ are different. A polynomial of degree $m$ has at most $m$ roots, so these are all of them.
4. **Their sum.** For a polynomial $c_m t^m + c_{m-1} t^{m-1} + \cdots$ with roots $t_1, \ldots, t_m$, the sum of the roots is $-\frac{c_{m-1}}{c_m}$ (multiply out $c_m (t - t_1) \cdots (t - t_m)$). Here
   $$\sum_{k=1}^{m} \cot^2 x_k = \frac{\binom{n}{3}}{\binom{n}{1}} = \frac{(2m+1)(2m)(2m-1)/6}{2m+1} = \frac{m(2m-1)}{3}.$$
   Check with $m = 1$: $\cot^2 \frac{\pi}{3} = \frac{1}{3}$, and $\frac{1 \cdot 1}{3} = \frac{1}{3}$.
5. **Add up the inequalities.** Apply Step 1 to each $x_k$, using $\frac{1}{x_k^2} = \frac{n^2}{\pi^2} \cdot \frac{1}{k^2}$, and add for $k = 1, \ldots, m$:
   $$\frac{m(2m-1)}{3} < \frac{(2m+1)^2}{\pi^2} \sum_{k=1}^{m} \frac{1}{k^2} < \frac{m(2m-1)}{3} + m = \frac{2m(m+1)}{3}.$$
   Multiply by $\frac{\pi^2}{(2m+1)^2}$:
   $$\frac{\pi^2}{6} \cdot \frac{2m(2m-1)}{(2m+1)^2} < \sum_{k=1}^{m} \frac{1}{k^2} < \frac{\pi^2}{6} \cdot \frac{4m(m+1)}{(2m+1)^2}.$$
6. **Squeeze.** Both fractions $\frac{2m(2m-1)}{(2m+1)^2} = \frac{4m^2 - 2m}{4m^2 + 4m + 1}$ and $\frac{4m(m+1)}{(2m+1)^2} = \frac{4m^2 + 4m}{4m^2 + 4m + 1}$ tend to 1 as $m$ grows. So the partial sums, trapped between the two bounds, tend to $\frac{\pi^2}{6}$. ∎

For $m = 10$ the bounds are $1.417\ldots$ and $1.641\ldots$, and the partial sum $1.5497\ldots$ lies between them.

## How the Lean proof follows it

| Part | In `Proof.lean` | Main Lean tools |
|---|---|---|
| The theorem itself | `h`: Mathlib's `hasSum_zeta_two`, the sum of $\frac{1}{n^2}$ over all natural numbers $n \ge 0$ is $\frac{\pi^2}{6}$ (in Lean the $n = 0$ term is $\frac{1}{0} = 0$) | `hasSum_zeta_two` |
| Shift the index | `hshift`: dropping the first term, the terms $\frac{1}{(n+1)^2}$ have sum $\frac{\pi^2}{6} - 0$; `simpa` cleans up | `hasSum_nat_add_iff'` |

None of Steps 1–6 appears in the Lean code. Mathlib's proof works with **Fourier series**: it writes the Bernoulli polynomial $B_2(x) = x^2 - x + \frac{1}{6}$ on $[0, 1]$ as a sum of cosines, $B_2(x) = \frac{1}{\pi^2} \sum_{n \ge 1} \frac{\cos(2\pi n x)}{n^2}$, and puts $x = 0$, which gives $\frac{1}{6} = \frac{1}{\pi^2} \sum \frac{1}{n^2}$. The same method gives all the sums $\sum \frac{1}{n^{2k}}$ (`hasSum_zeta_nat`).

[View the Lean proof](Proof.lean)
