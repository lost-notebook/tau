# The derivative of xⁿ is nxⁿ⁻¹: induction with the product rule

[← Back to the theorem](../../)

## Idea

Every power is the previous power times $x$: $x^{k+1} = x^k \cdot x$. If we know the derivative of $x^k$, the [product rule](../../../product_rule/) gives the derivative of $x^{k+1}$. Starting from $x^0 = 1$ and climbing one step at a time reaches every $n$.

## Proof

By induction on $n$.

1. **Base case $n = 0$.** $x^0 = 1$ for every $x$, a constant function, so its derivative is $0$. The formula gives $0 \cdot x^{0-1} = 0$ as well (in Lean, $0 - 1$ is $0$ for natural numbers, and $0 \cdot x^0 = 0$).
2. **Induction step: write $x^{k+1}$ as a product.** Suppose the derivative of $x^k$ is $k x^{k-1}$. Write $x^{k+1} = x^k \cdot x$.
3. **The derivative of $x$ is $1$.** The slope $\frac{(x+h) - x}{h}$ is exactly $1$ for every $h \neq 0$.
4. **Apply the product rule.** With $f(x) = x^k$ and $g(x) = x$:
   $$(x^k \cdot x)' = k x^{k-1} \cdot x + x^k \cdot 1.$$
5. **Simplify.** If $k = 0$, this is $0 + 1 = 1 = 1 \cdot x^0$. If $k \ge 1$, then $x^{k-1} \cdot x = x^k$, so it is $k x^k + x^k = (k+1)\, x^k$. Either way it equals $(k+1)\, x^{(k+1)-1}$, the formula for $n = k + 1$. ∎

Example: from $(x^2)' = 2x$ we get $(x^3)' = (x^2 \cdot x)' = 2x \cdot x + x^2 \cdot 1 = 3x^2$.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `zero` case: `hasDerivAt_const x 1`, the constant `1` has derivative `0`; `simpa` matches it with `0 * x ^ (0 - 1)` | `hasDerivAt_const` |
| 2 | `succ k ih` case; `hfun` rewrites `y ^ (k + 1)` as `y ^ k * y` | `induction`, `pow_succ` |
| 3 | `hid : HasDerivAt (fun y => y) 1 x` | `hasDerivAt_id` |
| 4 | `Tau.product_rule.limit_of_difference_quotient _ _ _ _ x ih hid` | [Product rule](../../../product_rule/) |
| 5 | `convert h using 1` reduces to an equation between numbers; `rcases k` splits `k = 0` (`simp`) and `k = m + 1` (`pow_succ`, `ring`) | `convert`, `ring` |

Mathlib's own version is `hasDerivAt_pow`.

[View the Lean proof](Proof.lean)
