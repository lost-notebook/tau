# A set with n elements has 2ⁿ subsets: adding one element proof

[← Back to the theorem](../../)

## Idea

Build the set up one element at a time. The empty set has $1 = 2^0$ subset. Every time a new element $a$ is added, each old subset gives two new ones: the subset itself (without $a$) and the subset with $a$ added. So the count doubles, and after $n$ elements it is $2^n$. This is a proof by **induction**.

## Proof

**Induction** proves a statement for every finite set by proving it for the empty set (the base case), and then showing that if it holds for a set $S$, it holds for $S$ with one more element added (the step).

1. **Base case.** The empty set $\{\}$ has exactly one subset, itself. And $2^0 = 1$. ✓

For the step, assume $S$ has $n$ elements and $2^n$ subsets, and let $a$ be a new element not in $S$. We count the subsets of $S \cup \{a\}$, which has $n + 1$ elements.

2. **Split into two groups.** Every subset of $S \cup \{a\}$ either
   - does **not** contain $a$: then it is just a subset of $S$, or
   - **does** contain $a$: then it is a subset of $S$ with $a$ added.
3. **The groups don't overlap.** Subsets in the second group contain $a$; subsets in the first don't, because $a$ is not in $S$.
4. **The groups are the same size.** Adding $a$ to two different subsets of $S$ gives two different results: remove $a$ again and you get back the originals. So the second group has exactly as many subsets as the first, $2^n$.
5. **Count.** The total is $2^n + 2^n = 2 \cdot 2^n = 2^{n+1}$, which is 2 to the power of the new number of elements. ✓

By induction, every finite set with $n$ elements has $2^n$ subsets. ∎

![The 8 subsets of {a, b, c}: the 4 subsets of {a, b} on the left, and each one with c added on the right.](../../figures/doubling.svg)

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Mathlib lemmas |
|---|---|---|
| Induction | `induction s using Finset.induction_on`: base case `empty`, step `insert a s` | `Finset.induction_on` |
| 1 | `empty` case: the subsets of the empty set are just itself; closed by `simp` | `simp` (simplification) |
| 2 | `rw [Finset.powerset_insert]`: subsets of `insert a s` = `s.powerset ∪ s.powerset.image (insert a)` | `Finset.powerset_insert` |
| 3 | `have disjoint`: no subset is in both groups | `Finset.disjoint_left`, `Finset.mem_image` |
| 4 | `have one_to_one`: adding `a` is one-to-one on subsets of `s`, shown by removing `a` again | `Finset.erase_insert` |
| 5 | Count: union of disjoint groups, image of a one-to-one map, the induction hypothesis `ih`, then `ring` | `Finset.card_union_of_disjoint`, `Finset.card_image_of_injOn`, `Finset.card_insert_of_notMem` |

Mathlib's own version is `Finset.card_powerset`.

[View the Lean proof](Proof.lean)
