# Erdős–Ginzburg–Ziv theorem: proof with the Chevalley–Warning theorem

[← Back to the theorem](../../)

> **Proof style: `mathlib`.** The human proof below is the standard one, and it is the proof Mathlib formalizes. The Lean proof does not repeat it: it applies Mathlib's theorem `Int.erdos_ginzburg_ziv`, which states the result for integers indexed by any finite set with at least $2n - 1$ elements, to the set of positions `Fin (2n − 1)`. The Chevalley–Warning theorem (Step 1) is used but not proved here.

## Idea

For a prime $p$, the choice of $p$ terms with sum divisible by $p$ is encoded as a common zero of two polynomials modulo $p$; a counting theorem about common zeros (Chevalley–Warning) shows that a non-trivial one exists. For other $n$, the cases $m$ and $n$ combine into the case $mn$: first group the numbers into blocks of size $m$ with sums divisible by $m$, then choose $n$ of the blocks.

![The step from 2 and 3 to 6 on eleven integers.](../../figures/composite_step.svg)

## Proof

For a prime $p$, we compute with remainders modulo $p$, the field $\mathbb{F}_p = \mathbb{Z}/p\mathbb{Z}$.

**The prime case.** Let $p$ be prime and $a_1, \ldots, a_{2p-1}$ integers.

1. **Chevalley–Warning theorem.** If polynomials over $\mathbb{F}_p$ have total degrees adding up to less than the number of variables, then the number of their common zeros in $\mathbb{F}_p^{\,k}$ ($k$ the number of variables) is divisible by $p$.
2. **Two polynomials.** In $2p - 1$ variables $x_1, \ldots, x_{2p-1}$ take
   $$F_1 = \sum_{i} x_i^{\,p-1}, \qquad F_2 = \sum_i a_i\, x_i^{\,p-1}.$$
   Each has degree $p - 1$, and $(p - 1) + (p - 1) = 2p - 2 < 2p - 1$.
3. **A non-trivial zero.** $x = (0, \ldots, 0)$ is a common zero, so the number $N$ of common zeros is at least 1. By Step 1, $p$ divides $N$, so $N \ge p \ge 2$, and there is a common zero $x \ne 0$.
4. **Reading off the choice.** By [Fermat's little theorem](../../../../../number_theory/elementary_number_theory/fermat_little_theorem/), $x_i^{\,p-1} = 1$ if $x_i \ne 0$ and $= 0$ if $x_i = 0$. Let $T = \{ i : x_i \ne 0 \}$. Then
   - $F_1(x) = 0$ says $|T| \equiv 0 \pmod p$. Since $x \ne 0$ and there are $2p - 1$ indices, $1 \le |T| \le 2p - 1$, so $|T| = p$;
   - $F_2(x) = 0$ says $\sum_{i \in T} a_i \equiv 0 \pmod p$.

   So the $p$ terms at the positions in $T$ have a sum divisible by $p$.

**From $m$ and $n$ to $mn$.** Suppose the theorem holds for $m$ and for $n$ (for lists of *at least* $2m - 1$, resp. $2n - 1$, numbers: just use any $2m - 1$ of them). Take $2mn - 1$ integers.

5. **Blocks of size $m$.** As long as at least $2m - 1$ numbers are unused, the case $m$ gives $m$ unused numbers with sum divisible by $m$; set them aside as a block. After $k$ blocks, $2mn - 1 - km$ numbers are unused, which is at least $2m - 1$ while $k \le 2n - 2$. So we get $2n - 1$ disjoint blocks $B_1, \ldots, B_{2n-1}$, with sums $m b_1, \ldots, m b_{2n-1}$.
6. **Choosing blocks.** The case $n$, applied to $b_1, \ldots, b_{2n-1}$, gives $n$ of them, say $b_{j_1}, \ldots, b_{j_n}$, with $n \mid b_{j_1} + \cdots + b_{j_n}$.
7. **Combining.** The blocks $B_{j_1}, \ldots, B_{j_n}$ together contain $mn$ numbers, with sum $m (b_{j_1} + \cdots + b_{j_n})$, which is divisible by $mn$.

**All $n$.** The case $n = 1$ is clear (any single number). Every $n \ge 2$ is a product of primes, so the prime case and Steps 5–7 give the theorem by induction on the number of prime factors. ∎

## How the Lean proof follows it

| Step | In `Proof.lean` | Mathlib result used (inside `Int.erdos_ginzburg_ziv`) |
|---|---|---|
| Whole theorem | `Int.erdos_ginzburg_ziv` with `s = Finset.univ`, the set of all $2n - 1$ positions; the condition $2n - 1 \le \lvert s \rvert$ is checked by `simp` | `Int.erdos_ginzburg_ziv` |
| 1 | Chevalley–Warning for two polynomials | `char_dvd_card_solutions_of_add_lt` |
| 2–4 | The prime case (a private lemma in Mathlib), with $x^{p-1} = 1$ for $x \ne 0$ | `ZMod.pow_card_sub_one` |
| 5–7, induction | Induction on the prime factorization, building the $2n - 1$ blocks one at a time | `Nat.prime_composite_induction` |

None of the steps is written out in `Proof.lean`; the file only applies Mathlib's theorem.

[View the Lean proof](Proof.lean)
