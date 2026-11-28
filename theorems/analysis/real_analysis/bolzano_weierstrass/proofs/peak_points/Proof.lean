module

public import theorems.analysis.real_analysis.bolzano_weierstrass.Statement

public section

namespace Tau.bolzano_weierstrass

open Filter Topology

/-- Every real sequence has a monotone subsequence: one that never goes up, or one that keeps
going up. The proof sorts the indices by whether they are peaks, where `n` is a *peak* when no
later term is bigger than `u n`. -/
theorem exists_monotone_subseq (u : ℕ → ℝ) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ (Antitone (u ∘ φ) ∨ Monotone (u ∘ φ)) := by
  -- Step 1: `n` is a peak when every later term is at most `u n`.
  by_cases hpeaks : ∃ᶠ n in atTop, ∀ m, n < m → u m ≤ u n
  · -- Step 2: infinitely many peaks. Listing them in order gives a subsequence that never
    -- goes up.
    obtain ⟨φ, hφ, hpeak⟩ := Filter.extraction_of_frequently_atTop hpeaks
    refine ⟨φ, hφ, Or.inl ?_⟩
    intro i j hij
    rcases hij.lt_or_eq with h | h
    · exact hpeak i (φ j) (hφ h)
    · rw [h]
  · -- Step 3: finitely many peaks, so after some `N` no index is a peak:
    -- each `n ≥ N` has a later `m` with `u n < u m`.
    rw [Filter.not_frequently, Filter.eventually_atTop] at hpeaks
    obtain ⟨N, hN⟩ := hpeaks
    have hnext : ∀ n, ∃ m, n < m ∧ (N ≤ n → u n < u m) := by
      intro n
      by_cases hn : N ≤ n
      · have h := hN n hn
        push Not at h
        obtain ⟨m, hnm, hum⟩ := h
        exact ⟨m, hnm, fun _ => hum⟩
      · exact ⟨n + 1, Nat.lt_succ_self n, fun h => absurd h hn⟩
    choose next hnext_lt hnext_up using hnext
    -- Start at `N` and keep jumping to a later, bigger term.
    let φ : ℕ → ℕ := fun k => next^[k] N
    have hφ_succ : ∀ k, φ (k + 1) = next (φ k) := fun k =>
      Function.iterate_succ_apply' next k N
    have hφN : ∀ k, N ≤ φ k := by
      intro k
      induction k with
      | zero => exact le_rfl
      | succ k ih => rw [hφ_succ]; exact ih.trans (hnext_lt _).le
    have hφ : StrictMono φ := strictMono_nat_of_lt_succ fun k => by
      rw [hφ_succ]; exact hnext_lt _
    have hup : StrictMono (u ∘ φ) := strictMono_nat_of_lt_succ fun k => by
      simp only [Function.comp_apply]
      rw [hφ_succ]
      exact hnext_up _ (hφN k)
    exact ⟨φ, hφ, Or.inr hup.monotone⟩

/-- Proof with peak points: take a monotone subsequence and use the monotone convergence
theorem, which needs the completeness of the real numbers. -/
theorem peak_points : statement := by
  intro u ⟨M, hM⟩
  -- Steps 1–3: a monotone subsequence.
  obtain ⟨φ, hφ, hmono⟩ := exists_monotone_subseq u
  refine ⟨φ, hφ, ?_⟩
  -- Step 4: the subsequence is bounded, because the whole sequence is.
  have hbdd_above : BddAbove (Set.range (u ∘ φ)) := by
    refine ⟨M, ?_⟩
    rintro _ ⟨k, rfl⟩
    exact (abs_le.mp (hM (φ k))).2
  have hbdd_below : BddBelow (Set.range (u ∘ φ)) := by
    refine ⟨-M, ?_⟩
    rintro _ ⟨k, rfl⟩
    exact (abs_le.mp (hM (φ k))).1
  -- Step 5: monotone convergence. A subsequence that never goes up tends to its greatest
  -- lower bound; one that never goes down tends to its least upper bound.
  rcases hmono with hanti | hmon
  · exact ⟨_, tendsto_atTop_ciInf hanti hbdd_below⟩
  · exact ⟨_, tendsto_atTop_ciSup hmon hbdd_above⟩

end Tau.bolzano_weierstrass
