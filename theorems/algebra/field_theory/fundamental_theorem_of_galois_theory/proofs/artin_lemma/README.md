# Fundamental theorem of Galois theory: proof with Artin's lemma

[← Back to the theorem](../../)

> **Proof style: `mathlib`.** The human proof below is the standard one. The Lean proof applies Mathlib's Galois correspondence (in `Mathlib/FieldTheory/Galois/Basic.lean`) for Steps 1–3 and 6, and assembles Steps 4 and 5 from Mathlib's lemmas. Mathlib proves those lemmas along the lines of Steps 1–3; the table at the end says where it differs.

## Idea

Inverse maps between two finite sets can be found by **comparing sizes**. Artin's lemma says that a finite group $H$ of automorphisms of $E$ fixes a field $E^H$ with $[E : E^H] = |H|$: the group and the field it fixes have the "same size". For a Galois extension, $|\mathrm{Gal}(E/K)| = [E : K]$ as well. Since $H \subseteq \mathrm{Gal}(E/E^H)$ and $K \subseteq E^{\mathrm{Gal}(E/K)}$, equal sizes force equality, and the two maps are inverse to each other.

![The correspondence for Q(√2, √3) over Q: five fields on the left, five subgroups on the right.](../../figures/galois_correspondence.svg)

## Proof

Let $E / F$ be a finite Galois extension with group $G = \mathrm{Gal}(E/F)$. Two facts are used throughout: for $K \subseteq L$ the **tower law** $[E : K] = [E : L]\,[L : K]$, and an obvious inclusion: every element of $K$ is fixed by $\mathrm{Gal}(E/K)$, and every element of $H$ fixes $E^H$, so

$$K \subseteq E^{\mathrm{Gal}(E/K)} \qquad \text{and} \qquad H \subseteq \mathrm{Gal}(E/E^H).$$

1. **Artin's lemma: $[E : E^H] = |H|$ for every finite group $H$ of automorphisms of $E$.** Write $m = |H|$ and $k = E^H$.
   - *Dedekind's lemma.* Different automorphisms $\sigma_1, \ldots, \sigma_m$ of $E$ are linearly independent: $\sum c_j \sigma_j(x) = 0$ for all $x$ forces all $c_j = 0$. (Take a shortest nonzero relation; apply it to $y x$ and subtract $\sigma_1(y)$ times the relation at $x$; choosing $y$ with $\sigma_1(y) \ne \sigma_2(y)$ gives a shorter nonzero relation.)
   - *$[E : k] \ge m$.* If $E$ had a basis $x_1, \ldots, x_n$ over $k$ with $n < m$, the $n$ equations $\sum_j c_j \sigma_j(x_i) = 0$ in the $m$ unknowns $c_j$ would have a nonzero solution. Every $\sigma_j$ is $k$-linear, so $\sum_j c_j \sigma_j$ would vanish on all of $E$, against Dedekind's lemma.
   - *$[E : k] \le m$.* Take any $y_1, \ldots, y_{m+1} \in E$. The $m$ equations $\sum_l \sigma(y_l)\, c_l = 0$, one for each $\sigma \in H$, have a nonzero solution $c$ in $E$; take one with the fewest nonzero entries and scale it so that some entry is 1. For $\tau \in H$, applying $\tau$ to the equations only permutes them, so $\tau(c)$ is also a solution, and $\tau(c) - c$ has fewer nonzero entries. Hence $\tau(c) = c$ for every $\tau$: all $c_l$ lie in $k$. The equation for $\sigma = \mathrm{id}$ is then a linear relation $\sum_l y_l c_l = 0$ over $k$. So any $m + 1$ elements are dependent.
