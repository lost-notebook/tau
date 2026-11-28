# Kruskal–Katona theorem: proof by UV-compressions

[← Back to the theorem](../../)

> **Proof style: `mathlib`.** The Lean proof applies Mathlib's theorem `Finset.kruskal_katona`, which allows $\mathcal{C}$ to have at most as many sets as $\mathcal{A}$, with "the same number". Mathlib proves it with UV-compressions, as below. The proof below is a **sketch**: Steps 1, 2, 4 and 5 are complete, while the shadow estimate in Step 3, the heart of the proof, is stated with its idea but not checked case by case.

## Idea

Move the family towards the beginning of the colex order step by step. A **UV-compression** replaces, in every set of the family where this is possible, a block $V$ of elements by a block $U$ of smaller elements. Done in the right order, compressions keep the number of sets, never enlarge the shadow, and make the family strictly "earlier". When no compression can move anything, the family must be the initial segment of colex.

![The first four 2-sets in colex order touch 4 points; another family of four 2-sets touches 5.](../../figures/colex_shadows.svg)

## Proof

Fix $r$ and an $r$-uniform family $\mathcal{A}$ (all its sets have $r$ elements). For disjoint sets $U$, $V$ of the same size, the **$UV$-compression** of a set $A$ is
$$C_{UV}(A) = \begin{cases} (A \setminus V) \cup U & \text{if } V \subseteq A \text{ and } U \cap A = \emptyset, \\ A & \text{otherwise.} \end{cases}$$
The compression $\mathcal{C}_{UV}(\mathcal{A})$ of the family replaces each $A \in \mathcal{A}$ by $C_{UV}(A)$, except when $C_{UV}(A)$ is already in $\mathcal{A}$ (then $A$ stays). The family is **$UV$-compressed** if this changes nothing. Call $(U, V)$ **useful** if $U, V$ are disjoint, nonempty, of the same size, and $\max U < \max V$.

1. **Size and uniformity.** $C_{UV}$ swaps $|V|$ elements for $|U| = |V|$ elements, so sets keep $r$ elements, and the rule "unless it is already there" makes the family keep its number of sets.
2. **Moving forward.** If $\max U < \max V$ and $C_{UV}(A) \ne A$, then $C_{UV}(A)$ comes before $A$ in colex: the largest element where they differ is $\max V$, which is in $A$. So a compression that changes the family strictly decreases the sum, over its sets, of a measure of their position (Mathlib uses $\sum_{A} \sum_{a \in A} 2^a$).
3. **The shadow does not grow.** Suppose that for every $u \in U$ there is $v \in V$ such that $\mathcal{A}$ is $(U \setminus \{u\}, V \setminus \{v\})$-compressed. Then $\partial\, \mathcal{C}_{UV}(\mathcal{A}) \subseteq \mathcal{C}_{UV}(\partial \mathcal{A})$, and since compressing keeps sizes (Step 1), $|\partial\, \mathcal{C}_{UV}(\mathcal{A})| \le |\partial \mathcal{A}|$. *(The inclusion is checked by following where each $(r - 1)$-subset of a compressed set comes from; the hypothesis handles the case where the deleted element is one of the new elements of $U$.)* The hypothesis holds automatically if we always apply a useful compression with $|U|$ as small as possible among those that change the family: then $\mathcal{A}$ is compressed for every useful pair with smaller blocks, such as $(U \setminus \{u\}, V \setminus \{\min V\})$.
4. **Compress until stuck.** Start from $\mathcal{A}$ and repeatedly apply a useful compression with the smallest possible $|U|$ that changes the family. By Step 2 the measure strictly decreases, so this stops, at a family $\mathcal{B}$ with $|\mathcal{B}| = |\mathcal{A}|$, $r$-uniform, $|\partial \mathcal{B}| \le |\partial \mathcal{A}|$ (Steps 1 and 3), and compressed for every useful pair.
5. **Stuck means initial segment.** Suppose $B \in \mathcal{B}$, $A$ is an $r$-set before $B$ in colex, and $A \notin \mathcal{B}$. Let $U = A \setminus B$ and $V = B \setminus A$: they are disjoint, of the same size, and $\max V > \max U$ because the largest element where $A$ and $B$ differ lies in $B$. So $(U, V)$ is useful, and $C_{UV}(B) = A \notin \mathcal{B}$: the family is not $UV$-compressed, a contradiction. Hence $\mathcal{B}$ is an initial segment of colex.
6. **Conclusion.** Two initial segments of colex with the same number of $r$-sets are equal, so $\mathcal{B} = \mathcal{C}$, and $|\partial \mathcal{C}| = |\partial \mathcal{B}| \le |\partial \mathcal{A}|$. ∎

Example of one compression ($r = 2$): for the family $\{0,1\}, \{2,3\}, \{2,4\}, \{3,4\}$ of the figure, take $U = \{1\}$, $V = \{4\}$. The sets containing 4 but not 1 are $\{2,4\}$ and $\{3,4\}$; they become $\{1,2\}$ and $\{1,3\}$, which are new. The family $\{0,1\}, \{2,3\}, \{1,2\}, \{1,3\}$ has shadow $\{0\}, \{1\}, \{2\}, \{3\}$: 4 sets instead of 5.

## How the Lean proof follows it

| Step | In `Proof.lean` | Mathlib result used (inside `Finset.kruskal_katona`) |
|---|---|---|
| Whole theorem | `Finset.kruskal_katona` with the size condition `hcard.le` | `Finset.kruskal_katona` |
| 1 | Compressions keep the number of sets and their sizes | `UV.card_compression`, `UV.compress` |
| 2 | Useful compressions decrease the measure | `Finset.UV.toColex_compress_lt_toColex` and a private measure lemma |
| 3 | The shadow estimate | `UV.card_shadow_compression_le`, `UV.shadow_compression_subset_compression_shadow` |
| 4 | Compressing until stuck, by induction on the measure | a private helper lemma in Mathlib |
| 5 | Stuck families are initial segments | `Finset.UV.isInitSeg_of_compressed` |
| 6 | Initial segments of the same size are equal | `Finset.Colex.IsInitSeg.total` |

None of the steps is written out in `Proof.lean`; the file only applies Mathlib's theorem.

[View the Lean proof](Proof.lean)
