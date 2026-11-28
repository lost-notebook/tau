# Wilson's theorem: pairing with inverses proof

[← Back to the theorem](../../)

## Idea

Modulo a prime $p$, each of the numbers $1, 2, \ldots, p - 1$ has an inverse among them: a partner $k'$ with $k k' \equiv 1$. Partners come in pairs, and only $1$ and $p - 1$ are their own partners. So in the product $(p - 1)!$ the numbers $2, \ldots, p - 2$ cancel in pairs to 1, and what is left is $1 \cdot (p - 1) \equiv -1$.

![The numbers 1 to 10 paired with their inverses modulo 11.](../../figures/inverse_pairs.svg)

## Proof

Let $p$ be a prime. For $p = 2$: $(2 - 1)! = 1 \equiv -1 \pmod 2$. ✓ From now on $p \geq 3$, and we compute with remainders modulo $p$.

1. **Inverses.** If $1 \leq k \leq p - 1$, then $p$ does not divide $k$, so $\gcd(k, p) = 1$ and there is a number $k'$ in $1, \ldots, p - 1$ with $k k' \equiv 1 \pmod p$. It is unique, and the inverse of $k'$ is $k$ again (both follow from $k k' \equiv 1$ by multiplying with inverses).
2. **Only $1$ and $p - 1$ are their own inverses.** If $k' = k$, then $k^2 \equiv 1$, so $p$ divides $k^2 - 1 = (k - 1)(k + 1)$. By [Euclid's lemma](../../../euclid_lemma/), $p$ divides $k - 1$ or $k + 1$, so $k \equiv 1$ or $k \equiv -1$, that is, $k = 1$ or $k = p - 1$. Hence each $k$ with $2 \leq k \leq p - 2$ has a partner $k' \neq k$, and $k'$ is also between $2$ and $p - 2$ (if $k'$ were $1$ or $p - 1$, then so would be its inverse $k$).
3. **The middle numbers cancel in pairs.** The numbers $2, 3, \ldots, p - 2$ split into pairs $\{k, k'\}$ with $k k' \equiv 1$. Multiplying all the pairs,
   $$2 \cdot 3 \cdots (p - 2) \equiv 1 \pmod p.$$
4. **Conclusion.** $(p - 1)! = 1 \cdot \bigl(2 \cdots (p - 2)\bigr) \cdot (p - 1) \equiv 1 \cdot 1 \cdot (p - 1) \equiv -1 \pmod p$. ∎

Example, $p = 7$: the pairs are $\{2, 4\}$ ($2 \cdot 4 = 8$) and $\{3, 5\}$ ($3 \cdot 5 = 15$), so $6! = 1 \cdot (2 \cdot 4) \cdot (3 \cdot 5) \cdot 6 \equiv 1 \cdot 1 \cdot 1 \cdot 6 \equiv -1 \pmod 7$. Indeed $720 + 1 = 721 = 7 \cdot 103$.

## How the Lean proof follows it

Lean works with `ZMod p`, the remainders modulo `p`, where `(k : ZMod p)` is the remainder of `k`. Since `p` is prime, `ZMod p` is a field: every nonzero remainder has an inverse `x⁻¹`.

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| Set-up | `rw [← ZMod.intCast_eq_intCast_iff]` turns the congruence into the equation `((p - 1)! : ZMod p) = -1`; the case `p = 2` is checked by computation (`rfl`) | `ZMod.intCast_eq_intCast_iff` |
| 1 | `inv k` is the number in `0, …, p − 1` representing `(k : ZMod p)⁻¹`; `hinv_cast` says its remainder is that inverse; `hne0` shows `k ≢ 0` for `0 < k < p` | `ZMod.natCast_zmod_val`, `ZMod.natCast_eq_zero_iff` |
| 2 | `ne_one_ne_neg_one`: for `2 ≤ k ≤ p − 2`, `k ≢ 1` and `k ≢ −1`; in `hmiddle`, the second bullet turns `inv k = k` into `k · k = 1` and so `k = ±1`, which is excluded; the third bullet shows `inv k` is again between 2 and `p − 2` | `mul_self_eq_one_iff`, `inv_eq_one`, `inv_eq_zero` |
| 3 | `hmiddle`: `Finset.prod_involution`, Mathlib's "pairing" lemma: if `k ↦ inv k` swaps the elements of a set in pairs (fourth bullet: `inv (inv k) = k`), with no fixed points, and each pair multiplies to 1 (first bullet), then the product over the set is 1 | `Finset.prod_involution`, `mul_inv_cancel₀`, `inv_inv` |
| 4 | `hfact` writes `(p − 1)!` as `1 · (∏ over 2 … p − 2) · (p − 1)`; then `hmiddle` and `p ≡ 0` give `1 · 1 · (0 − 1) = −1` | `Finset.prod_Ico_id_eq_factorial`, `Finset.prod_Ico_succ_top`, `Finset.prod_eq_prod_Ico_succ_bot`, `ZMod.natCast_self` |

In Step 2 the Lean proof does not cite Euclid's lemma by name: it uses Mathlib's `mul_self_eq_one_iff`, which holds because `ZMod p` has no zero divisors, the same fact as Euclid's lemma for `p`. Mathlib's own version of the theorem is `ZMod.wilsons_lemma`, proved from the product of all invertible elements of a finite field; the Lean proof here does not use it.

[View the Lean proof](Proof.lean)
