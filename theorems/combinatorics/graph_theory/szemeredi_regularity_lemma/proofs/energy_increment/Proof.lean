module

public import theorems.combinatorics.graph_theory.szemeredi_regularity_lemma.Statement

public section

namespace Tau.szemeredi_regularity_lemma

/-- Uses Mathlib's `szemeredi_regularity`, proved by the energy increment argument of the README.
Mathlib gives the explicit bound `M = SzemerediRegularity.bound ε l`, a tower of exponentials,
which depends only on `ε` and `l`; the statement only asks that some such bound exists. -/
theorem energy_increment : statement := by
  intro ε hε l
  -- The bound is chosen before the graph: it depends only on `ε` and `l`.
  refine ⟨SzemerediRegularity.bound ε l, fun V _ _ G _ hl => ?_⟩
  exact szemeredi_regularity G hε hl

end Tau.szemeredi_regularity_lemma
