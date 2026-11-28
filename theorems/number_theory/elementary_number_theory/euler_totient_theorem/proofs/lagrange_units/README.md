# Euler's theorem: Lagrange's theorem in the group of units proof

[← Back to the theorem](../../)

## Idea

The remainders modulo $n$ that are coprime to $n$ form a **group** under multiplication, with $\varphi(n)$ elements. Inside it, the powers $a, a^2, a^3, \ldots$ of $a$ eventually come back to 1, and they form a smaller group with $k$ elements, where $k$ is the first exponent with $a^k \equiv 1$. By [Lagrange's theorem](../../../../../algebra/group_theory/lagrange_theorem/), $k$ divides $\varphi(n)$, so $a^{\varphi(n)}$ is a power of $a^k \equiv 1$.

## Proof

Let $a$ and $n$ be coprime. If $n = 0$, then $\varphi(0) = 0$ and $a^0 = 1$, so there is nothing to prove. Assume $n \ge 1$, and compute with remainders modulo $n$.

1. **$a$ is invertible modulo $n$.** Since $\gcd(a, n) = 1$, [Bézout's identity](../../../bezout_identity/) gives integers $x, y$ with $a x + n y = 1$, so $a x \equiv 1 \pmod n$: the remainder of $a$ has an inverse. Call $U_n$ the set of remainders that have an inverse modulo $n$; they are exactly the remainders coprime to $n$. With multiplication modulo $n$, $U_n$ is a group: products and inverses of invertible remainders are invertible.
2. **$U_n$ has $\varphi(n)$ elements.** By definition, $\varphi(n)$ counts the remainders $0, \ldots, n - 1$ coprime to $n$.
3. **The powers of $a$ form a subgroup of $k$ elements.** List $a, a^2, a^3, \ldots$ in $U_n$. The group is finite, so two powers coincide, $a^i = a^j$ with $i < j$; cancelling gives $a^{j-i} = 1$. Let $k \ge 1$ be the **smallest** exponent with $a^k = 1$ (the **order** of $a$). Then $1, a, a^2, \ldots, a^{k-1}$ are all different, every power of $a$ (including negative ones, $a^{-1} = a^{k-1}$) is one of them, and they form a subgroup $\langle a \rangle$ of $U_n$ with exactly $k$ elements.
4. **Lagrange's theorem.** The number of elements of a subgroup divides the number of elements of the group, so $k$ divides $\varphi(n)$: $\varphi(n) = k m$ for some $m$.
5. **Conclusion.** $a^{\varphi(n)} = (a^k)^m = 1^m = 1$ in $U_n$.
6. **Back to whole numbers.** "$a^{\varphi(n)} = 1$ among the remainders modulo $n$" means exactly $a^{\varphi(n)} \equiv 1 \pmod n$. ∎

Example, $n = 10$, $U_{10} = \{1, 3, 7, 9\}$, $\varphi(10) = 4$. The powers of 3 are $3, 9, 27 \equiv 7, 21 \equiv 1$: the order of 3 is $k = 4$. The powers of 9 are $9, 81 \equiv 1$: the order of 9 is $k = 2$, and $2$ divides $4$, so $9^4 = (9^2)^2 \equiv 1$.

## How the Lean proof follows it

Mathlib's `ZMod n` is the set of remainders modulo $n$, and `(ZMod n)ˣ` is its group of invertible elements, the $U_n$ above.

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| $n = 0$ | `rcases Nat.eq_zero_or_pos n`; the case `n = 0` is closed by `simp` ($\varphi(0) = 0$, $a^0 = 1$) | `Nat.totient_zero` |
| 1 | `u : (ZMod n)ˣ := ZMod.unitOfCoprime a ha`, the remainder of `a` as an invertible element | `ZMod.unitOfCoprime` |
| 2 | `hcard : Nat.card (ZMod n)ˣ = n.totient` | `ZMod.card_units_eq_totient` |
| 3 | `hpowers`: the subgroup `Subgroup.zpowers u` of all powers of `u` has `orderOf u` elements | `Nat.card_zpowers` |
| 4 | `hdvd`: [Lagrange's theorem](../../../../../algebra/group_theory/lagrange_theorem/) `Tau.lagrange_theorem.cosets`, applied to that subgroup, rewritten with `hpowers` and `hcard` | `Tau.lagrange_theorem.cosets` |
| 5 | `hpow : u ^ n.totient = 1`, because the order divides the exponent | `orderOf_dvd_iff_pow_eq_one` |
| 6 | `hcast` takes the underlying remainders of both sides; `ZMod.natCast_eq_natCast_iff` turns equal remainders into `a ^ φ(n) ≡ 1 [MOD n]` | `Units.val_pow_eq_pow_val`, `ZMod.coe_unitOfCoprime`, `ZMod.natCast_eq_natCast_iff` |

Steps 1–3 use Mathlib's facts about remainders and powers as building blocks (Step 1's inverse comes from Mathlib's inverse in `ZMod n`, which Mathlib also builds from Bézout coefficients, not from the library's [Bézout's identity](../../../bezout_identity/)). The key step, Lagrange's theorem, is the library's own theorem, imported from [`lagrange_theorem`](../../../../../algebra/group_theory/lagrange_theorem/). Mathlib's version of Euler's theorem is `Nat.ModEq.pow_totient`.

[View the Lean proof](Proof.lean)
