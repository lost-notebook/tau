module

public import Mathlib

@[expose] public section

namespace Tau.szemeredi_regularity_lemma

/-- Szemerédi's regularity lemma: for every `ε > 0` and every `l` there is a bound `M`, depending
only on `ε` and `l`, such that the vertices of every finite simple graph with at least `l` vertices
can be split into `k` parts with `l ≤ k ≤ M`, whose sizes differ by at most 1 (an
*equipartition*), and such that the partition is `ε`-uniform: at most `ε · k (k − 1)` of the
ordered pairs of different parts fail to be `ε`-uniform.

Mathlib's notions used here: `Finpartition.IsEquipartition` (part sizes differ by at most 1) and
`Finpartition.IsUniform G ε`, which counts the pairs `(U, W)` of different parts that are not
`ε`-uniform in the sense of `SimpleGraph.IsUniform` (every `U' ⊆ U`, `W' ⊆ W` with
`|U'| ≥ ε |U|` and `|W'| ≥ ε |W|` have edge density within `ε` of that of `(U, W)`). -/
abbrev statement : Prop :=
  ∀ ε : ℝ, 0 < ε → ∀ l : ℕ, ∃ M : ℕ,
    ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj],
      l ≤ Fintype.card V →
        ∃ P : Finpartition (Finset.univ : Finset V),
          P.IsEquipartition ∧ l ≤ P.parts.card ∧ P.parts.card ≤ M ∧ P.IsUniform G ε

end Tau.szemeredi_regularity_lemma
