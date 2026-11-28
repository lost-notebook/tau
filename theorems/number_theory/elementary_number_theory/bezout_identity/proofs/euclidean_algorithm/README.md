# Bézout's identity: Euclidean algorithm proof

[← Back to the theorem](../../)

## Idea

**Euclid's algorithm** finds $\gcd(m, n)$ by repeatedly replacing the pair $(m, n)$ with $(n \bmod m,\ m)$, where $n \bmod m$ is the remainder when dividing $n$ by $m$. The gcd never changes, and the numbers shrink until one is 0. Run backwards, each step turns a combination for the smaller pair into a combination for the bigger pair.

## Proof

First for natural numbers $m, n \ge 0$, by strong induction on $m$.

1. **Smallest case: $m = 0$.** Then $\gcd(0, n) = n = 0 \cdot 0 + n \cdot 1$. ✓
2. **Step: $m > 0$.** Divide $n$ by $m$: $n = m q + r$, with quotient $q$ and remainder $r = n \bmod m$, where $0 \le r < m$. Any number dividing $m$ and $n$ also divides $r = n - mq$, and vice versa, so $\gcd(m, n) = \gcd(r, m)$. Since $r < m$, the smaller pair is handled by induction: there are integers $x, y$ with
   $$\gcd(r, m) = r x + m y.$$
3. **Substitute and regroup.** Replace $r$ by $n - m q$:
   $$\gcd(m, n) = (n - m q)\,x + m y = m\,(y - q x) + n\,x.$$
   So $x' = y - q x$ and $y' = x$ work for the pair $(m, n)$. ✓

Then for any integers $a$ and $b$:

4. **Use the sizes.** Apply the natural-number case to $|a|$ and $|b|$. Lean's $\gcd(a, b)$ is defined as $\gcd(|a|, |b|)$. This gives $\gcd(a, b) = |a| x + |b| y$.
5. **Fix the signs.** $|a| = a \cdot \operatorname{sign}(a)$, where $\operatorname{sign}(a)$ is $1$, $0$ or $-1$. So $\gcd(a, b) = a\,(x \operatorname{sign}(a)) + b\,(y \operatorname{sign}(b))$. ✓ ∎

**Worked example** with $\gcd(240, 46)$. Going down:

| Division | Remainder |
|---|---|
| $240 = 5 \cdot 46 + 10$ | 10 |
| $46 = 4 \cdot 10 + 6$ | 6 |
| $10 = 1 \cdot 6 + 4$ | 4 |
| $6 = 1 \cdot 4 + 2$ | 2 |
| $4 = 2 \cdot 2 + 0$ | 0, so the gcd is 2 |

Coming back up, substituting each remainder in turn:
$2 = 6 - 4 = 6 - (10 - 6) = 2 \cdot 6 - 10 = 2\,(46 - 4 \cdot 10) - 10 = 2 \cdot 46 - 9 \cdot 10 = 2 \cdot 46 - 9\,(240 - 5 \cdot 46) = 47 \cdot 46 - 9 \cdot 240.$

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Mathlib lemmas |
|---|---|---|
| Induction | `nat_case`, by `induction m, n using Nat.gcd.induction`: the induction that follows Euclid's algorithm | `Nat.gcd.induction` |
| 1 | `H0` case: `⟨0, 1, by simp⟩` | — |
| 2 | `H1` case: `ih` is the combination for `(n % m, m)`; `Nat.gcd_rec` says `gcd m n = gcd (n % m) m` | `Nat.gcd_rec` |
| 3 | `hmod` proves `n % m = n - m * (n / m)`, then `ring` regroups | `Nat.mod_add_div` |
| 4 | `nat_case a.natAbs b.natAbs`, and `Int.gcd a b` unfolds to the gcd of the sizes | — |
| 5 | `ha`, `hb`: `|a| = a * sign a`, then the `calc` chain | `Int.mul_sign_self` |

Mathlib's own version is `Int.gcd_eq_gcd_ab`.

[View the Lean proof](Proof.lean)
