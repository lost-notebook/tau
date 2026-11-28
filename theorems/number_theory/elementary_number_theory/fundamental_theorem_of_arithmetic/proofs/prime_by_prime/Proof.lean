module

public import theorems.number_theory.elementary_number_theory.fundamental_theorem_of_arithmetic.Statement
public import theorems.number_theory.elementary_number_theory.exists_prime_factor.proofs.strong_induction.Proof
public import theorems.number_theory.elementary_number_theory.euclid_lemma.proofs.bezout.Proof

public section

namespace Tau.fundamental_theorem_of_arithmetic

/-- Existence: every `n ≠ 0` is a product of primes. Split off one prime factor
and repeat on what is left (strong induction). -/
private theorem exists_factorization (n : ℕ) (hn : n ≠ 0) :
    ∃ f : Multiset ℕ, (∀ p ∈ f, p.Prime) ∧ f.prod = n := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rcases Nat.lt_or_ge n 2 with h | h
    · -- Step 1: n = 1 is the empty product.
      have h1 : n = 1 := by omega
      exact ⟨0, by simp, by simp [h1]⟩
    · -- Step 2: n ≥ 2 has a prime factor p, so n = p · m with m smaller than n.
      obtain ⟨p, hp, m, rfl⟩ := Tau.exists_prime_factor.strong_induction n h
      have hm0 : m ≠ 0 := by
        rintro rfl
        simp at hn
      have hmlt : m < p * m := by
        have := hp.one_lt
        have := Nat.pos_of_ne_zero hm0
        nlinarith
      -- Step 3: by induction m is a product of primes; add p to the list.
      obtain ⟨f, hf, hfm⟩ := ih m hmlt hm0
      refine ⟨p ::ₘ f, ?_, by simp [hfm]⟩
      intro q hq
      rcases Multiset.mem_cons.mp hq with rfl | hq
      · exact hp
      · exact hf q hq

/-- A prime dividing a product of primes is one of them (Euclid's lemma, repeated). -/
private theorem mem_of_dvd_prod {p : ℕ} (hp : p.Prime) (g : Multiset ℕ)
    (hg : ∀ q ∈ g, q.Prime) (h : p ∣ g.prod) : p ∈ g := by
  induction g using Multiset.induction_on with
  | empty =>
    -- An empty product is 1, and no prime divides 1.
    simp only [Multiset.prod_zero, Nat.dvd_one] at h
    exact absurd h hp.ne_one
  | cons q g ih =>
    rw [Multiset.prod_cons] at h
    -- Step 4: by Euclid's lemma, p divides q or p divides the rest of the product.
    rcases Tau.euclid_lemma.bezout p q g.prod hp h with hq | hrest
    · -- p divides the prime q, so p = q.
      have hqp : q.Prime := hg q (Multiset.mem_cons_self q g)
      rw [(Nat.prime_dvd_prime_iff_eq hp hqp).mp hq]
      exact Multiset.mem_cons_self q g
    · exact Multiset.mem_cons_of_mem (ih (fun r hr => hg r (Multiset.mem_cons_of_mem hr)) hrest)

/-- Uniqueness: two lists of primes with the same product contain the same primes. -/
private theorem unique_factorization (f : Multiset ℕ) :
    ∀ g : Multiset ℕ, (∀ p ∈ f, p.Prime) → (∀ q ∈ g, q.Prime) → f.prod = g.prod → f = g := by
  induction f using Multiset.induction_on with
  | empty =>
    -- Step 5: if f is empty, g's product is 1, so g has no primes either.
    intro g _ hg h
    rw [Multiset.prod_zero] at h
    symm
    rw [Multiset.eq_zero_iff_forall_notMem]
    intro q hq
    have hq1 : q ∣ 1 := h ▸ Multiset.dvd_prod hq
    exact (hg q hq).ne_one (Nat.dvd_one.mp hq1)
  | cons p f ih =>
    intro g hf hg h
    have hp : p.Prime := hf p (Multiset.mem_cons_self p f)
    rw [Multiset.prod_cons] at h
    -- Step 6: p divides f's product, which equals g's product, so p is in g.
    have hpg : p ∈ g := mem_of_dvd_prod hp g hg (h ▸ dvd_mul_right p f.prod)
    -- Step 7: cancel p from both sides and continue with what is left.
    rw [← Multiset.cons_erase hpg] at h ⊢
    rw [Multiset.prod_cons] at h
    have h' : f.prod = (g.erase p).prod := Nat.eq_of_mul_eq_mul_left hp.pos h
    rw [ih (g.erase p) (fun q hq => hf q (Multiset.mem_cons_of_mem hq))
      (fun q hq => hg q (Multiset.mem_of_mem_erase hq)) h']

/-- Proof prime by prime: existence by splitting off prime factors, uniqueness by
cancelling equal primes using Euclid's lemma. -/
theorem prime_by_prime : statement := by
  intro n hn
  obtain ⟨f, hf, hfn⟩ := exists_factorization n hn
  refine ⟨f, ⟨hf, hfn⟩, ?_⟩
  rintro g ⟨hg, hgn⟩
  exact unique_factorization g f hg hf (hgn.trans hfn.symm)

end Tau.fundamental_theorem_of_arithmetic
