# Picard–Lindelöf theorem: proof by Picard iteration and the contraction mapping theorem

[← Back to the theorem](../../)

## Idea

A curve solves $x' = f(t, x)$, $x(t_0) = x_0$ exactly when it solves the **integral equation**
$$x(t) = x_0 + \int_{t_0}^{t} f\bigl(s, x(s)\bigr) \, ds,$$
that is, when it is a fixed point of the **Picard map** $T$ that sends a curve $\gamma$ to the curve $t \mapsto x_0 + \int_{t_0}^t f(s, \gamma(s)) \, ds$. The Lipschitz condition makes $T$ (or one of its iterates) shrink distances between curves, so the [Banach fixed-point theorem](../../../../../topology/general_topology/banach_fixed_point_theorem/) produces the fixed point. Uniqueness among all solutions comes from Grönwall's inequality.

![Left: a solution stays in the box. Right: Picard iterates approaching the solution of x′ = 1 + x².](../../figures/box_and_iterates.svg)

## Proof

Let $I = [t_0 - \varepsilon, t_0 + \varepsilon]$ and $B$ the closed ball of radius $a$ around $x_0$, with $f$ continuous in $t$, $K$-Lipschitz in $x$ and bounded by $L$ on $I \times B$, and $L \varepsilon \le a$.

1. **Set-up.** Continuity in $t$ and the Lipschitz condition in $x$ together make $f$ continuous on $I \times B$: $\|f(t, x) - f(s, y)\| \le K \|x - y\| + \|f(t, y) - f(s, y)\|$. So for a continuous curve $\gamma$ in $B$, $s \mapsto f(s, \gamma(s))$ is continuous and can be integrated.
2. **A complete space of curves.** Let $X$ be the set of curves $\gamma : I \to E$ with $\gamma(t_0) = x_0$ and $\|\gamma(t) - \gamma(s)\| \le L |t - s|$. Every $\gamma \in X$ stays in $B$: $\|\gamma(t) - x_0\| \le L |t - t_0| \le L \varepsilon \le a$. With the distance $d(\gamma, \delta) = \max_{t \in I} \|\gamma(t) - \delta(t)\|$, $X$ is a complete metric space (a uniform limit of curves satisfying these conditions satisfies them too), and it is non-empty (it contains the constant curve $x_0$).
3. **The Picard map.** For $\gamma \in X$ let $T\gamma(t) = x_0 + \int_{t_0}^t f(s, \gamma(s)) \, ds$. Then $T\gamma(t_0) = x_0$ and $\|T\gamma(t) - T\gamma(s)\| \le L |t - s|$, because the integrand has norm at most $L$. So $T$ maps $X$ to itself.
4. **An iterate is a contraction.** By induction on $n$,
   $$\|T^n \gamma(t) - T^n \delta(t)\| \le \frac{(K |t - t_0|)^n}{n!} \, d(\gamma, \delta):$$
   for $n + 1$, the Lipschitz condition gives $\|T^{n+1}\gamma(t) - T^{n+1}\delta(t)\| \le \left| \int_{t_0}^t K \frac{(K |s - t_0|)^n}{n!} d(\gamma, \delta) \, ds \right| = \frac{(K |t - t_0|)^{n+1}}{(n+1)!} d(\gamma, \delta)$. Hence $d(T^n \gamma, T^n \delta) \le \frac{(K\varepsilon)^n}{n!} d(\gamma, \delta)$. Since $\frac{(K\varepsilon)^n}{n!} \to 0$, some $n$ gives a constant $C = \frac{(K\varepsilon)^n}{n!} < 1$: $S = T^n$ is a contraction. (If $K \varepsilon < 1$, already $T$ is; the iterate avoids shrinking the interval.)
