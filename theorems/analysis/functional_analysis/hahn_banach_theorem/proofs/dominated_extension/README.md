# Hahn–Banach theorem: proof with dominated extensions and Zorn's lemma

[← Back to the theorem](../../)

> **Proof style: `mathlib`.** The human proof below is the standard one. The Lean proof carries out Steps 1 and 5 itself, and takes Steps 2–4 (the extension of a functional dominated by a seminorm) from Mathlib's `Module.Dual.exists_extension_of_le_seminorm`. Mathlib proves that result in the same way: the real case from `exists_extension_of_le_sublinear` (through the M. Riesz extension theorem, whose proof is the one-step extension and Zorn's lemma), and the complex case through real parts.

## Idea

Replace the condition "$\|g\| \le \|f\|$" by a pointwise one: $|g(x)| \le N(x)$, where $N(x) = \|f\| \, \|x\|$. Over $\mathbb{R}$, a functional dominated by $N$ on a subspace can always be pushed **one more dimension** while staying dominated; the right value on the new direction is squeezed between a supremum and an infimum. **Zorn's lemma** then gives an extension that cannot be pushed further, so it is defined everywhere. The complex case follows by working with real parts.

![Norm-preserving extensions of f(x, 0) = x for the norm |x| + |y|.](../../figures/extensions.svg)

## Proof

Let $f : M \to \mathbb{K}$ be bounded and linear on a subspace $M$ of $E$.

1. **A dominating function.** Let $N(x) = \|f\| \, \|x\|$ for $x \in E$. Then $N(x + y) \le N(x) + N(y)$ and $N(t x) = |t| \, N(x)$ (a **seminorm**), and $|f(x)| \le N(x)$ for $x \in M$, by the definition of $\|f\|$.
2. **One more dimension (real scalars).** Let $h$ be real-linear on a subspace $L$ with $h \le N$ on $L$, and $v \notin L$. Any extension to $L + \mathbb{R} v$ has the form $H(m + r v) = h(m) + r b$ for a number $b$. For $m, n \in L$,
   $$h(m) - h(n) = h(m - n) \le N(m - n) \le N(m + v) + N(-n - v),$$
   so $-N(-n - v) - h(n) \le N(m + v) - h(m)$. Hence the supremum $\alpha$ of the left side over $n$ is at most the infimum $\beta$ of the right side over $m$; choose $b$ with $\alpha \le b \le \beta$. For $r > 0$, $b \le \beta$ applied to $m / r$ gives $h(m) + r b \le N(m + r v)$ after multiplying by $r$; for $r < 0$ the same follows from $\alpha \le b$, and for $r = 0$ it is the hypothesis $h \le N$. So $H \le N$ on $L + \mathbb{R} v$.
3. **Zorn's lemma (real scalars).** Consider all real-linear extensions of $h_0$ (a real functional dominated by $N$ on $M$) that are still dominated by $N$, ordered by "is extended by". A chain of them has an upper bound: the functional defined on the union of their domains. By Zorn's lemma there is a maximal one, $H$. If $H$ were not defined on all of $E$, Step 2 would extend it further, contradicting maximality. So $H : E \to \mathbb{R}$ is linear with $H \le N$, and also $-H(x) = H(-x) \le N(-x) = N(x)$, so $|H| \le N$.
4. **Complex scalars.** If $\mathbb{K} = \mathbb{C}$, apply Step 3 to the real part $u = \operatorname{Re} f$, which is real-linear with $u \le |f| \le N$ on $M$, to get $U : E \to \mathbb{R}$ with $U \le N$. Put $g(x) = U(x) - i \, U(i x)$. Then $g$ is complex-linear, and $g = f$ on $M$, since a complex functional is determined by its real part in this way. To bound it, write $g(x) = |g(x)| e^{i\theta}$; then $|g(x)| = g(e^{-i\theta} x)$ is real, so it equals its real part $U(e^{-i\theta} x) \le N(e^{-i\theta} x) = N(x)$. If $\mathbb{K} = \mathbb{R}$, take $g = H$ from Step 3 with $h_0 = f$.
5. **The norm.** Now $|g(x)| \le \|f\| \, \|x\|$ for all $x \in E$, so $g$ is bounded, hence continuous, with $\|g\| \le \|f\|$. Conversely, $g$ agrees with $f$ on $M$, so $|f(x)| = |g(x)| \le \|g\| \, \|x\|$ for $x \in M$, and $\|f\| \le \|g\|$. Hence $\|g\| = \|f\|$. ∎

In the figure's example, Step 2 is a single step: $L = M$ is the $x$-axis, $v = (0, 1)$, $N(x, y) = |x| + |y|$, and the condition $\alpha \le b \le \beta$ works out to $-1 \le b \le 1$: these are the extensions $g(x, y) = x + b y$ of the figure.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `N := ‖f‖₊ • normSeminorm 𝕜 E`, the seminorm $\|f\| \, \|x\|$; `hNx`: its value; `hfN`: $\lvert f(x) \rvert \le N(x)$ on the subspace | `normSeminorm`, `ContinuousLinearMap.le_opNorm` |
| 2–4 | Mathlib's dominated extension theorem gives a linear `g : Module.Dual 𝕜 E` with `g x = f x` on `p` and `‖g x‖ ≤ N x`. Mathlib proves the real case (`Module.Dual.exists_extension_of_le_seminorm_real`) from `exists_extension_of_le_sublinear`, which uses the M. Riesz extension theorem (`riesz_extension`: one-step extension and `zorn_le_nonempty₀`), and the complex case with `extendRCLike`, the construction $g(x) = U(x) - i\,U(ix)$ | `Module.Dual.exists_extension_of_le_seminorm` |
| 5 | `hbound`; `g.mkContinuous ‖f‖ hbound` is `g` as a continuous map; `≤` from `mkContinuous_norm_le`, `≥` from `opNorm_le_bound` applied to `f` | `LinearMap.mkContinuous`, `LinearMap.mkContinuous_norm_le`, `ContinuousLinearMap.opNorm_le_bound` |

Mathlib's statement of the theorem itself is `exists_extension_norm_eq`, proved in the same way; it is not used here.

[View the Lean proof](Proof.lean)
