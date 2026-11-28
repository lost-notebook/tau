# Sylow theorems: proof with actions of p-groups

[← Back to the theorem](../../)

> **Proof style: `mathlib`.** The human proof below is the standard one with group actions. The Lean proof does not carry it out step by step: it applies Mathlib's Sylow theorems (`Sylow.exists_subgroup_card_pow_prime`, `MulAction.exists_smul_eq`, `card_sylow_modEq_one`, `Sylow.card_dvd_index`), which Mathlib proves with the same fixed point counting. The Lean file only translates them into the form of the statement. Mathlib defines a Sylow $p$-subgroup as a *maximal* subgroup whose elements all have order a power of $p$ (a definition that also works for infinite groups), so the translation shows that, in a finite group, these are exactly the subgroups with $p^k$ elements.

## Idea

Let a group whose order is a power of $p$ act on a finite set. Every orbit then has a power of $p$ as its size, so every orbit that is not a single fixed point has a size divisible by $p$. Hence **the size of the set and the number of fixed points leave the same remainder modulo $p$.** Each part of the theorem comes from choosing the right group, the right set, and counting fixed points.

![The six symmetries of a triangle, with the three Sylow 2-subgroups (one per mirror line) and the one Sylow 3-subgroup (the rotations).](../../figures/triangle_symmetries.svg)

## Proof

Let $G$ be a finite group, $p$ a prime, $|G| = p^k m$ with $p$ not dividing $m$. We use the **normalizer** $N(H) = \{ g \in G : g H g^{-1} = H \}$ of a subgroup $H$: it is a subgroup containing $H$, and $H$ is normal in it.

0. **Fixed point lemma.** Let a group $A$ with $|A| = p^a$ act on a finite set $X$. By the orbit–stabilizer theorem the orbit of $x$ has $|A| / |A_x|$ elements, where $A_x$ is the stabilizer of $x$; by [Lagrange's theorem](../../../lagrange_theorem/) this is a divisor of $p^a$, so it is $1$ or a multiple of $p$. The orbits of size 1 are the fixed points. Adding up the orbit sizes,
   $$|X| \equiv (\text{number of fixed points}) \pmod p.$$
1. **Existence, by induction on $n$.** For $n = 0$ take $\{e\}$. Now let $H$ be a subgroup with $p^n$ elements, and suppose $p^{n+1}$ divides $|G|$.
   - Let $H$ act on the set $G/H$ of left cosets by $h \cdot gH = hgH$. A coset $gH$ is fixed exactly when $g^{-1} h g \in H$ for all $h \in H$, that is, when $g \in N(H)$. So the fixed points are the cosets of $H$ inside $N(H)$, and there are $|N(H)| / |H|$ of them.
   - $|G/H| = |G| / p^n$ is divisible by $p$. By Step 0, so is $|N(H)| / |H|$, the order of the group $N(H)/H$.
   - By **Cauchy's theorem** (a group whose order is divisible by $p$ has an element of order $p$), $N(H)/H$ has a subgroup $C$ with $p$ elements. The elements of $N(H)$ whose coset lies in $C$ form a subgroup $K$ with $|K| = p \cdot |H| = p^{n+1}$.
2. **Conjugacy.** Let $P$ and $Q$ have $p^k$ elements. Let $Q$ act on $G/P$ by left multiplication. $|G/P| = m$ is not divisible by $p$, so by Step 0 there is at least one fixed coset $gP$. Then $q g P = g P$ for all $q \in Q$, so $g^{-1} q g \in P$: the subgroup $g^{-1} Q g$ lies inside $P$. Both have $p^k$ elements, so $g^{-1} Q g = P$, that is, $Q = g P g^{-1}$.
3. **$n_p \equiv 1 \pmod p$.** Let $S$ be the set of Sylow $p$-subgroups, and let a fixed $P \in S$ act on $S$ by conjugation, $x \cdot Q = x Q x^{-1}$. $P$ itself is a fixed point. If $Q$ is a fixed point, then $P \subseteq N(Q)$; now $P$ and $Q$ are Sylow $p$-subgroups of the group $N(Q)$ (they have $p^k$ elements, and $p^k$ is still the largest power of $p$ dividing $|N(Q)|$, which divides $|G|$). By Step 2 inside $N(Q)$, $P = g Q g^{-1}$ with $g \in N(Q)$, which is $Q$. So $P$ is the only fixed point, and Step 0 gives $n_p = |S| \equiv 1 \pmod p$.
4. **$n_p$ divides $m$.** Now let all of $G$ act on $S$ by conjugation. By Step 2 there is only one orbit, so by the orbit–stabilizer theorem $n_p = |G| / |N(P)|$, because the stabilizer of $P$ is $N(P)$. Since $P \subseteq N(P)$, Lagrange's theorem gives $|N(P)| = p^k j$ for some $j$, and $n_p = p^k m / (p^k j) = m / j$, a divisor of $m$. ∎

Example, the triangle group ($|G| = 6$, $p = 2$, $m = 3$): $P = \{e, s_1\}$ acts on the three Sylow 2-subgroups by conjugation. $s_1$ swaps the other two mirrors, so it swaps $\{e, s_2\}$ and $\{e, s_3\}$; the only fixed point is $P$, and $3 \equiv 1 \pmod 2$, as Step 3 says.

## How the Lean proof follows it

| Part | In `Proof.lean` | Main Lean tools |
|---|---|---|
| Set-up | `e`: Mathlib's type `Sylow p G` of Sylow subgroups is in bijection with the subgroups with $p^k$ elements | `Sylow.card_eq_multiplicity`, `Sylow.ofCard` |
| Step 1 | First component: Mathlib's existence theorem. Mathlib proves it as in Step 1: the fixed cosets are $N(H)/H$, and Cauchy's theorem gives the next subgroup | `Sylow.exists_subgroup_card_pow_prime` (via `Sylow.exists_subgroup_card_pow_succ`, `exists_prime_orderOf_dvd_card'`) |
| Step 2 | `G` acts transitively on `Sylow p G` by conjugation, so `g • P = Q`; unfolding `g • P` as $g P g^{-1}$ gives the membership condition. Mathlib's argument is a variant of Step 2: it lets $Q$ act on the conjugates of $P$ instead of on the cosets of $P$ | `MulAction.exists_smul_eq`, `Sylow.isPretransitive_of_finite`, `Subgroup.mem_pointwise_smul_iff_inv_smul_mem` |
| Step 3 | Mathlib's count, carried along the bijection `e`. Mathlib's proof is Step 3 | `card_sylow_modEq_one`, `IsPGroup.card_modEq_card_fixedPoints` |
| Step 4 | Mathlib proves that $n_p$ divides the index $[G : P]$; `hidx` checks that $[G : P] = \lvert G \rvert / p^k$ | `Sylow.card_dvd_index`, `Subgroup.card_mul_index`, `Nat.div_eq_of_eq_mul_right` |

Step 0 is Mathlib's `IsPGroup.card_modEq_card_fixedPoints`, used inside these proofs.

[View the Lean proof](Proof.lean)
