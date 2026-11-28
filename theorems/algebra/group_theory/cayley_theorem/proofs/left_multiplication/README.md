# Cayley's theorem: left multiplication proof

[← Back to the theorem](../../)

## Idea

Let every element $g$ act on the group by multiplying from the left: $\lambda_g(x) = g x$. Each $\lambda_g$ is a permutation of $G$, because multiplying by $g^{-1}$ undoes it. Doing $\lambda_h$ and then $\lambda_g$ is the same as $\lambda_{g h}$, and $\lambda_g$ remembers $g$ as the image of $1$. So $g \mapsto \lambda_g$ copies $G$ faithfully into the permutations of $G$.

![For each g in the 4-hour clock, the permutation x ↦ g + x.](../../figures/left_multiplication.svg)

## Proof

Let $G$ be a group with neutral element $1$.

1. **Each $\lambda_g$ is a permutation.** Fix $g$ and define $\lambda_g(x) = g x$. The map $x \mapsto g^{-1} x$ undoes it in both orders:
   $$g^{-1}(g x) = x \quad \text{and} \quad g(g^{-1} x) = x.$$
   A map with a two-sided inverse is a bijection, so $\lambda_g \in \operatorname{Sym}(G)$.
2. **$g \mapsto \lambda_g$ is a homomorphism.** For all $g, h, x$, associativity gives
   $$\lambda_{g h}(x) = (g h) x = g (h x) = \lambda_g(\lambda_h(x)),$$
   so $\lambda_{g h} = \lambda_g \circ \lambda_h$, the product of $\lambda_g$ and $\lambda_h$ in $\operatorname{Sym}(G)$. Also $\lambda_1(x) = 1 x = x$, so $\lambda_1$ is the identity permutation.
3. **It is injective.** If $\lambda_g = \lambda_h$, apply both to $1$: $g = g \cdot 1 = \lambda_g(1) = \lambda_h(1) = h \cdot 1 = h$.

So $g \mapsto \lambda_g$ is an injective homomorphism $G \to \operatorname{Sym}(G)$, and $G$ is isomorphic to its image $\{\lambda_g : g \in G\}$, a subgroup of $\operatorname{Sym}(G)$. ∎

Example, the 4-hour clock (written with $+$): $\lambda_1$ is $0 \to 1 \to 2 \to 3 \to 0$, and $\lambda_1 \circ \lambda_1$ moves every hour two steps, which is $\lambda_2 = \lambda_{1 + 1}$. Applying the permutations to $0$ gives back the elements: $\lambda_g(0) = g$.

## How the Lean proof follows it

In Mathlib, `Equiv.Perm G` is $\operatorname{Sym}(G)$, and its product `σ * τ` is "first `τ`, then `σ`", like $\lambda_g \circ \lambda_h$.

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `leftMul g : Equiv.Perm G`, with `toFun x := g * x`, `invFun x := g⁻¹ * x`, and the two "undoes" equations proved by `simp` | `Equiv.Perm`, `inv_mul_cancel_left`, `mul_inv_cancel_left` |
| 2 | `f : G →* Equiv.Perm G` built from `leftMul`; `map_one'` is $\lambda_1 = \text{id}$ and `map_mul'` is $\lambda_{gh} = \lambda_g \circ \lambda_h$, both checked point by point (`ext x`) with `mul_assoc` | `MonoidHom`, `mul_assoc`, `one_mul` |
| 3 | `intro g h hgh`; `h1 : f g 1 = f h 1`; `simp` turns it into `g * 1 = h * 1`, that is `g = h` | `mul_one` |

Mathlib has the same construction in general form, `MulAction.toPermHom G G` (every group action gives a homomorphism into permutations), with the permutations `Equiv.mulLeft g`. The Lean proof here builds the map by hand instead.

[View the Lean proof](Proof.lean)