5. **The fixed point.** By the Banach fixed-point theorem, $S$ has exactly one fixed point $\alpha \in X$. Then $S(T\alpha) = T^{n+1}\alpha = T(S\alpha) = T\alpha$, so $T\alpha$ is a fixed point of $S$ as well, and by uniqueness $T\alpha = \alpha$.
6. **It solves the problem.** $\alpha = T\alpha$ means $\alpha(t) = x_0 + \int_{t_0}^t f(s, \alpha(s)) \, ds$. So $\alpha(t_0) = x_0$, $\alpha$ stays in $B$ (Step 2), and by the fundamental theorem of calculus (the integrand is continuous by Step 1), $\alpha'(t) = f(t, \alpha(t))$ on $I$.
7. **Uniqueness.** Let $\beta$ be another solution on $I$ with values in $B$ and $\beta(t_0) = x_0$. For $t \ge t_0$, $u(t) = \|\beta(t) - \alpha(t)\|$ satisfies $u(t) \le \int_{t_0}^t \|f(s, \beta(s)) - f(s, \alpha(s))\| \, ds \le K \int_{t_0}^t u(s) \, ds$ and $u(t_0) = 0$. **Grönwall's inequality** then gives $u \le 0 \cdot e^{K(t - t_0)} = 0$. The same argument backwards in time handles $t \le t_0$. So $\beta = \alpha$ on $I$. ∎

For $x' = 1 + x^2$, $x(0) = 0$, starting from $\varphi_0 = 0$: $\varphi_1(t) = \int_0^t 1 \, ds = t$, $\varphi_2(t) = \int_0^t (1 + s^2) \, ds = t + \frac{t^3}{3}$, and so on, as in the figure.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| Set-up | `lift` turns `a`, `K`, `L` into non-negative reals; `hf` packages the hypotheses as Mathlib's `IsPicardLindelof` (with initial radius `0`); joint continuity (Step 1) is `hf.continuousOn_uncurry`, used in Step 6 | `IsPicardLindelof`, `LipschitzOnWith.of_dist_le_mul` |
| 2 | Mathlib's `FunSpace ⟨t₀, ht₀⟩ x₀ 0 L`: the `L`-Lipschitz curves on `I` starting at `x₀`, with the sup distance; Mathlib provides its `MetricSpace`, `CompleteSpace` and `Inhabited` instances, and `compProj_mem_closedBall` (the curves stay in `B`) | `ODE.FunSpace` |
| 3 | `T := FunSpace.next hf hx0`, the Picard map | `ODE.FunSpace.next`, `ODE.picard` |
| 4 | `n`, `C` with `ContractingWith C (T^[n])`; Mathlib proves the $\frac{(K\lvert t - t_0\rvert)^n}{n!}$ bound by induction (`dist_iterate_next_apply_le`) | `ODE.FunSpace.exists_contractingWith_iterate_next` |
| 5 | the library's Banach fixed-point theorem, `Tau.banach_fixed_point_theorem.iteration`, applied to `T^[n]` with constant `C`: a fixed point `α` and uniqueness `huniq`; `hTα : T α = α` by `iterate_succ_apply`/`iterate_succ_apply'` | `Function.iterate_succ_apply'` |
| 6 | `hsol`: the curve `α.compProj` (α extended to all of ℝ by constants) stays in the ball and has the right derivative, by the fundamental theorem of calculus for the Picard integral; `hinit`: it starts at `x₀` | `ODE.hasDerivWithinAt_picard_Icc`, `ODE.FunSpace.next_apply₀` |
| 7 | `key`: a solution is continuous on `I` and has right and left derivatives inside `I`; then Mathlib's Grönwall-based uniqueness on `[t₀, t₀ + ε]` and on `[t₀ - ε, t₀]` | `ODE_solution_unique_of_mem_Icc_right`, `ODE_solution_unique_of_mem_Icc_left`, `Icc_mem_nhdsGE_of_mem` |

The complete space of curves (Step 2), the contraction estimate (Step 4), the fundamental theorem of calculus (Step 6) and Grönwall's inequality (Step 7) are Mathlib building blocks; the fixed point itself comes from the library's own Banach fixed-point theorem. Mathlib's statement of the theorem, `IsPicardLindelof.exists_eq_forall_mem_Icc_hasDerivWithinAt`, uses Mathlib's `ContractingWith` fixed point instead; it is not used here.

[View the Lean proof](Proof.lean)
