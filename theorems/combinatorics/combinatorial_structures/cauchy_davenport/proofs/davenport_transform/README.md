# Cauchy–Davenport theorem: Davenport's proof with the Davenport transform

[← Back to the theorem](../../)

## Idea

Induct on the size of $B$. Choose a shift $c$ and move into $A$ the elements of $B + c$, while keeping in $B$ only the elements $b$ with $b + c$ already in $A$. The total $|A| + |B|$ stays the same, the new sumset is inside the old one, and $B$ gets smaller, so the induction hypothesis applies. A suitable shift exists unless $A$ is closed under adding a nonzero number, and modulo a prime that forces $A$ to be everything.

![One Davenport transform modulo 7.](../../figures/transform_mod7.svg)

## Proof

Let $p$ be prime. We prove the bound for all nonempty $A, B \subseteq \mathbb{Z}/p\mathbb{Z}$ by strong induction on $|B|$.

1. **$A + B$ is everything.** Then $|A + B| = p \ge \min(p, |A| + |B| - 1)$.
2. **$|B| = 1$.** Then $B = \{b_0\}$, and $A + B = A + b_0$ is $A$ shifted, so $|A + B| = |A| = |A| + |B| - 1$.
3. **Finding a shift.** Now $|B| \ge 2$ and $A + B$ is not everything. Fix $b_0 \in B$. We claim there are $e \in A$ and $b \in B$ with $b + (e - b_0) \notin A$. If not, take $b \in B$ with $b \ne b_0$ and put $d = b - b_0 \ne 0$: for every $a \in A$, $a + d = b + (a - b_0) \in A$. Starting from any $a \in A$ we get $a + d, a + 2d, a + 3d, \ldots \in A$. Since $p$ is prime, $d$ has an inverse modulo $p$, so every $x$ equals $a + kd$ with $k = (x - a)/d$; hence $A$ is everything, and then so is $A + B$, which Step 1 excluded.
4. **The transform.** With $c = e - b_0$, let
   $$A' = A \cup (B + c), \qquad B' = \{ b \in B : b + c \in A \}.$$
   $B'$ contains $b_0$ (as $b_0 + c = e \in A$), so it is nonempty, and it misses the $b$ of Step 3, so $|B'| < |B|$. The elements of $A$ that lie in $B + c$ are exactly the $b + c$ with $b \in B'$, so $|A \cap (B + c)| = |B'|$ and
   $$|A'| = |A| + |B + c| - |A \cap (B + c)| = |A| + |B| - |B'|, \quad\text{that is}\quad |A'| + |B'| = |A| + |B|.$$
5. **The sumset does not grow.** Take $a' + b'$ with $a' \in A'$ and $b' \in B'$. If $a' \in A$, it is in $A + B$ because $b' \in B$. If $a' = b + c$ with $b \in B$, then $a' + b' = (b' + c) + b$ with $b' + c \in A$, so again it is in $A + B$. So $A' + B' \subseteq A + B$.
6. **Induction.** By the induction hypothesis for $B'$ and Steps 4–5,
   $$\min(p, |A| + |B| - 1) = \min(p, |A'| + |B'| - 1) \le |A' + B'| \le |A + B|. \qquad ∎$$

Example (the figure): modulo 7 with $A = \{0, 1, 3\}$, $B = \{0, 2, 5\}$, $b_0 = 0$ and $e = 0$, so $c = 0$: $2 + c = 2 \notin A$. Then $A' = \{0, 1, 2, 3, 5\}$, $B' = \{0\}$, $|A'| + |B'| = 6 = |A| + |B|$, and $A' + B' = A'$ lies inside $A + B = \{0, 1, 2, 3, 5, 6\}$. Step 2 now gives $|A' + B'| = 5$, so $|A + B| \ge 5$.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| Set-up | `davenport_transform` provides `Fact p.Prime` and calls `main`, a strong induction on $n = \lvert B \rvert$ | `Nat.strong_induction_on` |
| 1 | `hfull`: if `A + B = univ`, its size is $p$ | `Finset.card_univ`, `ZMod.card` |
| 2 | `h1`: $B = \{b_0\}$, and adding a single element keeps the size | `Finset.card_add_singleton` |
| 3 | `hex`, by contradiction; the lemma `eq_univ_of_add_subset` shows $a + k d \in A$ for all $k$ and writes $x = a + ((x - a)/d)\,d$ | `ZMod.natCast_zmod_val`, `div_mul_cancel₀` |
| 4 | `A'`, `B'`, `hb₀'`, `hB'lt`; `hinter`: $A \cap (B + c)$ is $B' + c$; `hsum`: $\lvert A' \rvert + \lvert B' \rvert = \lvert A \rvert + \lvert B \rvert$ | `Finset.card_union_add_card_inter`, `Finset.card_image_of_injective` |
| 5 | `hsub`: the two cases $a' \in A$ and $a' = b + c$ | `Finset.mem_add`, `Finset.add_mem_add` |
| 6 | The induction hypothesis for `B'`, then `card_le_card hsub` | `Finset.card_le_card` |

The Lean proof does not use Mathlib's `ZMod.cauchy_davenport`, which is proved by a more general argument of DeVos that works in every group.

[View the Lean proof](Proof.lean)
