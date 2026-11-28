# Hall's marriage theorem: proof by shrinking the sets

[← Back to the theorem](../../)

## Idea

If every set has exactly one element, Hall's condition for pairs of sets already says that these elements are all different. Otherwise some set has two elements $a_1 \ne a_2$, and we would like to throw one of them away without breaking Hall's condition. A short counting argument shows that at least one of the two choices is safe. So the sets can be shrunk one element at a time, keeping Hall's condition, until each has a single element; those elements are the representatives.

![Four sets joined to their elements, with a choice of distinct representatives in thick lines.](../../figures/representatives.svg)

## Proof

For a set $S$ of indices write $A(S) = \bigcup_{i \in S} A_i$; Hall's condition is $|A(S)| \ge |S|$ for every $S$. We use the counting rule $|U \cup V| + |U \cap V| = |U| + |V|$ for finite sets $U$ and $V$.

1. **The condition is necessary.** If $x_1, \ldots, x_n$ are distinct representatives, then for every $S$ the $|S|$ different elements $x_i$, $i \in S$, all lie in $A(S)$, so $|A(S)| \ge |S|$.
2. **Induction, and the case of singletons.** We prove the converse by strong induction on the total size $N = |A_1| + \cdots + |A_n|$. Suppose first that no set has two or more elements. Hall's condition for $S = \{i\}$ gives $|A_i| \ge 1$, so each $A_i = \{x_i\}$. If $x_i = x_j$ for some $i \ne j$, then $S = \{i, j\}$ has $|A(S)| = 1 < 2$, against Hall's condition. So the $x_i$ are distinct representatives.
3. **One of two elements can be dropped.** Otherwise some $A_{i_0}$ contains two different elements $a_1 \ne a_2$. Let family 1 be the family with $A_{i_0}$ replaced by $A_{i_0} \setminus \{a_1\}$, and family 2 the same with $a_2$. We claim that at least one of them still satisfies Hall's condition. Suppose not: family 1 fails on some index set $S_1$, and family 2 on some $S_2$.
   - $i_0 \in S_1$: otherwise family 1 agrees with the original family on $S_1$, which satisfies the condition. Let $B_1 = S_1 \setminus \{i_0\}$ and $U_1 = A(B_1) \cup (A_{i_0} \setminus \{a_1\})$, the union of the sets of family 1 over $S_1$. Failing means $|U_1| < |S_1| = |B_1| + 1$, so $|U_1| \le |B_1|$. In the same way $i_0 \in S_2$ and $|U_2| \le |B_2|$, with $B_2 = S_2 \setminus \{i_0\}$ and $U_2 = A(B_2) \cup (A_{i_0} \setminus \{a_2\})$.
   - **The union.** Each element of $A_{i_0}$ is kept in at least one of $A_{i_0} \setminus \{a_1\}$ and $A_{i_0} \setminus \{a_2\}$, because $a_1 \ne a_2$. So $U_1 \cup U_2$ contains $A(B_1 \cup B_2 \cup \{i_0\})$, and Hall's condition for this index set (where $i_0 \notin B_1 \cup B_2$) gives $|U_1 \cup U_2| \ge |B_1 \cup B_2| + 1$.
   - **The intersection.** $U_1 \cap U_2$ contains $A(B_1 \cap B_2)$, so $|U_1 \cap U_2| \ge |B_1 \cap B_2|$.
   - **Count.** Adding,
     $$|U_1| + |U_2| = |U_1 \cup U_2| + |U_1 \cap U_2| \ge |B_1 \cup B_2| + 1 + |B_1 \cap B_2| = |B_1| + |B_2| + 1,$$
     which contradicts $|U_1| + |U_2| \le |B_1| + |B_2|$.
4. **Apply the induction.** The safe family from Step 3 has total size $N - 1 < N$ and satisfies Hall's condition, so by induction it has distinct representatives $x_i$. Its sets are contained in the original ones, so the same $x_i$ work for the original family. ∎

Example (the figure): $A_1 = \{1, 2\}$, $A_2 = \{1\}$, $A_3 = \{2, 3, 4\}$, $A_4 = \{3, 4\}$, total size 8. Dropping $2$ from $A_1$ would leave $A_1 = A_2 = \{1\}$, which breaks Hall's condition; dropping $1$ is safe, and gives $A_1 = \{2\}$. Next, dropping $2$ from $A_3$ is safe as well (here dropping $3$ would also be safe; Step 3 only promises one of the two). Continuing until every set is a singleton gives, for instance, $2, 1, 3, 4$.

## How the Lean proof follows it

In Lean the family is `t : ι → Finset α`, `s.biUnion t` is $A(S)$, `#s` is the number of elements of `s`, and `Function.update t i₀ X` is the family with the set at `i₀` replaced by `X`.

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | Second half of `shrinking_sets`: `s.image f` has `#s` elements because `f` is one-to-one, and lies inside `s.biUnion t` | `Finset.card_image_of_injective`, `Finset.card_le_card` |
| 2 | `exists_of_hall`: `Nat.strong_induction_on` on `n = ∑ i, #(t i)`; case `hsmall` (every set has at most one element): `hone` uses Hall's condition for `{i}`, and Hall's condition for `{i, j}` shows that `f` is one-to-one | `Finset.card_eq_one`, `Finset.card_pair` |
| 3 | `violation` (first bullet: `i₀ ∈ A` and the bound on `U`) and `shrink` (the union `hunion`, the intersection `hinter`, and the count, finished by `omega`) | `Finset.card_union_add_card_inter`, `Finset.card_insert_of_notMem`, `Function.update_self`, `Function.update_of_ne` |
| 4 | `key` in `exists_of_hall`: `hlt` shows that the total size drops (`Finset.sum_lt_sum`), the induction hypothesis gives `f`, and `mem_of_mem_erase` moves membership back to the original sets | `Finset.one_lt_card`, `Finset.sum_lt_sum`, `Finset.card_erase_of_mem` |

The Lean proof does not use Mathlib's Hall theorem (`Finset.all_card_le_biUnion_card_iff_exists_injective`), which is proved by induction on the number of sets instead.

[View the Lean proof](Proof.lean)
