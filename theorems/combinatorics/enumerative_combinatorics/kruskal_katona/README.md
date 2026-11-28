# Kruskal–Katona theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [7 · Research](../../../../levels/level-7.md) · **Areas:** [Counting](../../../../categories/enumerative_combinatorics.md) · [Combinatorial structures](../../../../categories/combinatorial_structures.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

Among all families of $m$ different $r$-element sets, the family of the first $m$ sets in the colexicographic order has the smallest shadow.

$$
|\mathcal{A}| = |\mathcal{C}|,\ \ \mathcal{A} \text{ consists of } r\text{-sets},\ \ \mathcal{C} = \text{first } |\mathcal{A}| \ r\text{-sets in colex} \quad \Longrightarrow \quad |\partial \mathcal{C}| \le |\partial \mathcal{A}|.
$$

## What it means

Let $\mathcal{A}$ be a family of $r$-element subsets of $\{0, 1, \ldots, n - 1\}$ (an **$r$-set** is a set with $r$ elements). Its **shadow** $\partial \mathcal{A}$ is the family of all $(r - 1)$-sets obtained by deleting one element from a member of $\mathcal{A}$. For example, if $\mathcal{A}$ is a set of triangles (3-sets of points), its shadow is the set of their sides (2-sets).

The question: if $\mathcal{A}$ has $m$ members, how small can its shadow be? To make the shadow small, the sets of $\mathcal{A}$ should share as many $(r - 1)$-subsets as possible, so they should be packed onto as few points as possible. The theorem says that a specific family is always best: the first $m$ sets in the **colexicographic (colex) order**. In this order, of two $r$-sets the one whose largest element is smaller comes first; if the largest elements are equal, compare the second largest, and so on. For 3-sets the colex order begins

$$
\{0,1,2\},\ \{0,1,3\},\ \{0,2,3\},\ \{1,2,3\},\ \{0,1,4\},\ \{0,2,4\},\ \{1,2,4\},\ \{0,3,4\},\ \ldots
$$

It uses up all subsets of $\{0, 1, 2, 3\}$ before it touches the point 4, and so on: it packs the sets as tightly as possible.

**Examples.**

- $r = 3$, $m = 4$: the first four 3-sets are all the 3-subsets of $\{0, 1, 2, 3\}$ (the four faces of a tetrahedron). Their shadow is the six 2-subsets of $\{0, 1, 2, 3\}$ (its six edges). So any four 3-sets have at least six 2-subsets among them.
- $r = 3$, $m = 5$: adding $\{0, 1, 4\}$ adds the two new sides $\{0, 4\}$ and $\{1, 4\}$, so any five 3-sets have a shadow with at least $6 + 2 = 8$ sets.
- $r = 2$ (the sets are the edges of a graph, and the shadow is the set of vertices they touch): the figure compares the first four 2-sets in colex with another family of four 2-sets.

![The ten 2-subsets of {0, …, 4} in colex order, the first four highlighted; the first four touch 4 points, while the family 01, 23, 24, 34 touches 5.](figures/colex_shadows.svg)

**The numerical form.** Counting the shadow of a colex initial segment gives the bound as a formula. Write $m$ in its unique "$r$-cascade" form $m = \binom{a_r}{r} + \binom{a_{r-1}}{r-1} + \cdots + \binom{a_t}{t}$ with $a_r > a_{r-1} > \cdots > a_t \ge t \ge 1$. Then every family of $m$ $r$-sets has a shadow with at least $\binom{a_r}{r-1} + \binom{a_{r-1}}{r-2} + \cdots + \binom{a_t}{t-1}$ sets. In the examples, $4 = \binom{4}{3}$ gives $\binom{4}{2} = 6$, and $5 = \binom{4}{3} + \binom{2}{2}$ gives $\binom{4}{2} + \binom{2}{1} = 8$. This form is how the theorem is usually stated; the Lean statement is the colex form, from which it follows by that count (the count is not part of this entry).

## Why it matters

