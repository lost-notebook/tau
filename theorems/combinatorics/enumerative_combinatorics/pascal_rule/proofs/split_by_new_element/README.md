# Pascal's rule: splitting by the new element proof

[← Back to the theorem](../../)

## Idea

Take the set $\{0, 1, \ldots, n\}$ and look at its newest element, $n$. A $(k+1)$-element subset either leaves $n$ out, and then it is a $(k+1)$-element subset of $\{0, \ldots, n - 1\}$; or it contains $n$, and then removing $n$ leaves a $k$-element subset of $\{0, \ldots, n - 1\}$. Counting the two groups separately and adding gives the rule.

This is the same idea as the proof that [a set with n elements has 2ⁿ subsets](../../../../../foundations/set_theory/card_powerset/proofs/add_one_element/), now keeping track of the sizes of the subsets.

## Proof

Fix natural numbers $n$ and $k$. Call a subset with exactly $j$ elements a **$j$-subset**.

1. **The new element.** $\{0, 1, \ldots, n\}$ is $\{0, 1, \ldots, n - 1\}$ with the element $n$ added, and $n$ is not already in $\{0, \ldots, n - 1\}$.
2. **Split into two groups.** Every $(k+1)$-subset of $\{0, \ldots, n\}$ either
   - does **not** contain $n$: then it is a $(k+1)$-subset of $\{0, \ldots, n - 1\}$, or
   - **does** contain $n$: then it is a $k$-subset of $\{0, \ldots, n - 1\}$ with $n$ added.

   Conversely, every set of either kind is a $(k+1)$-subset of $\{0, \ldots, n\}$.
3. **The groups don't overlap.** Sets in the second group contain $n$; sets in the first group don't.
4. **Count the second group.** Adding $n$ to two different $k$-subsets of $\{0, \ldots, n - 1\}$ gives two different sets: remove $n$ again and you get back the originals. So the second group has exactly as many sets as there are $k$-subsets of $\{0, \ldots, n - 1\}$, which is $\binom{n}{k}$.
5. **Add.** The first group has $\binom{n}{k+1}$ sets and the second has $\binom{n}{k}$, so
   $$\binom{n+1}{k+1} = \binom{n}{k} + \binom{n}{k+1}. \quad \blacksquare$$

Example, $n = 3$ and $k = 1$: the 2-subsets of $\{0, 1, 2, 3\}$ are $\{0,1\}, \{0,2\}, \{1,2\}$ (without 3) and $\{0,3\}, \{1,3\}, \{2,3\}$ (with 3, coming from $\{0\}, \{1\}, \{2\}$). So $\binom{4}{2} = 3 + 3 = 6$.

![The 2-element subsets of {0, 1, 2, 3}, split by whether they contain 3.](../../figures/split_subsets.svg)

## How the Lean proof follows it

Lean writes the set of $j$-subsets of `s` as `s.powersetCard j`.

| Step | In `Proof.lean` | Main Mathlib lemmas |
|---|---|---|
| 1 | `hn : n ∉ Finset.range n`, and `range (n + 1)` is rewritten as `insert n (range n)` | `Finset.notMem_range_self`, `Finset.range_add_one` |
| 2 | `rw [Finset.powersetCard_succ_insert hn]`: the $(k+1)$-subsets of `insert n s` are `s.powersetCard (k + 1) ∪ (s.powersetCard k).image (insert n)` | `Finset.powersetCard_succ_insert` |
| 3 | `have disjoint`: no set is in both groups | `Finset.disjoint_left`, `Finset.mem_image`, `Finset.mem_powersetCard` |
| 4 | `have one_to_one`: adding `n` is one-to-one on the $k$-subsets of `range n`, shown by removing `n` again | `Finset.erase_insert` |
| 5 | Count: the size of a union of disjoint sets, the size of the image of a one-to-one map, and reorder the sum | `Finset.card_union_of_disjoint`, `Finset.card_image_of_injOn` |

Mathlib's version for binomial coefficients is `Nat.choose_succ_succ'`, which holds by definition of `Nat.choose` (see [the theorem page](../../#the-lean-statement)).

[View the Lean proof](Proof.lean)
