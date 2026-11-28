# Intermediate value theorem: least upper bound proof

[← Back to the theorem](../../)

## Idea

Look at the set $S$ of points of $[a, b]$ where $f$ is at most $y$, and let $c$ be its **least upper bound**: the smallest number that is $\ge$ every point of $S$. Near $c$, continuity keeps $f$ close to $f(c)$. If $f(c)$ were above $y$, there would be no points of $S$ just to the left of $c$; if it were below $y$, there would be points of $S$ just to the right. Neither is possible, so $f(c) = y$.

![The set S where f ≤ y, in blue, and its least upper bound c, where f(c) = y.](../../figures/supremum.svg)

## Proof

Let $a \le b$ and $f$ be continuous on $[a, b]$.

**Two words.** An **upper bound** of a set $S$ of real numbers is a number $\ge$ every element of $S$. The **completeness** of the real numbers says: a nonempty set with an upper bound has a **least upper bound**, $\sup S$. Two facts about $c = \sup S$ are used below: every element of $S$ is $\le c$; and for every $\delta > 0$ there is an element of $S$ bigger than $c - \delta$ (otherwise $c - \delta$ would be a smaller upper bound).

**Continuity at $c$**, written out: for every $\varepsilon > 0$ there is a $\delta > 0$ such that every $x$ in $[a, b]$ with $|x - c| < \delta$ has $|f(x) - f(c)| < \varepsilon$.

First assume $f(a) \le y \le f(b)$.

1. **The set.** Let $S = \{\, x \in [a, b] : f(x) \le y \,\}$. It contains $a$, because $f(a) \le y$, and $b$ is an upper bound.
2. **Its least upper bound.** By completeness $c = \sup S$ exists. Since $a \in S$, $a \le c$; since $b$ is an upper bound, $c \le b$. So $c$ is in $[a, b]$, and $f$ is continuous there.
3. **$f(c) \le y$.** Suppose instead $f(c) > y$. Take $\varepsilon = f(c) - y$ and its $\delta$. Some $x \in S$ has $c - \delta < x \le c$. Then $|x - c| < \delta$, so $f(x) > f(c) - \varepsilon = y$. But $x \in S$ means $f(x) \le y$. Contradiction.
4. **$y \le f(c)$.** Suppose instead $f(c) < y$. Then $c \ne b$, because $f(b) \ge y$; so $c < b$. Take $\varepsilon = y - f(c)$ and its $\delta$, and the point $x = \min(b, c + \frac{\delta}{2})$. It lies in $[a, b]$, it is bigger than $c$, and $|x - c| \le \frac{\delta}{2} < \delta$. So $f(x) < f(c) + \varepsilon = y$, which puts $x$ in $S$. But $x > c$ and $c$ is an upper bound of $S$. Contradiction.
5. **The other order.** If instead $f(b) \le y \le f(a)$, apply Steps 1–4 to the function $-f$ and the value $-y$: $-f$ is continuous and $-f(a) \le -y \le -f(b)$. This gives $c$ with $-f(c) = -y$, that is $f(c) = y$. ∎

Example: $f(x) = x^2$ on $[1, 2]$ with $y = 2$. Then $S = [1, \sqrt 2]$ and $c = \sqrt 2$.

## How the Lean proof follows it

The increasing case (Steps 1–4) is the lemma `exists_eq_of_le_of_le`; the main theorem `supremum` splits the two orders.

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `S := {x \| x ∈ Set.Icc a b ∧ f x ≤ y}`; `haS : a ∈ S`; `hSbdd`: `b` is an upper bound | `BddAbove` |
| 2 | `c := sSup S`; `hac`, `hcb` give `c ∈ [a, b]`; `hcont` is continuity at `c` with `ε` and `δ` | `sSup`, `le_csSup`, `csSup_le`, `Metric.continuousWithinAt_iff` |
| 3 | `exists_lt_of_lt_csSup` gives `x ∈ S` with `c - δ < x`; `le_csSup` gives `x ≤ c`; then `linarith` finds the contradiction | `exists_lt_of_lt_csSup`, `Real.dist_eq`, `abs_lt` |
| 4 | `hcb'`: `c < b`; `x := min b (c + δ / 2)`; `hxS : x ∈ S`; `le_csSup` gives `x ≤ c`, contradicting `c < x` | `lt_min`, `min_le_left`, `le_csSup` |
| 5 | apply the lemma to `fun x => -f x` and `-y` | `ContinuousOn.neg` |

Lean's `sSup` is the least upper bound; on the real numbers Mathlib proves the completeness facts `le_csSup`, `csSup_le` and `exists_lt_of_lt_csSup` for nonempty sets that are bounded above. Mathlib's own version of the whole theorem is `intermediate_value_Icc`, proved with connectedness.

[View the Lean proof](Proof.lean)