2. **$E^{\mathrm{Gal}(E/K)} = K$, and $|\mathrm{Gal}(E/K)| = [E : K]$.** If $E$ is generated over $F$ by the roots of a polynomial without repeated roots, it is generated over any intermediate $K$ by the same roots, so $E / K$ is Galois too. For a Galois extension the number of automorphisms equals the degree: building an automorphism one generator at a time, each generator can go to any root of its minimal polynomial, and there are as many of these roots in $E$ as the degree of that polynomial. So $|\mathrm{Gal}(E/K)| = [E : K]$. By Step 1, $[E : E^{\mathrm{Gal}(E/K)}] = |\mathrm{Gal}(E/K)| = [E : K]$. As $K \subseteq E^{\mathrm{Gal}(E/K)}$, the tower law gives $[E^{\mathrm{Gal}(E/K)} : K] = 1$: the two fields are equal.
3. **$\mathrm{Gal}(E/E^H) = H$.** By Step 2 with $K = E^H$ and by Step 1, $|\mathrm{Gal}(E/E^H)| = [E : E^H] = |H|$. As $H \subseteq \mathrm{Gal}(E/E^H)$ and both are finite with the same size, they are equal. With Step 2, the two maps are inverse bijections.
4. **Inclusions are reversed.** If $K \subseteq L$, an automorphism fixing $L$ fixes $K$, so $\mathrm{Gal}(E/L) \subseteq \mathrm{Gal}(E/K)$. Conversely, if $\mathrm{Gal}(E/L) \subseteq \mathrm{Gal}(E/K)$, then every element fixed by the bigger group is fixed by the smaller one: $E^{\mathrm{Gal}(E/K)} \subseteq E^{\mathrm{Gal}(E/L)}$, which is $K \subseteq L$ by Step 2.
5. **Normal subgroups and Galois subextensions.** For $\sigma \in G$, an automorphism $\tau$ fixes $\sigma(K)$ exactly when $\sigma^{-1} \tau \sigma$ fixes $K$, so $\mathrm{Gal}(E/\sigma(K)) = \sigma\, \mathrm{Gal}(E/K)\, \sigma^{-1}$.
   - If $K / F$ is Galois, each $\alpha \in K$ is sent by $\sigma$ to a root of the minimal polynomial of $\alpha$, and all those roots lie in $K$. So $\sigma(K) = K$ for all $\sigma$, and $\mathrm{Gal}(E/K)$ equals all its conjugates: it is normal.
   - If $H = \mathrm{Gal}(E/K)$ is normal, then $\sigma(K)$ has the same group as $K$, so $\sigma(K) = K$ by Step 2. Take $\alpha \in K$ with minimal polynomial $p$ over $F$. Its roots in $E$ are the $\sigma(\alpha)$ for $\sigma \in G$ ($E / F$ is Galois, so $p$ splits in $E$ and $G$ moves $\alpha$ to every root), and they all lie in $K$. So $K$ is generated by complete sets of roots, without repeats: $K / F$ is Galois.
6. **The quotient.** If $H$ is normal and $K = E^H$, then $\sigma(K) = K$ for every $\sigma \in G$ (Step 5), so restricting to $K$ gives a homomorphism $G \to \mathrm{Gal}(K/F)$. Its kernel is the set of $\sigma$ fixing $K$, which is $H$ (Step 3), and it is onto, because every automorphism of $K$ over $F$ extends to $E$ ($E$ is generated over $K$ by the roots of a polynomial). By the [first isomorphism theorem](../../../../group_theory/first_isomorphism_theorem/), $G / H \cong \mathrm{Gal}(K/F)$. ∎

Check with the example: $H = \{1, g\}$ fixes $\sqrt 2$, so $E^H \supseteq \mathbb{Q}(\sqrt 2)$, and Step 1 gives $[E : E^H] = 2 = [E : \mathbb{Q}(\sqrt 2)]$, so $E^H = \mathbb{Q}(\sqrt 2)$. The quotient $G / H$ has two elements, matching $\mathrm{Gal}(\mathbb{Q}(\sqrt 2)/\mathbb{Q}) = \{1, \sqrt 2 \mapsto -\sqrt 2\}$.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | Not called directly; it is inside Mathlib's proofs of Steps 2 and 3 | `IntermediateField.finrank_fixedField_eq_card` (from `FixedPoints.finrank_eq_card`) |
| 2 | First and fourth components: Mathlib's lemmas. Mathlib's proof is Step 2 (Artin's lemma, the number of automorphisms of a Galois extension, and the tower law) | `IsGalois.fixedField_fixingSubgroup`, `IsGalois.card_fixingSubgroup_eq_finrank` |
| 3 | Second component: Mathlib's lemma. Mathlib shows the two groups have the same size by matching the automorphisms over $E^H$ with the elements of $H$, another consequence of Artin's theory, and needs no Galois hypothesis | `IntermediateField.fixingSubgroup_fixedField` |
| 4 | Third component, proved here: one direction by `fixingSubgroup_le`; for the other, `fixedField_le` turns the inclusion of groups into one of fixed fields, rewritten with Step 2 | `IntermediateField.fixingSubgroup_le`, `IntermediateField.fixedField_le` |
| 5 | Fifth component, assembled here: a Galois $K$ gives a normal subgroup (Mathlib's instance); a normal subgroup gives a Galois fixed field, which is $K$ by Step 2 | `IsGalois.fixingSubgroup_normal_of_isGalois`, `IsGalois.of_fixedField_normal_subgroup` |
| 6 | Last component: Mathlib's isomorphism, built from the restriction map and its kernel as in Step 6 | `IsGalois.normalAutEquivQuotient` (with `restrictNormalHom_surjective`, `QuotientGroup.liftEquiv`) |

[View the Lean proof](Proof.lean)
