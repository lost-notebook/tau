# First isomorphism theorem for groups: induced map proof

[← Back to the theorem](../../)

## Idea

Two elements $x, y$ have the same value $\varphi(x) = \varphi(y)$ exactly when $x^{-1} y$ is in the kernel $K$, that is, exactly when they lie in the same coset of $K$. So "the value of $\varphi$" is really a function of the coset, $\psi(xK) = \varphi(x)$, and it takes different values on different cosets. Its values are the values of $\varphi$. A homomorphism that is one-to-one and onto is an isomorphism.

![The cosets of the kernel of x ↦ 3x on the 12-hour clock go one to one to the values 0, 3, 6, 9.](../../figures/induced_map.svg)

## Proof

Let $\varphi : G \to H$ be a homomorphism with kernel $K$. Recall that $\varphi(1) = 1$ and $\varphi(x^{-1}) = \varphi(x)^{-1}$, and that two cosets are equal, $xK = yK$, exactly when $x^{-1} y \in K$.

1. **Define $\psi(xK) = \varphi(x)$; it is well defined and a homomorphism.** A coset has many names: $xK = yK$ for many different $x, y$. If $xK = yK$, then $x^{-1} y \in K$, so
   $$\varphi(x)^{-1} \varphi(y) = \varphi(x^{-1} y) = 1, \quad \text{that is,} \quad \varphi(x) = \varphi(y).$$
   So the value does not depend on the name of the coset. It respects products: $\psi(xK \cdot yK) = \psi(xyK) = \varphi(xy) = \varphi(x) \varphi(y)$.
2. **$\psi$ is one-to-one.** If $\psi(xK) = \psi(yK)$, then $\varphi(x) = \varphi(y)$, so $\varphi(x^{-1} y) = \varphi(x)^{-1} \varphi(y) = 1$. Hence $x^{-1} y \in K$, and $xK = yK$.
3. **The values of $\psi$ are exactly the image of $\varphi$.** Every value $\psi(xK) = \varphi(x)$ is in $\operatorname{im} \varphi$, and every element $\varphi(x)$ of $\operatorname{im} \varphi$ is the value of $\psi$ at $xK$. So $\psi$ maps $G/K$ onto $\operatorname{im}\varphi$.
4. **Conclusion.** $\psi : G/K \to \operatorname{im}\varphi$ is a homomorphism that is one-to-one and onto, so it is a group isomorphism (its inverse map automatically respects products too). ∎

Example: for $\varphi(x) = 3x$ on the 12-hour clock, $\psi$ sends $\{0, 4, 8\} \mapsto 0$, $\{1, 5, 9\} \mapsto 3$, $\{2, 6, 10\} \mapsto 6$, $\{3, 7, 11\} \mapsto 9$. Adding cosets matches adding values: $(1 + K) + (2 + K) = 3 + K$, and $3 + 6 = 9$.

## How the Lean proof follows it

Mathlib writes the coset $xK$ as `(x : G ⧸ φ.ker)`.

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `ψ := QuotientGroup.lift φ.ker φ _`: Mathlib's construction of a homomorphism out of a quotient, which needs exactly the fact used in Step 1, that every element of the kernel goes to 1 (here `fun _ hg => hg`, since the subgroup *is* the kernel). `hψ` records $\psi(xK) = \varphi(x)$ | `QuotientGroup.lift`, `QuotientGroup.lift_mk` |
| 2 | `hinj`: write both cosets as `x`, `y` (`QuotientGroup.induction_on`); `QuotientGroup.eq` reduces `xK = yK` to `x⁻¹ * y ∈ φ.ker`, which is `φ x⁻¹ * φ y = 1`, true because `φ x = φ y` | `QuotientGroup.eq`, `MonoidHom.mem_ker`, `map_mul`, `map_inv`, `inv_mul_cancel` |
| 3 | `ψ'` is `ψ` with its values regarded as elements of `φ.range` (`codRestrict`; each value `φ x` is in the range, witnessed by `x`); `hinj'` carries Step 2 over; `hsurj'`: a value `φ x` is reached at the coset of `x` | `MonoidHom.codRestrict`, `Subtype.ext` |
| 4 | `MulEquiv.ofBijective ψ' ⟨hinj', hsurj'⟩` | `MulEquiv.ofBijective` |

In Step 1, the computation that shows the value does not depend on the name of the coset happens inside Mathlib's `QuotientGroup.lift`; the Lean proof supplies its hypothesis. Mathlib also has the whole theorem as `QuotientGroup.quotientKerEquivRange`, which the proof does not use.

[View the Lean proof](Proof.lean)
