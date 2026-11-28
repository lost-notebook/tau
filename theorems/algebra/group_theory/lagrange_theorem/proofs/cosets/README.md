# Lagrange's theorem: counting cosets proof

[← Back to the theorem](../../)

## Idea

Shift the subgroup $H$ around the group: for each $g$, the **left coset** $gH = \{g h : h \in H\}$ is a copy of $H$. Two cosets are either equal or disjoint, so the cosets cut $G$ into separate pieces. Each piece has exactly $|H|$ elements, because multiplying by $g$ never sends two elements to the same place. So $|G|$ is the number of pieces times $|H|$.

![The 12 hours split into the four cosets H = {0, 4, 8}, 1 + H, 2 + H and 3 + H, each with 3 elements.](../../figures/cosets.svg)

## Proof

Let $G$ be a finite group and $H$ a subgroup.

1. **The cosets split $G$ into disjoint pieces.** Call $x$ and $y$ *equivalent* when $x^{-1} y \in H$. This is an equivalence relation:
   - $x^{-1} x = e \in H$, so $x$ is equivalent to itself;
   - if $x^{-1} y \in H$ then its inverse $y^{-1} x$ is in $H$, so the relation is symmetric;
   - if $x^{-1} y \in H$ and $y^{-1} z \in H$, then their product $x^{-1} z$ is in $H$, so it is transitive.

   The class of $x$ is the set of $y$ with $y = x h$ for some $h \in H$, that is, the coset $xH$. The classes of an equivalence relation never overlap and cover everything, so every element of $G$ lies in **exactly one** coset. Write $k$ for the number of different cosets (the index $[G : H]$).
2. **Each coset has $|H|$ elements.** Take a coset $C$ and pick any element $g \in C$, so $C = gH$. The map $h \mapsto g h$ sends $H$ into $C$. It is a bijection, with inverse $x \mapsto g^{-1} x$:
   - $g^{-1}(g h) = h$, so no two elements of $H$ are sent to the same place;
   - for $x \in C$, the element $g^{-1} x$ is in $H$ (because $x$ is equivalent to $g$), and $g(g^{-1} x) = x$, so every element of $C$ is reached.

   So $C$ has exactly $|H|$ elements.
3. **Count.** Count the elements of $G$ coset by coset. By Step 1 each element is counted once; by Step 2 each of the $k$ cosets contributes $|H|$. So
   $$|G| = k \cdot |H|,$$
   and $|H|$ divides $|G|$. ∎

Example: in the group of permutations of three objects, $|G| = 6$. The subgroup $H = \{\text{id}, (1\,2)\}$, which keeps or swaps the first two objects, has two elements; it has three cosets of two elements each, and $6 = 3 \cdot 2$.

## How the Lean proof follows it

Mathlib writes the set of left cosets as the quotient type `G ⧸ H`, and `(x : G ⧸ H)` is the coset $xH$ of an element $x$. Two cosets are equal exactly when $x^{-1} y \in H$ (`QuotientGroup.eq`), which is the equivalence relation of Step 1.

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `hsplit`: `G` is in bijection with the disjoint union, over all cosets `q`, of the sets `{x // (x : G ⧸ H) = q}` of elements lying in `q` (every element lies in exactly one coset) | `Equiv.sigmaFiberEquiv` |
| 2 | `cosetEquiv H q`: picks an element `q.out` of the coset `q` (the $g$ of Step 2) and gives the bijection `h ↦ q.out * h` with inverse `x ↦ q.out⁻¹ * x` | `QuotientGroup.eq`, `QuotientGroup.out_eq'` |
| 3 | `hcount`: the size of the disjoint union is the sum of the sizes of the pieces; each is `Nat.card H` by `cosetEquiv`; a sum of `k` equal terms is `k · Nat.card H`; then `Nat.card H ∣ Nat.card G` | `Nat.card_sigma`, `Nat.card_congr`, `Finset.sum_const` |

Mathlib already has the theorem as `Subgroup.card_subgroup_dvd_card`, and the equation $|G| = [G : H] \cdot |H|$ as `Subgroup.card_mul_index`. The Lean proof here does not quote them: it builds the splitting into cosets and the bijections itself.

[View the Lean proof](Proof.lean)
