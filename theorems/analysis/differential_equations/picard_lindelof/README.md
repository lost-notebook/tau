# Picard–Lindelöf theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [6 · Graduate](../../../../levels/level-6.md) · **Areas:** [Differential equations](../../../../categories/differential_equations.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

If the right-hand side of a differential equation is continuous in time and Lipschitz in the unknown, the initial value problem has exactly one solution for a short time:

$$
x'(t) = f\bigl(t, x(t)\bigr), \quad x(t_0) = x_0 \qquad \text{has a unique solution on } [t_0 - \varepsilon, t_0 + \varepsilon],
$$

provided $\|f(t, x) - f(t, y)\| \le K \|x - y\|$ and $\|f(t, x)\| \le L$ for $|t - t_0| \le \varepsilon$ and $x, y$ within distance $a$ of $x_0$, with $L \varepsilon \le a$.

## What it means

An **ordinary differential equation** $x' = f(t, x)$ prescribes the velocity of a moving point $x(t)$ (a number, or a vector in $\mathbb{R}^n$) as a function of time and position. An **initial value problem** also fixes the starting point $x(t_0) = x_0$. A **solution** is a differentiable curve $x(t)$ with $x(t_0) = x_0$ and $x'(t) = f(t, x(t))$ at every time considered.

The condition $\|f(t, x) - f(t, y)\| \le K \|x - y\|$ (**Lipschitz in $x$**) says that nearby positions get nearby velocities, at a controlled rate $K$. The bound $\|f\| \le L$ limits the speed, so in time $\varepsilon$ the point moves at most $L \varepsilon \le a$: it cannot leave the ball where the hypotheses hold (left half of the figure).

**Examples.**

- $x' = x$, $x(0) = 1$: here $f(t, x) = x$ is Lipschitz with $K = 1$, and the unique solution is $x(t) = e^t$.
- $x' = 1 + x^2$, $x(0) = 0$: the solution is $x(t) = \tan t$, which blows up at $t = \pm\frac{\pi}{2}$. So solutions exist only for a limited time in general, which is why the theorem is local. The right half of the figure shows the Picard iterates $\varphi_1 = t$, $\varphi_2 = t + \frac{t^3}{3}$, $\varphi_3 = t + \frac{t^3}{3} + \frac{2t^5}{15} + \frac{t^7}{63}$ approaching $\tan t$: they are the beginning of its Taylor series.
- $x' = 3 x^{2/3}$, $x(0) = 0$ has the two solutions $x(t) = 0$ and $x(t) = t^3$ (check: $(t^3)' = 3t^2 = 3 (t^3)^{2/3}$). The function $x \mapsto 3 x^{2/3}$ is continuous but not Lipschitz near $0$ (its slope is unbounded there), so uniqueness fails without the Lipschitz condition.

![Left: the box |t − t₀| ≤ ε, ‖x − x₀‖ ≤ a, with the cone of slopes ±L inside it and a solution in the cone. Right: Picard iterates for x′ = 1 + x² approaching tan t.](figures/box_and_iterates.svg)

## Why it matters

The theorem is the foundation of the theory of ordinary differential equations: it guarantees that the equations of mechanics, population models or electrical circuits determine the future (and past) from the present state, at least for a while. It is the starting point for flows of vector fields in geometry and for the study of how solutions depend on the initial data. It is named after Émile Picard, after whom the iteration in the proof is named, and Ernst Lindelöf, who in 1894 published a generalization of Picard's method of successive approximations; it is also called the Cauchy–Lipschitz theorem, after Augustin-Louis Cauchy and Rudolf Lipschitz.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Picard iteration](proofs/picard_iteration/) | Turn the problem into the fixed-point equation $x = T x$ with $T x(t) = x_0 + \int_{t_0}^t f(s, x(s)) \, ds$; some iterate $T^n$ is a contraction of a complete space of curves, so the library's Banach fixed-point theorem gives the solution; Grönwall's inequality gives uniqueness | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f : ℝ → E → E) (t₀ : ℝ) (x₀ : E) (ε a L K : ℝ),
    0 < ε → 0 ≤ a → 0 ≤ K →
    (∀ t ∈ Icc (t₀ - ε) (t₀ + ε), ∀ x ∈ closedBall x₀ a, ∀ y ∈ closedBall x₀ a,
      ‖f t x - f t y‖ ≤ K * ‖x - y‖) →
    (∀ x ∈ closedBall x₀ a, ContinuousOn (fun t => f t x) (Icc (t₀ - ε) (t₀ + ε))) →
    (∀ t ∈ Icc (t₀ - ε) (t₀ + ε), ∀ x ∈ closedBall x₀ a, ‖f t x‖ ≤ L) →
    L * ε ≤ a →
    ∃ α : ℝ → E, α t₀ = x₀ ∧
      (∀ t ∈ Icc (t₀ - ε) (t₀ + ε), α t ∈ closedBall x₀ a ∧
        HasDerivWithinAt α (f t (α t)) (Icc (t₀ - ε) (t₀ + ε)) t) ∧
      ∀ β : ℝ → E, β t₀ = x₀ →
        (∀ t ∈ Icc (t₀ - ε) (t₀ + ε), β t ∈ closedBall x₀ a ∧
          HasDerivWithinAt β (f t (β t)) (Icc (t₀ - ε) (t₀ + ε)) t) →
        ∀ t ∈ Icc (t₀ - ε) (t₀ + ε), β t = α t
