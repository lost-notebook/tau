module

public import theorems.combinatorics.graph_theory.handshake_lemma.Statement

public section

namespace Tau.handshake_lemma

open Finset

/-- Proof by double counting: count the ordered pairs `(v, w)` of adjacent vertices once by
their first vertex (giving the sum of the degrees) and once by the edge they lie on (giving two
pairs per edge). -/
theorem double_counting : statement := by
  intro V _ G _
  classical
  -- Step 1: the set `P` of ordered pairs `(v, w)` with `v` adjacent to `w`.
  set P : Finset (V × V) := univ.filter (fun p => G.Adj p.1 p.2) with hP
  -- Step 2: grouping the pairs by their first vertex `v` gives `deg v` pairs for each `v`.
  have hcount1 : P.card = ∑ v, G.degree v := by
    rw [card_eq_sum_card_fiberwise (f := Prod.fst) (t := univ) (fun _ _ => mem_univ _)]
    apply sum_congr rfl
    intro v _
    rw [← G.card_neighborFinset_eq_degree]
    have : P.filter (fun p => p.1 = v) =
        (G.neighborFinset v).map ⟨Prod.mk v, Prod.mk_right_injective v⟩ := by
      ext ⟨x, y⟩
      simp only [hP, mem_filter, mem_univ, true_and, mem_map, SimpleGraph.mem_neighborFinset,
        Function.Embedding.coeFn_mk, Prod.mk.injEq]
      constructor
      · rintro ⟨hxy, rfl⟩; exact ⟨y, hxy, rfl, rfl⟩
      · rintro ⟨w, hw, rfl, rfl⟩; exact ⟨hw, rfl⟩
    rw [this, card_map]
  -- Step 3: grouping the pairs by their edge `{v, w}` gives exactly 2 pairs for each edge.
  have hmaps : Set.MapsTo (fun p : V × V => s(p.1, p.2)) P G.edgeFinset := by
    intro p hp
    simp only [hP, coe_filter, mem_univ, true_and, Set.mem_ofPred_eq] at hp
    simpa using hp
  have hcount2 : P.card = 2 * G.edgeFinset.card := by
    rw [card_eq_sum_card_fiberwise hmaps, mul_comm]
    rw [← smul_eq_mul, ← sum_const]
    apply sum_congr rfl
    intro e he
    induction e using Sym2.ind with
    | h a b =>
      have hab : G.Adj a b := by simpa using he
      have : P.filter (fun p => s(p.1, p.2) = s(a, b)) = {(a, b), (b, a)} := by
        ext ⟨x, y⟩
        simp only [hP, mem_filter, mem_univ, true_and, Sym2.eq_iff, mem_insert,
          mem_singleton, Prod.mk.injEq]
        constructor
        · rintro ⟨_, h⟩; exact h
        · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
          · exact ⟨hab, Or.inl ⟨rfl, rfl⟩⟩
          · exact ⟨hab.symm, Or.inr ⟨rfl, rfl⟩⟩
      rw [this, card_pair]
      intro h
      exact hab.ne (Prod.mk.inj h).1
  -- Step 4: compare the two counts; twice a number is even.
  have hsum : ∑ v, G.degree v = 2 * G.edgeFinset.card := hcount1.symm.trans hcount2
  exact ⟨hsum, ⟨G.edgeFinset.card, by rw [hsum]; ring⟩⟩

end Tau.handshake_lemma
