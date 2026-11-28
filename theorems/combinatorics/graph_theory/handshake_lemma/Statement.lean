module

public import Mathlib

@[expose] public section

namespace Tau.handshake_lemma

/-- The handshake lemma: in a finite simple graph, the degrees of all vertices add up to twice
the number of edges, so in particular the sum of the degrees is even. -/
abbrev statement : Prop :=
  ∀ (V : Type) [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj],
    ∑ v, G.degree v = 2 * G.edgeFinset.card ∧ Even (∑ v, G.degree v)

end Tau.handshake_lemma
