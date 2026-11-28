module

public import theorems.foundations.set_theory.reals_uncountable.Statement

public section

namespace Tau.reals_uncountable

/-- Cantor's diagonal argument for 0–1 sequences: for any list `F 0, F 1, F 2, …` of infinite
sequences of `true`/`false`, the sequence that differs from `F n` at place `n` is not in the
list. -/
theorem diagonal_not_surjective (F : ℕ → (ℕ → Bool)) : ¬ Function.Surjective F := by
  intro hF
  -- The diagonal sequence: flip the `n`-th entry of the `n`-th sequence.
  obtain ⟨k, hk⟩ := hF (fun n => !(F n n))
  -- At place `k` it would have to equal its own flip.
  have h := congrFun hk k
  cases hb : F k k <;> simp [hb] at h

/-- Proof by Cantor's diagonal argument: a 0–1 sequence `d₀, d₁, d₂, …` gives the real number
`d₀ + d₁/3 + d₂/3² + ⋯`, and different sequences give different numbers. A list of all reals
would then give a list of all 0–1 sequences, which the diagonal argument rules out. -/
theorem diagonal_argument : statement := by
  intro h
  -- Step 1: suppose the reals are countable.
  have hR : Countable ℝ := Set.countable_univ_iff.mp h
  -- Step 2: 0–1 sequences correspond to different real numbers (base-3 digits 0 and 1).
  have hinj : Function.Injective (Cardinal.cantorFunction (1 / 3)) :=
    Cardinal.cantorFunction_injective (by norm_num) (by norm_num)
  -- Step 3: so the 0–1 sequences would be countable too, and could be listed.
  have hseq : Countable (ℕ → Bool) := hinj.countable
  obtain ⟨F, hF⟩ := exists_surjective_nat (ℕ → Bool)
  -- Step 4: the diagonal argument shows that no list contains every 0–1 sequence.
  exact diagonal_not_surjective F hF

end Tau.reals_uncountable