The theorem is named after Joseph Kruskal (1963) and Gyula Katona (1968); it was found independently by several others, the earliest being Marcel-Paul Schützenberger in 1959. It characterizes exactly which sequences of numbers $(f_0, f_1, \ldots)$ can count the vertices, edges, triangles, … of a simplicial complex. It is a basic tool in extremal set theory: the Erdős–Ko–Rado theorem on intersecting families follows from it, and Lovász's simpler form, "$|\mathcal{A}| = \binom{x}{r}$ implies $|\partial \mathcal{A}| \ge \binom{x}{r-1}$", is used throughout combinatorics.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [UV-compressions](proofs/compression/) | Repeatedly "compress" the family towards the start of the colex order without changing its size and without enlarging its shadow, until it becomes the colex initial segment | mathlib |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (n r : ℕ) (𝒜 𝒞 : Finset (Finset (Fin n))),
    (∀ s ∈ 𝒜, s.card = r) → Finset.Colex.IsInitSeg 𝒞 r → 𝒞.card = 𝒜.card →
      (Finset.shadow 𝒞).card ≤ (Finset.shadow 𝒜).card
```

Read in plain English:

- `∀ (n r : ℕ) (𝒜 𝒞 : Finset (Finset (Fin n)))` "for all $n$, $r$ and all families $\mathcal{A}$, $\mathcal{C}$ of subsets of $\{0, \ldots, n - 1\}$" (`Fin n` is $\{0, \ldots, n - 1\}$, and a `Finset (Finset (Fin n))` is a finite family of its subsets),
- `(∀ s ∈ 𝒜, s.card = r)` "every set in $\mathcal{A}$ has $r$ elements",
- `Finset.Colex.IsInitSeg 𝒞 r` "$\mathcal{C}$ is an initial segment of the colex order on $r$-sets": all its sets have $r$ elements, and with each member it contains every $r$-set that comes earlier in colex order,
- `𝒞.card = 𝒜.card` "$\mathcal{C}$ has as many sets as $\mathcal{A}$" (so $\mathcal{C}$ is the family of the first $|\mathcal{A}|$ $r$-sets in colex),
- `(Finset.shadow 𝒞).card ≤ (Finset.shadow 𝒜).card` "the shadow of $\mathcal{C}$ has at most as many sets as the shadow of $\mathcal{A}$".

Mathlib's `Finset.kruskal_katona` allows $\mathcal{C}$ to be smaller than $\mathcal{A}$; the statement here keeps the usual "same size" form. Mathlib's colex order on `Fin n` is the order described above: of two different sets, the one that does not contain the largest element of their symmetric difference comes first.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Wanted (not in the library yet):** Numerical form of the Kruskal–Katona theorem: if |𝒜| = C(a_r, r) + C(a_(r−1), r − 1) + ⋯ + C(a_t, t) with a_r > a_(r−1) > ⋯ > a_t ≥ t ≥ 1, then |∂𝒜| ≥ C(a_r, r − 1) + ⋯ + C(a_t, t − 1)
- **Wanted (not in the library yet):** Lovász's form: if |𝒜| = C(x, r) for a real x ≥ r, then |∂𝒜| ≥ C(x, r − 1)
- **Wanted (not in the library yet):** Erdős–Ko–Rado theorem: a family of pairwise intersecting r-element subsets of an n-element set, n ≥ 2r, has at most C(n − 1, r − 1) members
- **Wanted (not in the library yet):** Sperner's theorem: an antichain of subsets of an n-element set has at most C(n, ⌊n/2⌋) members
<!-- END GENERATED: connections -->

## Sources

- [Wikipedia: Kruskal–Katona theorem](https://en.wikipedia.org/wiki/Kruskal%E2%80%93Katona_theorem): the numerical form, Lovász's form, the colex order in the proof, Erdős–Ko–Rado, and the history
- [Wikipedia: Lexicographic order, colexicographic order](https://en.wikipedia.org/wiki/Lexicographic_order): the definition of the colex order and its use for the Kruskal–Katona theorem
- [Mathlib: `Combinatorics/SetFamily/KruskalKatona.lean`](https://github.com/leanprover-community/mathlib4/blob/master/Mathlib/Combinatorics/SetFamily/KruskalKatona.lean): the colex form proved here and the proof by compressions
