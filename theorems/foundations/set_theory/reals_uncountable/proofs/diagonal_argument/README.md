# The real numbers are uncountable: Cantor's diagonal argument

[← Back to the theorem](../../)

## Idea

First show that infinite sequences of 0s and 1s cannot be listed: from any list, flip the diagonal to get a sequence that is in no row. Then turn each 0–1 sequence into a real number, so that different sequences give different numbers. A list of all real numbers would then give a list of all 0–1 sequences, which is impossible.

![Flipping the diagonal of a list of 0–1 sequences gives a sequence that differs from every row.](../../figures/diagonal.svg)

## Proof

Suppose, for a contradiction, that the real numbers are countable.

1. **Suppose the reals can be listed.** So there is a list $x_0, x_1, x_2, \ldots$ containing every real number.
2. **From 0–1 sequences to real numbers.** Turn a sequence $d = (d_0, d_1, d_2, \ldots)$ of 0s and 1s into the number
   $$\varphi(d) = d_0 + \frac{d_1}{3} + \frac{d_2}{3^2} + \frac{d_3}{3^3} + \cdots,$$
   that is, read $d$ as the digits of a number in base 3. Different sequences give different numbers: if $d$ and $e$ first differ at place $n$, say $d_n = 0$ and $e_n = 1$, then $\varphi(e) - \varphi(d)$ is at least $\frac{1}{3^n}$ from place $n$, minus at most $\frac{1}{3^{n+1}} + \frac{1}{3^{n+2}} + \cdots = \frac{1}{2 \cdot 3^n}$ from the later places, so it is at least $\frac{1}{2 \cdot 3^n} > 0$.
3. **So the 0–1 sequences can be listed too.** Go through the list of reals; whenever $x_k = \varphi(d)$ for some sequence $d$ (there is at most one, by Step 2), put $d$ in place $k$ of a new list (fill the other places with any sequence). Every sequence $d$ appears, because $\varphi(d)$ is somewhere in the list of reals. Call the new list $F_0, F_1, F_2, \ldots$.
4. **The diagonal argument.** Let $d$ be the sequence with $d_n = 1 - F_n(n)$: flip the $n$-th entry of the $n$-th sequence. Then $d$ differs from $F_n$ at place $n$, for every $n$. So $d$ is not in the list, contradicting Step 3. ∎

**Why base 3 and not base 10 or 2?** In base 10, two different digit strings can give the same number: $0.0999\ldots = 0.1000\ldots$. The classic decimal version of the argument has to take care with this. Using only the digits 0 and 1 in base 3 avoids it, because the later places can never add up to a whole unit of an earlier place (Step 2). Base 2 would not work: $0.0111\ldots_2 = 0.1000\ldots_2$.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `intro h`, then `hR : Countable ℝ` | `Set.countable_univ_iff` |
| 2 | `hinj`: Mathlib's `Cardinal.cantorFunction (1/3)` is the map $\varphi$, and it is injective | `Cardinal.cantorFunction_injective` |
| 3 | `hseq : Countable (ℕ → Bool)` from the injective map into a countable set; `exists_surjective_nat` gives a list `F` that contains every sequence | `Function.Injective.countable`, `exists_surjective_nat` |
| 4 | `diagonal_not_surjective F hF`: the sequence `fun n => !(F n n)` would have to equal some `F k`, but at place `k` it is `!(F k k) ≠ F k k` | `congrFun`, `cases` on `Bool` |

Lean writes a 0–1 sequence as `ℕ → Bool` (`false` for 0, `true` for 1) and the flip as `!`. Step 2's injectivity is taken from Mathlib, where it is proved with the same estimate as in the README. The diagonal argument (Step 4) is proved here directly. Mathlib's own version of the theorem is `Cardinal.not_countable_real`, proved through cardinal arithmetic.

[View the Lean proof](Proof.lean)