```

Read in plain English:

- `∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]` "for every Banach space $E$" (a complete normed real vector space; $\mathbb{R}^n$ is the main example),
- `(f : ℝ → E → E) (t₀ : ℝ) (x₀ : E) (ε a L K : ℝ),` "every vector field $f(t, x)$, initial time $t_0$, initial point $x_0$, and real numbers $\varepsilon, a, L, K$",
- `0 < ε → 0 ≤ a → 0 ≤ K →` "with $\varepsilon > 0$, $a \ge 0$, $K \ge 0$",
- the first hypothesis: "for $t \in I = [t_0 - \varepsilon, t_0 + \varepsilon]$ and $x, y$ in the closed ball $B$ of radius $a$ around $x_0$, $\|f(t, x) - f(t, y)\| \le K \|x - y\|$" (Lipschitz in $x$),
- the second: "for each $x \in B$, $t \mapsto f(t, x)$ is continuous on $I$",
- the third: "$\|f(t, x)\| \le L$ on $I \times B$", and `L * ε ≤ a`,
- `∃ α : ℝ → E, α t₀ = x₀ ∧ …` "there is a curve $\alpha$ starting at $x_0$ which, at every $t \in I$, lies in $B$ and has derivative $f(t, \alpha(t))$" (`HasDerivWithinAt … (Icc …) t` is the derivative within $I$, one-sided at the two endpoints),
- `∀ β : ℝ → E, β t₀ = x₀ → … → ∀ t ∈ Icc …, β t = α t` "and any curve $\beta$ with the same properties equals $\alpha$ on $I$".

**Comparison with the textbook.** Textbooks often take $f$ continuous on a box $|t - t_0| \le T$, $\|x - x_0\| \le a$, with bound $M$, and get a solution on $|t - t_0| \le \min\left(T, \frac{a}{M}\right)$. Here $\varepsilon$ is that time already, through the condition $L \varepsilon \le a$. Continuity in $t$ together with the Lipschitz condition in $x$ gives continuity in both variables, so nothing is lost. Uniqueness is stated among solutions that stay in the ball $B$; a solution starting at $x_0$ cannot leave $B$ in time $\varepsilon$ anyway, because its speed is at most $L$ while it is inside, but that extra argument is listed under "wanted" and not part of the statement.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Builds on:** [Banach fixed-point theorem](../../../topology/general_topology/banach_fixed_point_theorem/README.md)
- **Wanted (not in the library yet):** Peano existence theorem: if f is only continuous, the initial value problem has a solution (not necessarily unique)
- **Wanted (not in the library yet):** Grönwall's inequality: if u(t) ≤ C + K ∫ u, then u(t) ≤ C e^{K(t − t₀)}
- **Wanted (not in the library yet):** A solution of x′ = f(t, x) with |f| ≤ L stays within distance L|t − t₀| of x₀
- **Wanted (not in the library yet):** Existence of a unique maximal solution of an initial value problem with a locally Lipschitz vector field
<!-- END GENERATED: connections -->

## Sources

- [Wikipedia: Picard–Lindelöf theorem](https://en.wikipedia.org/wiki/Picard%E2%80%93Lindel%C3%B6f_theorem): statement, the proof with the Banach fixed-point theorem and an iterate that contracts, the iterates for $y' = 1 + y^2$, the non-uniqueness example, names and history
- [ProofWiki: Picard's Existence Theorem](https://proofwiki.org/wiki/Picard%27s_Existence_Theorem): statement on a rectangle with $M h \le k$, successive approximations, uniqueness, other names
