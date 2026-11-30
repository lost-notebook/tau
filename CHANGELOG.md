# Changelog

Every change to Tau, newest first. Format and rules: [`AGENTS.md` → Recording changes](AGENTS.md#recording-changes).

## 2026-11-30: Name Ash310u as creator and copyright holder

- **Type:** docs
- **Changed:** new `NOTICE`; `README.md` (copyright line, credit example, key files), `lakefile.toml` (`NOTICE` added to the licence files)
- **What:** The copyright notice now reads "Ash310u and the Tau contributors" instead of only "the Tau contributors", and names Ash310u as Tau's creator and maintainer. `NOTICE` also gives the contact email already public in the git history. Contributors keep the copyright in their own contributions.
- **Why:** The owner asked to be named. The earlier notice, added the same day, didn't name them. Apache-2.0 requires redistributed versions to keep the applicable notices from `NOTICE`, and CC BY 4.0 requires credit to the named creators.
- **Impact:** Anyone who reuses Tau must now credit Ash310u as each licence requires. The licences and what they cover are unchanged.
- **By:** Owner, via Claude Code

## 2026-11-30: Add licences: Apache-2.0 for code, CC BY 4.0 for content

- **Type:** docs
- **Changed:** new `LICENSE` and `LICENSE-CONTENT`; `README.md`, `CONTRIBUTING.md`, `PLAN.md` (new decision D12, licence removed from the open decisions, Phase 1 item ticked), `lakefile.toml` (licence metadata)
- **What:** Added the official, unmodified texts of Apache-2.0 (`LICENSE`) and CC BY 4.0 (`LICENSE-CONTENT`). The README says what each one covers and how to credit Tau. `CONTRIBUTING.md` says contributions are made under the same licences, and that text or images from CC BY-SA sources must not be copied or adapted. `lakefile.toml` declares Apache-2.0 for the Lean package.
- **Why:** The owner asked for licences that suit this kind of repository. Without one, others had no clear permission to reuse Tau. Code and written content need different licences: Apache-2.0 matches Mathlib, and CC BY 4.0 allows open reuse, including in datasets, with credit. CC BY-SA was the alternative for content, but its share-alike condition would restrict reuse of adapted content. This was already the preferred option in `PLAN.md`.
- **Impact:** Applies to the whole repository. No theorem, proof or metadata changes. Future contributions are made under these terms.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the Riemann hypothesis as a statement (Level 7); Level 7 complete

- **Type:** theorem
- **Changed:** new folder `theorems/number_theory/analytic_number_theory/riemann_hypothesis/` (no `proofs/`) with a figure; generated pages; `basel_problem/README.md` and `dirichlet_primes_in_ap/README.md` (generated connections only); `ROADMAP.md` (7B intro rewritten; RH row → statement only; the status values mention `statement only`); `README.md` (status: Levels 0–7 complete, 82 proven theorems plus 5 statement-only problems); `BACKLOG.md` (whole roadmap built; next: review and new roadmap entries)
- **What:** Added `riemann_hypothesis` with `status: statement_only`: for every complex s with `riemannZeta s = 0`, s not of the form −2(n + 1) and s ≠ 1, the real part of s is 1/2. This is Mathlib's `RiemannHypothesis` unfolded (checked to be the same by `Iff.rfl` in a scratch file outside the repository); the condition s ≠ 1 only removes Mathlib's conventional value at the pole, which is not 0. The README explains the zeta function, the Euler product, the link with ζ(2) = π²/6, trivial zeros, the critical strip and line (figure with the first zeros), the connection with counting primes, the classical partial results, and the November 2026 Lean proof by Levent Alpöge, with its checks, its endorsement by the Lean FRO and the Mathlib Initiative, and the note that it is not yet fully understood by mathematicians. It says clearly that the proof is not part of this library. `related: [basel_problem, dirichlet_primes_in_ap]`. The ROADMAP 7B intro now says that three entries are open problems and two are proved elsewhere but not here. The "Fermat (Levels 2 → 7)" chain was already marked as built in the Fermat's Last Theorem entry.
- **Why:** Last Level 7B entry, approved by the owner. The ROADMAP planned it as an open problem, but both Wikipedia and MathWorld (fetched 2026-11-28) report a Lean proof released on 20 November 2026, so the owner chose a status note that says so. Including that proof is not practical (about 17 million lines; a 76,000-line version exists), and it is not in Mathlib.
- **Impact:** No id change. Nothing `uses` this entry, and validation forbids it. No Lean proof was added. This completes Level 7 (7A: 9 proven; 7B: 5 statement-only) and the whole roadmap: 82 proven theorems plus 5 statement-only entries. If the Alpöge proof (or a shorter one) later reaches Mathlib, this entry could become `proven` with a `mathlib`-style proof. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the Collatz conjecture as a statement (Level 7)

- **Type:** theorem
- **Changed:** new folder `theorems/number_theory/elementary_number_theory/collatz_conjecture/` (no `proofs/`) with a figure; generated pages; `ROADMAP.md` (its 7B row); `README.md` (status: 4 of 5 Level 7B problems added); `BACKLOG.md` (added so far)
- **What:** Added `collatz_conjecture` with `status: statement_only`. `Statement.lean` defines `collatzStep n` = n / 2 if n % 2 = 0, else 3n + 1 (Mathlib has no Collatz map), and states that for every natural number n ≥ 1 some iterate `collatzStep^[k] n` equals 1. n = 0 is excluded because 0 ↦ 0 forever; the division is exact because it is used only for even n. In a scratch file outside the repository, Lean checked by `decide` that 6 reaches 1 in 8 steps, 27 reaches 1 in 111 steps with peak 9232 at step 77, and 0 is a fixed point. The README explains the process with the trajectories of 6 and 27 (figure) and separates what is known (computer check up to 2⁷¹, the 3/4 heuristic, Tao 2019, Krasikov–Lagarias, bounds on cycles, Conway's undecidable generalization) from the open conjecture. It says plainly that there is no proof here.
- **Why:** Fourth Level 7B entry, approved by the owner. Open since 1937.
- **Impact:** No id change. No relations (none planned in the roadmap). Nothing `uses` this entry, and validation forbids it. No Lean proof was added. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the twin prime conjecture as a statement (Level 7)

- **Type:** theorem
- **Changed:** new folder `theorems/number_theory/elementary_number_theory/twin_prime_conjecture/` (no `proofs/`) with a figure; generated pages; `infinitely_many_primes/README.md` (generated connections only); `ROADMAP.md` (its 7B row); `README.md` (status: 3 of 5 Level 7B problems added); `BACKLOG.md` (added so far)
- **What:** Added `twin_prime_conjecture` with `status: statement_only`: the set of natural numbers p with p and p + 2 both prime is infinite. The README lists the first twin pairs, explains the form 6k ± 1, has a number-line figure of the twin pairs up to 100, and separates what is known (bounded gaps: Zhang 2013, Maynard, the Polymath bound 246; Brun's theorem; numerical evidence) from the open conjecture. It says plainly that there is no proof here. `related: [infinitely_many_primes]`, whose statement it strengthens.
- **Why:** Third Level 7B entry, approved by the owner.
- **Impact:** No id change. Nothing `uses` this entry, and validation forbids it. No Lean proof was added. The status note gives the established bounded-gaps bound, 246; the Prime gap source reports unreviewed 2026 claims of smaller bounds, mentioned in the README as claims only. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add Goldbach's conjecture as a statement (Level 7)

- **Type:** theorem
- **Changed:** new folder `theorems/number_theory/elementary_number_theory/goldbach_conjecture/` (no `proofs/`) with a figure; generated pages; `ROADMAP.md` (its 7B row); `README.md` (status: 2 of 5 Level 7B problems added); `BACKLOG.md` (added so far)
- **What:** Added `goldbach_conjecture` with `status: statement_only`: for every natural number n with 2 < n and n even, there are primes p and q (possibly equal) with p + q = n. The README gives a table of decompositions, a bar chart of the number of ways for every even n up to 100, why "greater than 2" and "even" are needed, and what is known (computer check up to 4 × 10¹⁸; almost all even numbers; Chen's theorem; Montgomery–Vaughan; the weak conjecture), kept apart from what is proved. It says plainly that there is no proof here.
- **Why:** Second Level 7B entry, approved by the owner. The conjecture has been open since 1742.
- **Impact:** No id change. No relations (none planned in the roadmap). Nothing `uses` this entry, and validation forbids it. No Lean proof was added. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add Fermat's Last Theorem as a statement (Level 7)

- **Type:** theorem
- **Changed:** new folder `theorems/number_theory/diophantine_equations/fermat_last_theorem/` (no `proofs/`); generated pages; `fermat_last_theorem_four/meta.yaml` and `fermat_last_theorem_three/meta.yaml` (their `wanted` line for the general theorem removed, now satisfied) and their generated connections; `ROADMAP.md` (7B intro says the owner approved the five entries; FLT row → statement only; other 7B rows "needs approval" → "planned"; the Fermat chain marked as built); `README.md` (status: 82 proven theorems, Level 7B in progress, 1 of 5 added); `BACKLOG.md` (Level 7B is the current batch)
- **What:** Added `fermat_last_theorem` with `status: statement_only`: for every natural number n ≥ 3 and all natural numbers a, b, c ≠ 0, aⁿ + bⁿ ≠ cⁿ. It is Mathlib's `FermatLastTheorem` written out (checked to be the same by `Iff.rfl` in a scratch file outside the repository). The README explains the statement with near misses such as 6³ + 8³ = 9³ − 1, why n ≥ 3 and a, b, c ≠ 0 are needed, the history, the route of Wiles's proof through elliptic curves and modularity, and what is formalized (only n = 3 and n = 4, in Mathlib and in this library). It says plainly that there is no proof here. `generalizes: [fermat_last_theorem_three, fermat_last_theorem_four]`.
- **Why:** First Level 7B entry, approved by the owner. Fermat's Last Theorem was proved by Wiles with Taylor (1994–95), but the proof is not formalized in Lean yet; Mathlib's source says a formalization project is underway.
- **Impact:** No id change. Nothing `uses` this entry, and validation forbids it. No Lean proof was added, so `check_axioms.py` has nothing new to check. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Support statement-only entries safely

- **Type:** tooling
- **Changed:** `scripts/validate.py`, `scripts/generate.py`, `AGENTS.md`, `docs/lean-conventions.md`, `templates/theorem/meta.yaml`
- **What:** `validate.py` now requires a `statement_only` entry to have no proofs, no `primary_proof`, no `proofs/` folder and a non-empty `status_note`, and rejects any `uses` link to a statement-only entry. `generate.py` puts a "Statement only: not proven in this library" warning at the top of such a README and marks it "statement only, not proven" in every category and level table. The Lean conventions gain a "Statement-only entries" section, and the template mentions `status_note`.
- **Why:** The owner approved adding the Level 7B problems (Fermat's Last Theorem in general, the Riemann hypothesis, Goldbach, twin primes, Collatz) as statements. They must never be mistaken for proven theorems, and no proof may depend on them.
- **Impact:** No existing entry is affected (all 82 are `proven`).
- **By:** Owner, via Claude Code

## 2026-11-28: Add Roth's theorem on arithmetic progressions (Level 7); Level 7A complete

- **Type:** theorem
- **Changed:** new folder `theorems/combinatorics/combinatorial_structures/roth_theorem_3ap/`; generated pages; `corners_theorem/README.md` (generated connections only); `ROADMAP.md` (its row, with the actual connection, and the "Additive combinatorics (Level 7A)" chain marked as built where it is); `README.md` (status: Levels 0–6 and Level 7A complete, 82 theorems; the five Level 7B problems await the owner's decision); `BACKLOG.md` (Level 7A done; no current batch; 7B still waits for approval)
- **What:** Added `roth_theorem_3ap`: for every real δ > 0 there is N₀ such that for every N ≥ N₀ and every finite set A ⊆ {0, …, N − 1} of natural numbers with δN ≤ |A|, there are a and d > 0 with a, a + d, a + 2d ∈ A. The explanatory Lean proof imports the library's corners theorem: it applies it with density δ/4 to the set B = {(t + a, t) : a ∈ A, 0 ≤ t < N} in the grid of side 2N (|B| = N|A| ≥ (δ/4)(2N)²), and reads the corner's three points on the diagonals x − y = a₃ + d, a₃ + 2d, a₃ as a progression in A (in one order or the other according to the sign of d). Includes a figure of A = {0, 1, 3, 5} turned into B, with the corner giving 1, 3, 5.
- **Why:** Last theorem of the Level 7A roadmap; it completes Level 7A (9 of 9). Built on the `level-5` branch.
- **Impact:** No id change. The planned connection `special case of corners_theorem` becomes `uses: [corners_theorem]` (a real import; Roth's theorem is a consequence of the corners theorem rather than literally a special case), so the link `corners_theorem` → `roth_theorem_3ap` of the "Additive combinatorics" chain is built and verified; the link from `szemeredi_regularity_lemma` stays `related` (see the corners theorem entry), and `ROADMAP.md` says so. Statement choice: the finitary form with a threshold N₀ for each density δ, equivalent to r₃(N) = o(N) as the README explains. Mathlib's `roth_3ap_theorem_nat` is not used. Level 7B (five statement-only problems) was not started and still waits for the owner's approval. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the Kruskal–Katona theorem (Level 7)

- **Type:** theorem
- **Changed:** new folder `theorems/combinatorics/enumerative_combinatorics/kruskal_katona/`; generated pages; `ROADMAP.md` (its row); `README.md` (81 theorems)
- **What:** Added `kruskal_katona`: for all n, r and families 𝒜, 𝒞 of subsets of Fin n, if every set of 𝒜 has r elements, 𝒞 is an initial segment of the colex order on r-sets (`Finset.Colex.IsInitSeg 𝒞 r`) and |𝒞| = |𝒜|, then |∂𝒞| ≤ |∂𝒜| (`Finset.shadow`). The README explains shadows and the colex order with examples, states the numerical (cascade) form and how it relates to the colex form, and sketches the proof by UV-compressions (compressions keep the size, move the family earlier in colex and, applied with the smallest possible |U|, do not enlarge the shadow; a family compressed for all useful pairs is an initial segment). Includes a figure of the colex order on 2-sets and two families of four 2-sets with shadows of size 4 and 5. The Lean proof applies Mathlib's `Finset.kruskal_katona`.
- **Why:** Next Level 7A theorem of the roadmap. Built on the `level-5` branch.
- **Impact:** No id change. No planned connections. Style is `mathlib`, stated at the top of the proof README, which marks the shadow estimate as sketched. Statement choice: the colex form with |𝒞| = |𝒜| (Mathlib allows |𝒞| ≤ |𝒜|); the numerical cascade form and Lovász's form are listed under `wanted`. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the corners theorem (Level 7)

- **Type:** theorem
- **Changed:** new folder `theorems/combinatorics/combinatorial_structures/corners_theorem/`; generated pages; `szemeredi_regularity_lemma/README.md` (generated connections only); `ROADMAP.md` (its row); `README.md` (80 theorems)
- **What:** Added `corners_theorem`: for every real δ > 0 there is N₀ such that for every N ≥ N₀ and every finite set A ⊆ {0, …, N − 1}² of integer points with δN² ≤ |A|, there are integers x, y, d with d ≠ 0 and (x, y), (x + d, y), (x, y + d) ∈ A. The README explains Solymosi's proof (the graph of vertical, horizontal and diagonal lines, in which every edge lies in exactly one triangle when A is corner-free, and the triangle removal lemma, outlined from the regularity lemma). The Lean proof applies Mathlib's `corners_theorem_nat` with N₀ = `cornersTheoremBound (δ / 9)` to the copy of A in ℕ × ℕ, and turns Mathlib's corner (x₁, y₁), (x₁, y₂), (x₂, y₁) with x₁ + y₂ = x₂ + y₁, x₁ ≠ x₂ into the form of the statement. Includes a figure of a corner and the three lines through it.
- **Why:** Next Level 7A theorem of the roadmap, the middle of the "Additive combinatorics" chain. Built on the `level-5` branch.
- **Impact:** No id change. Planned connection `related: [szemeredi_regularity_lemma]` kept as related, not `uses`: Mathlib's triangle removal lemma relies on Mathlib's own regularity lemma, so the Lean proof cannot import the library's. Style is `mathlib`, stated at the top of the proof README. Statement choice: Wikipedia's version with d ≠ 0 (the d > 0 version is listed under `wanted`), in the grid {0, …, N − 1}² with integer coordinates, and with an existential threshold N₀ instead of Mathlib's explicit one. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add Szemerédi's regularity lemma (Level 7)

- **Type:** theorem
- **Changed:** new folder `theorems/combinatorics/graph_theory/szemeredi_regularity_lemma/`; generated pages; `ROADMAP.md` (its row); `README.md` (79 theorems)
- **What:** Added `szemeredi_regularity_lemma`: for every real ε > 0 and natural number l there is M such that for every finite simple graph G on a vertex type V with l ≤ |V|, there is a partition P of the vertices that is an equipartition, has between l and M parts, and is ε-uniform in Mathlib's sense (`Finpartition.IsUniform`: at most ε · k(k − 1) ordered pairs of different parts fail `SimpleGraph.IsUniform`). The README explains every parameter, compares this with the textbook version (size-weighted bad pairs, "at least M vertices"), and sketches the energy increment proof (energy between 0 and 1, refinement along witnesses of non-uniformity raises it by ε⁵/4, at most 4/ε⁵ rounds, tower-type bound). Includes a figure of an ε-uniform equipartition with the definition of an ε-uniform pair. The Lean proof picks M = `SzemerediRegularity.bound ε l` and applies Mathlib's `szemeredi_regularity`.
- **Why:** Next Level 7A theorem of the roadmap, the start of the "Additive combinatorics" chain. Built on the `level-5` branch.
- **Impact:** No id change. No planned connections. Style is `mathlib`, stated at the top of the proof README, which marks the proof as a sketch. Statement choice: Mathlib's equipartition version with the bound quantified before the graph, so M depends only on ε and l; this is equivalent to the usual statements up to changing constants, as the README explains. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the Cauchy–Davenport theorem (Level 7)

- **Type:** theorem
- **Changed:** new folder `theorems/combinatorics/combinatorial_structures/cauchy_davenport/`; generated pages; `erdos_ginzburg_ziv/README.md` (generated connections only); `ROADMAP.md` (its row); `README.md` (78 theorems)
- **What:** Added `cauchy_davenport`: for every prime p and nonempty finite sets A, B ⊆ ZMod p, min p (|A| + |B| − 1) ≤ |A + B| (pointwise sum). The explanatory Lean proof is Davenport's: strong induction on |B|; the cases A + B = everything and |B| = 1; a shift c = e − b₀ with some b + c ∉ A, which exists because otherwise A would be closed under adding a nonzero d and so be everything (p prime); the transform A′ = A ∪ (B + c), B′ = {b ∈ B | b + c ∈ A}, with |A′| + |B′| = |A| + |B|, |B′| < |B| and A′ + B′ ⊆ A + B. Includes a figure of the sets and one transform modulo 7.
- **Why:** Next Level 7A theorem of the roadmap. Built on the `level-5` branch.
- **Impact:** No id change. Planned connection `related: [erdos_ginzburg_ziv]` kept (Wikipedia notes that Cauchy–Davenport implies Erdős–Ginzburg–Ziv; the library's EGZ proof does not use it). Mathlib's `ZMod.cauchy_davenport` (DeVos's general proof) is not used. Sources include an arXiv preprint (history) and the Mathlib source file (the transform method), both on the allowlist. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the Erdős–Ginzburg–Ziv theorem (Level 7)

- **Type:** theorem
- **Changed:** new folder `theorems/combinatorics/combinatorial_structures/erdos_ginzburg_ziv/`; generated pages; `pigeonhole_principle/README.md` and `fermat_little_theorem/README.md` (generated connections only); `ROADMAP.md` (its row, with the actual connections); `README.md` (77 theorems)
- **What:** Added `erdos_ginzburg_ziv`: for every natural number n > 0 and every list a : Fin (2n − 1) → ℤ, there is a set t of exactly n positions with n ∣ ∑ i ∈ t, a i. The README explains the standard proof: for a prime p, the Chevalley–Warning theorem applied to Σ xᵢ^(p−1) and Σ aᵢ xᵢ^(p−1) gives a non-trivial common zero, whose support has p elements; then the cases m and n combine into mn by extracting 2n − 1 disjoint blocks of size m. Includes the sharpness example (n − 1 zeros and n − 1 ones) and a figure of the step from 2 and 3 to 6. The Lean proof applies Mathlib's `Int.erdos_ginzburg_ziv` to all positions.
- **Why:** Next Level 7A theorem of the roadmap. Built on the `level-5` branch.
- **Impact:** No id change. Planned connection `related: [pigeonhole_principle]` kept, and `fermat_little_theorem` added as related (the prime case uses xᵖ⁻¹ = 1 for x ≠ 0). Style is `mathlib`, stated at the top of the proof README; the Chevalley–Warning theorem is listed under `wanted`. Statement choice: integers indexed by positions, so repeated values count separately; the hypothesis 0 < n avoids the truncated subtraction 2 · 0 − 1 = 0. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the Ax–Grothendieck theorem (Level 7)

- **Type:** theorem
- **Changed:** new folder `theorems/geometry/algebraic_geometry/ax_grothendieck/`; generated pages; `ROADMAP.md` (its row); `README.md` (76 theorems)
- **What:** Added `ax_grothendieck`: for every algebraically closed field K, every n and every n polynomials p 0, …, p (n − 1) in n variables over K, if the polynomial map x ↦ (i ↦ p i evaluated at x) from Kⁿ to Kⁿ is injective, then it is surjective. The README explains Ax's proof (finite fields by counting, the algebraic closure of 𝔽_p as a union of finite fields, one first-order sentence for each n and degree bound, completeness of the theory of algebraically closed fields of characteristic p, and the Lefschetz principle for characteristic 0), with a figure of the four stages and a table showing that the conclusion fails over ℚ. The Lean proof applies Mathlib's `ax_grothendieck_univ`.
- **Why:** Next Level 7A theorem of the roadmap. Built on the `level-5` branch.
- **Impact:** No id change. No planned connections. Style is `mathlib`, stated at the top of the proof README, which also says that the two model-theoretic facts (completeness of ACF_p, compactness) are used but not proved there. Statement choice: every algebraically closed field rather than only ℂ (ℂ is the main example; the README points to the fundamental theorem of algebra for `IsAlgClosed ℂ`). Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add Fermat's Last Theorem for n = 3 (Level 7)

- **Type:** theorem
- **Changed:** new folder `theorems/number_theory/diophantine_equations/fermat_last_theorem_three/`; generated pages; `fermat_last_theorem_four/README.md` (generated connections only); `ROADMAP.md` (its row); `README.md` (75 theorems)
- **What:** Added `fermat_last_theorem_three`: for all natural numbers a, b, c that are nonzero, a³ + b³ ≠ c³. The README explains the proof that Mathlib formalizes: cubes modulo 9 when 3 divides none of a, b, c, and otherwise a descent in the Eisenstein integers ℤ[ω] on the number of factors λ = ω − 1 in c, for the equation a³ + b³ = u c³ with a unit u (factor into (a + b)(a + ωb)(a + ω²b), each factor a unit times a cube, the relation (a + b) + ω(a + ωb) + ω²(a + ω²b) = 0, and the fact that only the units ±1 are congruent to an integer modulo 3). Case 2 is marked as a sketch. The Lean proof applies Mathlib's `fermatLastTheoremThree`. Includes a figure of the Eisenstein integer lattice with its units and λ.
- **Why:** Next Level 7A theorem of the roadmap. Built on the `level-5` branch.
- **Impact:** No id change. Planned connection `related: [fermat_last_theorem_four]` kept. Style is `mathlib`, stated at the top of the proof README. Fermat's Last Theorem in general (7B) stays under `wanted`. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add Fermat's Last Theorem for n = 4 (Level 7)

- **Type:** theorem
- **Changed:** new folder `theorems/number_theory/diophantine_equations/fermat_last_theorem_four/` (the first Level 7 theorem); generated pages (including the new `levels/level-7.md`); `pythagorean_theorem/README.md` (generated connections only); `ROADMAP.md` (its row); `README.md` (status: Level 7 in progress, 74 theorems)
- **What:** Added `fermat_last_theorem_four`: for all natural numbers a, b, c that are nonzero, a⁴ + b⁴ ≠ c⁴. The explanatory Lean proof is Fermat's infinite descent, carried out in the file: it reduces to x⁴ + y⁴ = z² over the integers, proves by strong induction on |z| that there is no solution with x, y ≠ 0 (removing a common prime factor, normalizing x odd and z > 0, then parametrizing the primitive Pythagorean triples (x², y², z) and (x, n, m) and using that coprime factors of a square are squares up to sign to get j⁴ + k⁴ = i² with |i| < z). Includes a flow-chart figure of one descent step.
- **Why:** First theorem of the Level 7A roadmap (research results with complete Lean proofs). Built on the `level-5` branch.
- **Impact:** No id change. Planned connection `related: [pythagorean_theorem]` kept as planned (the proof uses Mathlib's classification of Pythagorean triples, not the library's Pythagorean theorem). Mathlib building blocks: `PythagoreanTriple.coprime_classification'` and `Int.sq_of_gcd_eq_one`; Mathlib's own `fermatLastTheoremFour` is not used. Fermat's Last Theorem in general (7B, awaiting the owner's approval) is listed under `wanted`. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the Picard–Lindelöf theorem (Level 6); Level 6 complete

- **Type:** theorem
- **Changed:** new folder `theorems/analysis/differential_equations/picard_lindelof/` (the first theorem under `differential_equations`); generated pages (including the new `categories/differential_equations.md`); `banach_fixed_point_theorem/README.md` (generated connections only); `ROADMAP.md` (its row, with the actual connection, and the "Fixed points" chain marked as built); `README.md` (status: Levels 0–6 complete, 73 theorems); `BACKLOG.md` (Level 6 done; the current batch is now Level 7A, and 7B still waits for the owner's approval)
- **What:** Added `picard_lindelof`: for a Banach space E and f : ℝ → E → E that is K-Lipschitz in x, continuous in t and bounded by L on [t₀ − ε, t₀ + ε] × closedBall x₀ a with L · ε ≤ a, there is a curve α with α t₀ = x₀ that stays in the ball and has derivative f t (α t) within the interval, and every other such curve equals α on the interval. The explanatory Lean proof packages the hypotheses as Mathlib's `IsPicardLindelof`, takes Mathlib's complete space of L-Lipschitz curves and Picard map (`ODE.FunSpace.next`) with the estimate that some iterate Tⁿ is a contraction, gets the fixed point of Tⁿ from the library's Banach fixed-point theorem, shows that it is fixed by T, checks the derivative with the fundamental theorem of calculus, and proves uniqueness on each side of t₀ with Mathlib's Grönwall-based `ODE_solution_unique_of_mem_Icc_right`/`_left`. Includes a figure of the box with the cone of slopes ±L, and of the Picard iterates for x′ = 1 + x² approaching tan t.
- **Why:** Last theorem of group 2 of the Level 6 roadmap; it completes Level 6 (19 of 19). Built on the `level-5` branch.
- **Impact:** No id change. The planned connection `related: [banach_fixed_point_theorem]` becomes `uses: [banach_fixed_point_theorem]` (a real import), so the "Fixed points (Level 6)" chain `banach_fixed_point_theorem` → `picard_lindelof` is built and verified; `ROADMAP.md` records this. Statement choice: the local theorem on a time interval of length 2ε fixed in advance through L · ε ≤ a (as in the rectangle form with Mh ≤ k), in a Banach space; uniqueness is stated among solutions that stay in the ball (that solutions cannot leave it is listed under `wanted`). The complete space of curves, the contraction estimate, the fundamental theorem of calculus and Grönwall's inequality are Mathlib building blocks; the README's table says so. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the strong law of large numbers (Level 6)

- **Type:** theorem
- **Changed:** new folder `theorems/probability_statistics/probability/strong_law_of_large_numbers/` (the first theorem under `probability`); generated pages (including the new `categories/probability.md`); `ROADMAP.md`; `README.md`
- **What:** Added `strong_law_of_large_numbers`: on a probability space, for real random variables X 0, X 1, … with X 0 integrable, X i and X j independent for all i ≠ j, and every X i identically distributed with X 0, almost surely (X 0 + ⋯ + X (n − 1)) / n → ∫ X 0 dμ. The README explains Etemadi's proof (reduction to nonnegative variables, truncation at level n, Chebyshev's inequality and the Borel–Cantelli lemma along ⌊cᵐ⌋, filling the gaps by monotonicity), with a figure of simulated running averages of die rolls. The Lean proof applies Mathlib's `ProbabilityTheory.strong_law_ae_real`.
- **Why:** Next Level 6 theorem of the roadmap (group 2). Built on the `level-5` branch.
- **Impact:** No id change. No planned connections. Style is `mathlib`, stated at the top of the proof README. Statement choice: Etemadi's version with **pairwise** independence, which is what Mathlib proves; it is stronger than the textbook i.i.d. version (mutual independence) and contains it, as the README explains. The statement keeps a probability measure, which Mathlib's theorem does not need. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the Hahn–Banach theorem (Level 6)

- **Type:** theorem
- **Changed:** new folder `theorems/analysis/functional_analysis/hahn_banach_theorem/` (the first theorem with `functional_analysis` as its primary area); generated pages; `ROADMAP.md`; `README.md`
- **What:** Added `hahn_banach_theorem`: for 𝕜 = ℝ or ℂ (`RCLike`), a normed space E over 𝕜, a subspace p and a continuous linear functional f : p →L[𝕜] 𝕜, there is g : E →L[𝕜] 𝕜 with g x = f x on p and ‖g‖ = ‖f‖. The README explains the proof: domination by N(x) = ‖f‖ ‖x‖, the one-dimensional extension with a value between a supremum and an infimum, Zorn's lemma, the complex case through real parts g(x) = U(x) − i U(ix), and the norm. The Lean proof sets up N, applies Mathlib's dominated extension theorem `Module.Dual.exists_extension_of_le_seminorm`, and proves continuity and the norm equality. Includes a figure of the norm-preserving extensions of f(x, 0) = x for the norm |x| + |y|.
- **Why:** Next Level 6 theorem of the roadmap (group 2). Built on the `level-5` branch.
- **Impact:** No id change. No planned connections. Style is `mathlib`, stated at the top of the proof README (Steps 2–4 come from Mathlib). Statement choice: the norm-preserving version for real and complex normed spaces; the dominated (sublinear) version and the separation theorem are listed under `wanted`. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add Tychonoff's theorem (Level 6)

- **Type:** theorem
- **Changed:** new folder `theorems/topology/general_topology/tychonoff_theorem/`; generated pages; `heine_borel/README.md` (generated connections only); `ROADMAP.md`; `README.md`
- **What:** Added `tychonoff_theorem`: for every index type ι and family of compact topological spaces X i, the product `(i : ι) → X i` with the product topology is a compact space. The explanatory Lean proof is the ultrafilter proof: compactness means every ultrafilter converges (`isCompact_iff_ultrafilter_le_nhds`); the image of an ultrafilter on the product under each coordinate map converges to some x i in the compact X i; with all x i chosen, the ultrafilter converges to x because the product neighbourhood filter is generated coordinatewise (`nhds_pi`, `Filter.le_pi`). It does not use Mathlib's `Pi.compactSpace` or `isCompact_univ_pi`. Includes a figure of a basic neighbourhood in the Hilbert cube, drawn in parallel coordinates.
- **Why:** Next Level 6 theorem of the roadmap (group 2). Built on the `level-5` branch.
- **Impact:** No id change. Confirms the planned connection `related: [heine_borel]`. Statement choice: an arbitrary index type and the `CompactSpace` class (compactness of the whole space, which Mathlib defines with filters and proves equivalent to the open cover definition; the README explains this). Since Mathlib has `Pi.compactSpace` as an instance, the statement could be closed by `inferInstance`; the proof does not do so. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the Baire category theorem (Level 6)

- **Type:** theorem
- **Changed:** new folder `theorems/topology/general_topology/baire_category_theorem/`; generated pages; `reals_uncountable/README.md` (generated connections only); `ROADMAP.md`; `README.md`
- **What:** Added `baire_category_theorem`: for a complete metric space X and a sequence U n of open dense subsets, the intersection ⋂ n, U n is dense. The explanatory Lean proof is the nested-ball argument: inside a ball B(x, ε), it chooses (by recursion with a choice function) closed balls each lying in the previous open ball and in the next U n, with radii at least halving; the centres form a Cauchy sequence whose limit lies in every closed ball, hence in B(x, ε) and in every U n. It does not use Mathlib's `BaireSpace` instance or `dense_iInter_of_isOpen`. Includes a figure of nested closed balls avoiding lines removed from the plane.
- **Why:** Next Level 6 theorem of the roadmap (group 2). Built on the `level-5` branch.
- **Impact:** No id change. Confirms the planned connection `related: [reals_uncountable]` (no import: the uncountability of complete metric spaces without isolated points is listed under `wanted`). Statement choice: the textbook form for complete metric spaces and sets indexed by ℕ; the locally compact Hausdorff form is listed under `wanted`. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the Banach fixed-point theorem (Level 6)

- **Type:** theorem
- **Changed:** new folder `theorems/topology/general_topology/banach_fixed_point_theorem/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** Added `banach_fixed_point_theorem`: for a nonempty complete metric space X, a map T : X → X and a real K with 0 ≤ K < 1 and dist (T x) (T y) ≤ K · dist x y, there is a point p with T p = p, every fixed point equals p, and the iterates T^[n] x₀ of every x₀ tend to p. The explanatory Lean proof follows the iteration argument: consecutive iterates are at most dist x₀ (T x₀) · Kⁿ apart (induction), so they form a Cauchy sequence (`cauchySeq_of_le_geometric`), whose limit is fixed because T is continuous; two fixed points satisfy dist ≤ K · dist, so they coincide. It does not use Mathlib's `ContractingWith.exists_fixedPoint`. Includes a cobweb figure of the iteration of cos x on [0, 1].
- **Why:** Next Level 6 theorem of the roadmap (group 2), the first link of the "Fixed points" chain. Built on the `level-5` branch.
- **Impact:** No id change. No planned connections; the Picard–Lindelöf theorem is planned to build on it. Statement choice: existence, uniqueness and convergence of the iterates from every starting point, with the contraction condition written with distances; the error estimate is listed under `wanted`. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the dominated convergence theorem (Level 6)

- **Type:** theorem
- **Changed:** new folder `theorems/analysis/measure_theory/dominated_convergence_theorem/` (the first theorem under `measure_theory`); generated pages (including the new `categories/measure_theory.md`); `ROADMAP.md`; `README.md`
- **What:** Added `dominated_convergence_theorem`: on any measure space, if measurable real functions F n converge almost everywhere to f and |F n x| ≤ g x almost everywhere for every n, with g integrable, then f is integrable, ∫ |F n − f| → 0 and ∫ F n → ∫ f. The README explains the proof with Fatou's lemma applied to 2g − |fₙ − f|, and the spikes n on (0, 1/n] showing why the bound is needed (with a figure). The Lean proof checks that f is dominated and integrable, and applies Mathlib's `MeasureTheory.tendsto_integral_of_dominated_convergence` to F n and to |F n − f| (bound 2g).
- **Why:** Next Level 6 theorem of the roadmap (group 2). Built on the `level-5` branch.
- **Impact:** No id change. No planned connections. Style is `mathlib`, stated at the top of the proof README. Statement choice: real functions, measurable F n, almost-everywhere convergence and domination; the conclusion includes "f is integrable", so that ∫ f is not Mathlib's junk value 0 for non-integrable functions, and the L¹ convergence ∫ |F n − f| → 0. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add Liouville's theorem (Level 6)

- **Type:** theorem
- **Changed:** new folder `theorems/analysis/complex_analysis/liouville_theorem/`; generated pages; `cauchy_integral_formula/README.md` and `fundamental_theorem_of_algebra/README.md` (generated connections only); `fundamental_theorem_of_algebra/meta.yaml` (`wanted` line for Liouville's theorem removed); `ROADMAP.md` (its row, with the actual connections); `README.md`
- **What:** Added `liouville_theorem`: a function f : ℂ → ℂ that is complex differentiable everywhere and satisfies ‖f z‖ ≤ M for all z has f a = f b for all a, b. The explanatory Lean proof imports the library's Cauchy integral formula: on a circle |z| = R with |a|, |b| ≤ R/2, subtracting the formulas at a and b gives 2πi (f a − f b) = ∮ f(z)(a − b)/((z − a)(z − b)) dz, whose size is at most 2πR · M|a − b|/(R/2)², so |f a − f b| ≤ 4M|a − b|/R for every large R. It does not use Mathlib's `Differentiable.apply_eq_apply_of_bounded`. Includes a figure of the two points and the large circle.
- **Why:** Next Level 6 theorem of the roadmap (group 2). Built on the `level-5` branch.
- **Impact:** No id change. The planned connection `related: [cauchy_integral_formula]` becomes `uses: [cauchy_integral_formula]` (a real import); `related: [fundamental_theorem_of_algebra]` is kept. `ROADMAP.md` records this. Removed the now satisfied `wanted` entry for Liouville's theorem from `fundamental_theorem_of_algebra` (owner's rule: a theorem's commit removes the `wanted` lines it fulfils). Statement choice: values in ℂ with an explicit bound M, the textbook form; Mathlib's version for values in any complex normed space is mentioned in the README. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add Cauchy's integral formula (Level 6)

- **Type:** theorem
- **Changed:** new folder `theorems/analysis/complex_analysis/cauchy_integral_formula/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** Added `cauchy_integral_formula`: for f : ℂ → ℂ continuous on the closed disc `closedBall c R` and complex differentiable on the open disc `ball c R`, and w in the open disc, `∮ z in C(c, R), f z / (z - w) = 2πi · f w`. The explanatory Lean proof applies Cauchy's integral theorem (Mathlib's `Complex.circleIntegral_eq_zero_of_differentiable_on_off_countable`, with the one exceptional point w) to the difference quotient `dslope f w`, splits the integral on the circle, and uses ∮ (z − w)⁻¹ = 2πi (`circleIntegral.integral_sub_inv_of_mem_ball`). It does not use Mathlib's statement of the formula. Includes a figure of the disc, the point w and the segment z − w.
- **Why:** First theorem of group 2 (analysis, topology and probability) of the Level 6 roadmap. Built on the `level-5` branch.
- **Impact:** No id change. No planned connections; Liouville's theorem will use this theorem. Statement choice: the textbook version for a disc (continuous on the closed disc, differentiable inside), with values in ℂ; Mathlib's stronger form with countably many exceptional points is mentioned in the README. Cauchy's integral theorem and ∮ (z − w)⁻¹ = 2πi are Mathlib building blocks, explained in the proof README. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add Dirichlet's theorem on primes in arithmetic progressions (Level 6)

- **Type:** theorem
- **Changed:** new folder `theorems/number_theory/analytic_number_theory/dirichlet_primes_in_ap/` (the first theorem under `analytic_number_theory`); generated pages (including the new `categories/analytic_number_theory.md`); `infinitely_many_primes` and `infinitely_many_primes_3_mod_4` (`meta.yaml`: `wanted` line for Dirichlet's theorem removed; `README.md`: generated connections only); `ROADMAP.md` (its row, with the added connection); `README.md`
- **What:** Added `dirichlet_primes_in_ap`: for natural numbers a and d with 1 ≤ d and `Nat.Coprime a d`, the set `{p | p.Prime ∧ p % d = a % d}` is infinite. The README explains Dirichlet's proof in outline (characters and their orthogonality, Euler products and −L'/L, the pole of the trivial character's L-function, non-vanishing of the others on re s ≥ 1, divergence of the sum of log p / p over the class), with a table of the primes by last digit. The Lean proof applies Mathlib's `Nat.infinite_setOfPred_prime_and_eq_mod` and translates "coprime" into "unit in `ZMod d`" and `(p : ZMod d) = a` into `p % d = a % d`.
- **Why:** Last theorem of group 1 of the Level 6 roadmap. Built on the `level-5` branch. Level 6 is not complete: group 2 (analysis, topology and probability) follows.
- **Impact:** No id change. Confirms the planned connection `generalizes: [infinitely_many_primes_3_mod_4]` and adds `generalizes: [infinitely_many_primes]` (the case d = 1); `ROADMAP.md` records both. Removed the now satisfied `wanted` entries for Dirichlet's theorem from `infinitely_many_primes` and `infinitely_many_primes_3_mod_4` (owner's rule: a theorem's commit removes the `wanted` lines it fulfils); their other `wanted` lines (primes 4k + 1, 6k + 5) are kept, since they ask for separate elementary proofs. Style is `mathlib`, stated at the top of the proof README. Statement choice: the set of primes with `p % d = a % d`, in the same form as `infinitely_many_primes_3_mod_4`. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add Lagrange's four-square theorem (Level 6)

- **Type:** theorem
- **Changed:** new folder `theorems/number_theory/diophantine_equations/lagrange_four_squares/`; generated pages (including the new `techniques/infinite_descent.md`); `fermat_two_squares/README.md` (generated connections only); `ROADMAP.md`; `README.md`
- **What:** Added `lagrange_four_squares`: every natural number n is a² + b² + c² + d² with natural a, b, c, d. The explanatory Lean proof is Lagrange's descent: Euler's four-square identity (written so that equal arguments give (Σ, 0, 0, 0)) reduces the theorem to primes by induction over the factorization (`Nat.recOnMul`); for an odd prime p, Mathlib's `Int.exists_sq_add_sq_add_one_eq_mul` gives a first multiple kp (0 < k < p), and for the smallest such multiple mp the even case halves by pairing parities, while the odd case reduces the xᵢ modulo m (`ZMod.valMinAbs`), applies Euler's identity and divides by m² to get rp with 0 < r < m. It does not use Mathlib's `Nat.sum_four_squares` or `Nat.Prime.sum_four_squares`. No diagram; the README has a table of examples and works the descent through for p = 17.
- **Why:** Next Level 6 theorem of the roadmap (group 1). Built on the `level-5` branch.
- **Impact:** No id change. Confirms the planned connection `related: [fermat_two_squares]`. The first multiple a² + b² + 1 = kp is taken from Mathlib as a building block (the README explains its pigeonhole proof); everything else is proved in the file. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add Fermat's theorem on sums of two squares (Level 6)

- **Type:** theorem
- **Changed:** new folder `theorems/number_theory/diophantine_equations/fermat_two_squares/` (the first theorem under `diophantine_equations`); generated pages (including the new `categories/diophantine_equations.md` and `techniques/pigeonhole.md`); `wilson_theorem/README.md`, `pigeonhole_principle/README.md` and `infinitely_many_primes_3_mod_4/README.md` (generated connections only); `ROADMAP.md` (its row, with the actual connections); `README.md`
- **What:** Added `fermat_two_squares`: for every prime p, `p % 4 ≠ 3 ↔ ∃ a b : ℕ, a ^ 2 + b ^ 2 = p`. The explanatory Lean proof is Thue's: for p = 4k + 1, x = (2k)! satisfies x² ≡ −1 (mod p) by the library's Wilson's theorem (pairing the factors of (4k)!); with s = ⌊√p⌋, the library's pigeonhole principle applied to (u, v) ↦ u − xv on {0, …, s}² finds a = u − u', b = v − v' with a ≡ xb, so p ∣ a² + b² < 2p and a² + b² = p. The converse checks squares modulo 4. It does not use Mathlib's `Nat.Prime.sq_add_sq` (Gaussian integers). Includes a figure of the pigeonhole step for p = 13.
- **Why:** Next Level 6 theorem of the roadmap (group 1). Built on the `level-5` branch.
- **Impact:** No id change. The planned connections were `related` to `infinitely_many_primes_3_mod_4` and `wilson_theorem`; the proof makes `wilson_theorem` a real `uses` (import) and adds `uses: [pigeonhole_principle]` (import); `related: [infinitely_many_primes_3_mod_4]` is kept. `ROADMAP.md` records this. Statement choice: both directions ("if and only if"), stronger than the roadmap's one-direction wording, as in the textbook statement for primes. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add Hall's marriage theorem (Level 6)

- **Type:** theorem
- **Changed:** new folder `theorems/combinatorics/combinatorial_structures/hall_marriage_theorem/` (the first theorem under `combinatorial_structures`); generated pages (including the new `categories/combinatorial_structures.md`); `pigeonhole_principle/README.md` (generated connections only); `ROADMAP.md`; `README.md`
- **What:** Added `hall_marriage_theorem`: for a finite index type ι, a type α with decidable equality and finite sets t i ⊆ α, Hall's condition (∀ s, #s ≤ #(s.biUnion t)) holds if and only if there is an injective f with f i ∈ t i for all i. The explanatory Lean proof shrinks the sets: by strong induction on the total size ∑ #(t i), if every set is a singleton the elements are distinct by Hall's condition for pairs; otherwise a set with two elements a₁ ≠ a₂ loses one of them while keeping Hall's condition, by the count |U₁ ∪ U₂| + |U₁ ∩ U₂| = |U₁| + |U₂| applied to the two would-be violations. It does not use Mathlib's `Finset.all_card_le_biUnion_card_iff_exists_injective`. Includes a figure of four sets and a choice of distinct representatives.
- **Why:** Next Level 6 theorem of the roadmap (group 1). Built on the `level-5` branch.
- **Impact:** No id change. Confirms the planned connection `related: [pigeonhole_principle]` (no import: the necessity direction is a direct count). Statement choice: indexed families of finite sets with a finite index type, as in the textbook; the graph form is explained in the README. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the spectral theorem (Level 6)

- **Type:** theorem
- **Changed:** new folder `theorems/algebra/linear_algebra/spectral_theorem/` (the first theorem listed under `functional_analysis`); generated pages (including the new `categories/functional_analysis.md`); `cayley_hamilton/README.md` (generated connections only); `ROADMAP.md`; `README.md`
- **What:** Added `spectral_theorem`: for 𝕜 = ℝ or ℂ (`RCLike`), a finite-dimensional inner product space E over 𝕜 and a symmetric linear map T : E → E, there are an orthonormal basis b of E indexed by `Fin (finrank 𝕜 E)` and real numbers μ with T (b i) = μ i • b i. The README explains the proof with orthogonal eigenspaces: eigenvalues are real, eigenspaces are perpendicular, an eigenvector exists at the maximum of ⟨Tx, x⟩ on the unit sphere, so the perpendicular complement of all eigenspaces is invariant and must be zero. The Lean proof applies Mathlib's `LinearMap.IsSymmetric.eigenvectorBasis`. Includes a figure of the symmetric matrix (2 1; 1 2) turning the unit circle into an ellipse along its eigenvectors.
- **Why:** Next Level 6 theorem of the roadmap (group 1). Built on the `level-5` branch.
- **Impact:** No id change. Confirms the planned connection `related: [cayley_hamilton]`. Style is `mathlib`, stated at the top of the proof README (for the existence of an eigenvector Mathlib uses Lagrange multipliers instead of the Cauchy–Schwarz argument in the README; the table says so). Statement choice: linear maps on an abstract inner product space over ℝ or ℂ, with real eigenvalues built into the statement; the matrix form is explained in the README. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add Hilbert's Nullstellensatz (Level 6)

- **Type:** theorem
- **Changed:** new folder `theorems/geometry/algebraic_geometry/hilbert_nullstellensatz/` (the first theorem under `algebraic_geometry`); generated pages (including the new `categories/algebraic_geometry.md`); `hilbert_basis_theorem/README.md` and `fundamental_theorem_of_algebra/README.md` (generated connections only); `ROADMAP.md` (its row, with the added connection); `README.md`
- **What:** Added `hilbert_nullstellensatz`: for an algebraically closed field k (in `Type`), n variables, an ideal I of `MvPolynomial (Fin n) k` and a polynomial f, f vanishes at every point x : Fin n → k where all g ∈ I vanish if and only if f^m ∈ I for some m. The README explains the proof with maximal ideals that Mathlib follows: Zariski's lemma, every maximal ideal is the ideal of a point, and the radical is the intersection of the maximal ideals containing I. The Lean proof applies Mathlib's `MvPolynomial.vanishingIdeal_zeroLocus_eq_radical` and unfolds I(V(I)) and √I. Includes a figure of the circle x² + y² = 1 and its tangent x = 1, whose ideal contains y² but not y.
- **Why:** Next Level 6 theorem of the roadmap (group 1). Built on the `level-5` branch.
- **Impact:** No id change. Confirms the planned connection `related: [hilbert_basis_theorem]` and adds `related: [fundamental_theorem_of_algebra]` (the one-variable case over ℂ contains it); `ROADMAP.md` records both. Style is `mathlib`, stated at the top of the proof README. Statement choice: the strong Nullstellensatz written out pointwise ("f vanishes on the zero set ⇔ a power of f is in I") rather than with Mathlib's `vanishingIdeal`, `zeroLocus` and `radical`; variables indexed by `Fin n`, coefficients and points in the same algebraically closed field. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add Hilbert's basis theorem (Level 6)

- **Type:** theorem
- **Changed:** new folder `theorems/algebra/ring_theory/hilbert_basis_theorem/` (the first theorem with `ring_theory` as its main area); generated pages; `ROADMAP.md`; `README.md`
- **What:** Added `hilbert_basis_theorem`: for every commutative ring R (in `Type`), `IsNoetherianRing R → IsNoetherianRing (Polynomial R)`. The explanatory Lean proof shows that every ideal I of R[X] is finitely generated: the ideals of leading coefficients of the polynomials in I of degree ≤ k (`Ideal.leadingCoeffNth`) increase and stop growing at some N because R is Noetherian; the polynomials of degree ≤ N in I are spanned by a finite set s (`Ideal.is_fg_degreeLE`); and every f ∈ I lies in the ideal generated by s, by strong induction on the degree, cancelling the leading term with g·X^(k − deg g). It does not call Mathlib's `Polynomial.isNoetherianRing`. No diagram; the README works through the ideal (2, x) of ℤ[x] in a table.
- **Why:** Next Level 6 theorem of the roadmap (group 1). Built on the `level-5` branch.
- **Impact:** No id change; no connections (none were planned). Statement choice: one variable and commutative rings, as in the textbook statement; the several-variable version is listed under `wanted`. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add Galois's criterion for solvability by radicals (Level 6)

- **Type:** theorem
- **Changed:** new folder `theorems/algebra/field_theory/galois_solvability_criterion/`; generated pages; `quadratic_formula/README.md` and `fundamental_theorem_of_galois_theory/README.md` (generated connections only); `ROADMAP.md`; `README.md`
- **What:** Added `galois_solvability_criterion`, one direction only: for fields F ⊆ E (in `Type`), an irreducible q over F with a root x ∈ E that lies in `solvableByRad F E` (built from F by arithmetic and n-th roots), the Galois group `q.Gal` is solvable (`Group.IsSolvable`). The README explains the induction on radical expressions that Mathlib uses (solvable groups survive quotients, products and towers of splitting fields; the group of xⁿ − a is solvable), works through x³ − 2 and names x⁵ − x − 1 as a polynomial with no root by radicals. The Lean proof applies Mathlib's `isSolvable_gal_of_irreducible`. Includes a diagram of the radical tower for x³ − 2 and the chain S₃ ⊃ A₃ ⊃ {e}.
- **Why:** Next Level 6 theorem of the roadmap (group 1). Built on the `level-5` branch.
- **Impact:** No id change. Confirms the planned connections `related: [quadratic_formula, fundamental_theorem_of_galois_theory]` (no Lean import). Style is `mathlib`, stated at the top of the proof README. Statement choice: only the direction "solvable by radicals ⇒ solvable group", as the roadmap says; one root of an irreducible q suffices; no characteristic hypothesis is needed (this direction holds over every field, as Mathlib proves). Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the fundamental theorem of Galois theory (Level 6)

- **Type:** theorem
- **Changed:** new folder `theorems/algebra/field_theory/fundamental_theorem_of_galois_theory/` (the first theorem under `field_theory`); generated pages (including the new `categories/field_theory.md`); `first_isomorphism_theorem/README.md` (generated connections only); `ROADMAP.md`; `README.md`
- **What:** Added `fundamental_theorem_of_galois_theory`: for a finite Galois extension E/F (fields in `Type`), (1) the fixed field of `K.fixingSubgroup` is K, (2) the fixing subgroup of the fixed field of H is H, (3) K ≤ L ↔ Gal(E/L) ≤ Gal(E/K), (4) |Gal(E/K)| = [E : K], (5) Gal(E/K) is normal ↔ K/F is Galois, (6) for normal H, Gal(E/F)/H ≃* Gal(E^H/F). The README explains the standard proof: Artin's lemma [E : E^H] = |H| (with Dedekind's lemma), |Gal(E/K)| = [E : K] for Galois extensions, comparing sizes, conjugate fields for normality, and the restriction map with the first isomorphism theorem. The Lean proof applies Mathlib's Galois correspondence for (1), (2), (4), (6) and assembles (3) and (5) from Mathlib's lemmas. Includes a diagram of the correspondence for ℚ(√2, √3).
- **Why:** Next Level 6 theorem of the roadmap (group 1). Built on the `level-5` branch.
- **Impact:** No id change. Confirms the planned connection `related: [first_isomorphism_theorem]` (Step 6 of the human proof is that theorem; the Lean proof does not import it). Style is `mathlib`, stated at the top of the proof README. Statement choice: the inverse bijection written as two equations plus order reversal, the degree formula, the normality criterion and the quotient isomorphism, all for finite Galois extensions as in textbooks. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the Sylow theorems (Level 6)

- **Type:** theorem
- **Changed:** new folder `theorems/algebra/group_theory/sylow_theorems/` (the first Level 6 theorem); generated pages (including the new `levels/level-6.md`); `lagrange_theorem` (`meta.yaml`: `wanted` line "Sylow theorems" removed; `README.md`: generated connections only); `ROADMAP.md`; `README.md` (Level 6 in progress)
- **What:** Added `sylow_theorems`: for a finite group G (in `Type`) and a prime p, with k the exponent of p in |G|: (1) for every n with pⁿ ∣ |G| there is a subgroup with pⁿ elements; (2) any two subgroups with p^k elements are conjugate (x ∈ Q ↔ g⁻¹xg ∈ P for some g); (3) the number of subgroups with p^k elements is ≡ 1 (mod p); (4) it divides |G| / p^k. The README explains the standard proof with actions of p-groups (|X| ≡ number of fixed points mod p): existence by growing subgroups inside normalizers with Cauchy's theorem, conjugacy by the action on cosets, the count by the action of P on the Sylow subgroups, divisibility by orbit–stabilizer. The Lean proof applies Mathlib's Sylow theorems and translates Mathlib's `Sylow p G` (maximal p-subgroups) into subgroups with p^k elements. Includes a diagram of the symmetries of a triangle and their Sylow subgroups.
- **Why:** First theorem of the Level 6 roadmap (group 1, algebra and number theory). Built on the `level-5` branch.
- **Impact:** No id change. Confirms the planned connection `related: [lagrange_theorem]`. Removed the now satisfied `wanted` entry "Sylow theorems" from `lagrange_theorem` (owner's rule: a theorem's commit removes the `wanted` lines it fulfils). Style is `mathlib`, stated at the top of the proof README. Statement choice: subgroups with p^k elements rather than Mathlib's `Sylow` structure, so the statement reads as in textbooks; Part 1 covers every pⁿ dividing |G|, not only p^k. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the Level 6 and Level 7 roadmaps

- **Type:** docs
- **Changed:** `ROADMAP.md`, `BACKLOG.md`
- **What:** Added a Level 6 (graduate) table of 19 theorems and a Level 7 (research) section in two parts: 7A, 9 research results with complete Lean proofs in Mathlib (Fermat's Last Theorem for n = 3 and 4, Ax–Grothendieck, Erdős–Ginzburg–Ziv, Cauchy–Davenport, Szemerédi's regularity lemma, the corners theorem, Roth's theorem, Kruskal–Katona); 7B, 5 statement-only entries (Fermat's Last Theorem in general, the Riemann hypothesis, Goldbach, twin primes, Collatz). Added three chains to test. `BACKLOG.md` now names Level 6 as the current batch, in two groups.
- **Why:** The owner asked to plan Levels 6 and 7 once Level 5 was done. Every Level 6 and 7A entry was checked to have its building blocks or proof in the pinned Mathlib (v4.36.0).
- **Impact:** 7B entries are marked "needs approval": `AGENTS.md` allows `status: statement_only` only when the owner explicitly asks, so they are not started until then.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the fundamental theorem of algebra; Level 5 complete

- **Type:** theorem
- **Changed:** new folder `theorems/analysis/complex_analysis/fundamental_theorem_of_algebra/` (the first theorem under `complex_analysis`); generated pages (including the new `categories/complex_analysis.md` and `techniques/extremal_principle.md`); `quadratic_formula/README.md` and `extreme_value_theorem/README.md` (generated connections only); `ROADMAP.md` (its row, and the "Completeness of the reals" chain marked as built); `README.md` (Level 5 marked complete); `BACKLOG.md` (Level 5 batch marked done)
- **What:** Added `fundamental_theorem_of_algebra`: every `p : Polynomial ℂ` with `0 < p.degree` has a root. The explanatory Lean proof is the minimum modulus argument: ‖p(z)‖ → ∞, so ‖p‖ has a smallest value at some z₀ (`Continuous.exists_forall_le`); if p(z₀) = a ≠ 0, write p(z₀ + w) = a + wᵏ s(w) with s(0) = b ≠ 0, take c with cᵏ = −a/b (from the complex power function) and a small real t, and the triangle inequality gives ‖p(z₀ + tc)‖ ≤ ‖a‖(1 − tᵏ/2) < ‖a‖ (d'Alembert's lemma, proved here). It does not use Mathlib's `Complex.exists_root` (proved there with Liouville's theorem) or anything that depends on it. Includes a two-panel diagram of d'Alembert's step for z³ − 1 at z₀ = i.
- **Why:** Last Level 5 theorem of the roadmap. Built on the `level-5` branch. With this commit Level 5 is complete (16 of 16).
- **Impact:** No id change. Confirms the planned connection `related: [quadratic_formula]` and adds `related: [extreme_value_theorem]` (Step 2 is the extreme value theorem in two dimensions, taken from Mathlib, not imported). The "Completeness of the reals" chain (`bolzano_weierstrass` → `extreme_value_theorem`) is marked as built in `ROADMAP.md`. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the Cayley–Hamilton theorem (Level 5)

- **Type:** theorem
- **Changed:** new folder `theorems/algebra/linear_algebra/cayley_hamilton/` (the first theorem with `linear_algebra` as its main area); generated pages; `ROADMAP.md`; `README.md`
- **What:** Added `cayley_hamilton`: for every commutative ring R and every n × n matrix A over R (indexed by `Fin n`), `Polynomial.aeval A (Matrix.charpoly A) = 0`. The explanatory Lean proof is the adjugate argument: adj(tI − A)(tI − A) = p(t)·I (`Matrix.adjugate_mul`), read as an identity of polynomials with matrix coefficients (`matPolyEquiv`, under which tI − A becomes X − C A), then evaluated at A on the right, where the left side vanishes (`eval_mul_X_sub_C`) and the right side becomes p(A). These are the same steps as Mathlib's own proof `Matrix.aeval_self_charpoly`, which is not called; the README says so. No diagram; the README works through a 2 × 2 example instead.
- **Why:** Next Level 5 theorem of the roadmap. Built on the `level-5` branch.
- **Impact:** No id change; no connections (none were planned). Statement choice: matrices indexed by `Fin n` and the ring `R` in `Type`, as in the textbook n × n form. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the Basel problem (Level 5)

- **Type:** theorem
- **Changed:** new folder `theorems/analysis/sequences_and_series/basel_problem/`; generated pages; `harmonic_series_diverges` (`meta.yaml`: stale `wanted` line removed; `README.md`: generated connections only); `ROADMAP.md`; `README.md`
- **What:** Added `basel_problem`: `HasSum (fun n : ℕ => 1 / ((n : ℝ) + 1) ^ 2) (Real.pi ^ 2 / 6)`. The README explains Cauchy's elementary proof: the identity Σ cot²(kπ/(2m + 1)) = m(2m − 1)/3 from de Moivre's formula and the sum of the roots of a polynomial, and the bounds cot² x < 1/x² < 1 + cot² x, which squeeze the partial sums towards π²/6. The Lean proof applies Mathlib's `hasSum_zeta_two` (proved there with Fourier series of Bernoulli polynomials) and shifts the index by one. Includes a plot of the partial sums between the two bounds.
- **Why:** Next Level 5 theorem of the roadmap. Built on the `level-5` branch.
- **Impact:** No id change. Confirms the planned connection `related: [harmonic_series_diverges]`. Removed the now stale `wanted` entry "The series 1 + 1/2² + 1/3² + ⋯ converges (to π²/6)" from `harmonic_series_diverges` (owner's rule: a theorem's commit removes the `wanted` lines it fulfils). Style is `mathlib`, stated at the top of the proof README: formalizing Cauchy's proof (de Moivre, Vieta, squeeze) was judged too long for this entry. Statement choice: `HasSum` rather than a `tsum` equation, so that convergence is part of the statement (a `tsum` of a divergent series is 0 in Mathlib); terms indexed as 1/(n + 1)² to avoid Lean's 1/0 = 0. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the Heine–Borel theorem (Level 5)

- **Type:** theorem
- **Changed:** new folder `theorems/topology/general_topology/heine_borel/` (the first theorem in the `topology` domain); generated pages; `bolzano_weierstrass/README.md` (generated connections only); `ROADMAP.md`; `README.md`
- **What:** Added `heine_borel`: for all real a and b, `IsCompact (Set.Icc a b)`. The explanatory Lean proof switches to the open cover form (`isCompact_iff_finite_subcover`) and runs the classical argument: c is the least upper bound of the points x for which [a, x] is covered by finitely many of the open sets; the open set around c, added to a finite cover of [a, x] for some x close to c, covers [a, min b (c + ε/2)], which forces c = b and gives a finite cover of [a, b]. It does not use Mathlib's `isCompact_Icc`. Includes a number-line diagram of the good points, c and the open set around it.
- **Why:** Next Level 5 theorem of the roadmap. Built on the `level-5` branch.
- **Impact:** No id change. Confirms the planned connection `related: [bolzano_weierstrass]`. Statement choice: only closed intervals [a, b] of ℝ (the general "closed and bounded ⇔ compact" in ℝⁿ is listed under `wanted`); `IsCompact` is Mathlib's filter definition, and the README explains its equivalence with the open cover definition. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the extreme value theorem (Level 5)

- **Type:** theorem
- **Changed:** new folder `theorems/analysis/real_analysis/extreme_value_theorem/` (the first theorem listed under `general_topology`); generated pages (including the new `categories/general_topology.md` and `techniques/compactness.md`); `mean_value_theorem` (`meta.yaml`: stale `wanted` line removed; `README.md`: generated connections only); `bolzano_weierstrass/README.md` (generated connections only); `ROADMAP.md`; `README.md`
- **What:** Added `extreme_value_theorem`: for f : ℝ → ℝ continuous on [a, b] with a ≤ b, there are c, d ∈ [a, b] with f x ≤ f c and f d ≤ f x for all x ∈ [a, b]. The explanatory Lean proof imports the library's Bolzano–Weierstrass theorem: points of [a, b] have a subsequence converging in [a, b], along which f converges by continuity. This shows that f is bounded above (points with f(xₙ) > n give a contradiction), and that the least upper bound s is attained (points with s − 1/(n + 1) < f(xₙ) ≤ s); the minimum is the maximum of −f. It does not use Mathlib's `IsCompact.exists_isMaxOn`. Includes a graph with the maximum inside the interval and the minimum at an end point.
- **Why:** Next Level 5 theorem of the roadmap. Built on the `level-5` branch.
- **Impact:** No id change. Confirms the planned connections `uses: [bolzano_weierstrass]` (a real import) and `related: [mean_value_theorem]`, so the chain `bolzano_weierstrass` → `extreme_value_theorem` is built. Removed the now stale `wanted` entry for the extreme value theorem from `mean_value_theorem` (owner's rule: a theorem's commit removes the `wanted` lines it fulfils). Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the Bolzano–Weierstrass theorem (Level 5)

- **Type:** theorem
- **Changed:** new folder `theorems/analysis/real_analysis/bolzano_weierstrass/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** Added `bolzano_weierstrass`: every sequence u : ℕ → ℝ with |u n| ≤ M for all n has a strictly increasing φ : ℕ → ℕ and a limit L with u ∘ φ → L. The explanatory Lean proof is the peak point argument: if infinitely many indices are peaks (no later term is bigger), they give a subsequence that never goes up; otherwise, after the last peak, jumping to a later bigger term gives an increasing subsequence; a bounded monotone subsequence converges (Mathlib's `tendsto_atTop_ciInf` / `tendsto_atTop_ciSup`). It does not use Mathlib's `tendsto_subseq_of_bounded`. Includes a plot of the peaks of (−1)ⁿ(1 + 1/(n + 1)).
- **Why:** Next Level 5 theorem of the roadmap, and the first link of the "Completeness of the reals" chain. Built on the `level-5` branch.
- **Impact:** No id change; no connections yet (none were planned for this theorem itself; `extreme_value_theorem` is planned to use it). Statement choice: boundedness is written as |u n| ≤ M for one real M. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the intermediate value theorem (Level 5)

- **Type:** theorem
- **Changed:** new folder `theorems/analysis/real_analysis/intermediate_value_theorem/`; generated pages (including the new `techniques/epsilon_delta.md`, the first proof with this technique); `ROADMAP.md`; `README.md`
- **What:** Added `intermediate_value_theorem`: for f : ℝ → ℝ continuous on [a, b] with a ≤ b, and y between f a and f b in either order, there is c ∈ [a, b] with f c = y. The explanatory Lean proof is the least upper bound argument: c = sSup {x ∈ [a, b] | f x ≤ y}, and continuity at c (written with ε and δ) rules out f c > y and f c < y; the other order follows by applying this to −f and −y. It does not use Mathlib's `intermediate_value_Icc`. Includes a graph of a curve crossing the level y, with the set S and its least upper bound c.
- **Why:** Next Level 5 theorem of the roadmap. Built on the `level-5` branch.
- **Impact:** No id change; no connections (none were planned, and the proof uses no other Tau theorem). Statement choice: non-strict inequalities and c in the closed interval [a, b], instead of the textbook's strict version with c in (a, b); the README explains why they are equivalent. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add Cantor's theorem (Level 5)

- **Type:** theorem
- **Changed:** new folder `theorems/foundations/set_theory/cantor_theorem/`; generated pages; `card_powerset` and `reals_uncountable` (`meta.yaml`: stale `wanted` line removed; `README.md`: generated connections only); `ROADMAP.md`; `README.md`
- **What:** Added `cantor_theorem`: for every type α and every function f : α → Set α, f is not surjective. The explanatory Lean proof is Cantor's diagonal set: D = {x | x ∉ f x}; if D = f a, then a ∈ D ↔ a ∉ D, which `iff_not_self` rules out. It does not use Mathlib's `Function.cantor_surjective`. Includes a table diagram of the diagonal set for a function from {1, 2, 3, 4} to its subsets.
- **Why:** First Level 5 theorem of group 2 (analysis, topology and the rest). Built on the `level-5` branch.
- **Impact:** No id change. Confirms the planned connections `related: [card_powerset, reals_uncountable]`. Removed the now stale `wanted` entries for Cantor's theorem from `card_powerset` and `reals_uncountable` (owner's rule: a theorem's commit removes the `wanted` lines it fulfils). Statement choice: α ranges over `Type` (Lean's lowest universe), as in the other set-theory statements; the README explains this. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Remove wanted entries added by Level 5

- **Type:** fix
- **Changed:** `fermat_little_theorem/meta.yaml`, `infinitely_many_primes/meta.yaml`, their generated README sections
- **What:** Removed Euler's theorem and Wilson's theorem from `fermat_little_theorem`'s `wanted` list, and primes of the form 4k + 3 from `infinitely_many_primes`'s.
- **Why:** All three are now in the library (`euler_totient_theorem`, `wilson_theorem`, `infinitely_many_primes_3_mod_4`) and already appear on these pages as connections.
- **Impact:** None on statements or proofs.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the law of quadratic reciprocity (Level 5)

- **Type:** theorem
- **Changed:** new folder `theorems/number_theory/elementary_number_theory/quadratic_reciprocity/`; generated pages; `fermat_little_theorem/README.md` (generated connections only); `ROADMAP.md`; `README.md`
- **What:** Added `quadratic_reciprocity`: for primes p, q (as `Fact` instances) with p ≠ 2, q ≠ 2, p ≠ q, `legendreSym q p * legendreSym p q = (-1) ^ ((p - 1) / 2 * ((q - 1) / 2))`. The Lean proof follows Eisenstein's lattice-point proof: Mathlib's `ZMod.eisenstein_lemma` (built on Gauss's lemma and Euler's criterion) writes each symbol as −1 to a sum of floors, Mathlib's `ZMod.sum_mul_div_add_sum_mul_div_eq_mul` says the two sums count the lattice points of the (p − 1)/2 × (q − 1)/2 rectangle, and the proof combines them. It does not use Mathlib's `legendreSym.quadratic_reciprocity` (proved there with Gauss sums). The README explains Euler's criterion, Gauss's lemma, Eisenstein's lemma and the count. Includes a lattice-point diagram for p = 7, q = 11.
- **Why:** Last Level 5 theorem of group 1 (algebra and number theory). Built on the `level-5` branch.
- **Impact:** No id change. Confirms the planned connection `related: [fermat_little_theorem]`. Style is `explanatory`, with a note at the top of the proof README that the two main lemmas (Steps 2–4) are Mathlib building blocks rather than proved in Tau. Statement choice: exponent written (p − 1)/2 · (q − 1)/2 with natural-number arithmetic (exact, since p and q are odd), instead of Mathlib's p / 2 · (q / 2). Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add there are infinitely many primes of the form 4k + 3 (Level 5)

- **Type:** theorem
- **Changed:** new folder `theorems/number_theory/elementary_number_theory/infinitely_many_primes_3_mod_4/`; generated pages; `exists_prime_factor/README.md` and `infinitely_many_primes/README.md` (generated connections only); `ROADMAP.md` (its row, with the added `uses` link); `README.md`
- **What:** Added `infinitely_many_primes_3_mod_4`: `{p : ℕ | p.Prime ∧ p % 4 = 3}.Infinite`. The explanatory Lean proof follows Euclid's proof with 4·N! − 1: a lemma, by strong induction with the library's `exists_prime_factor` (a real import), shows that every number with remainder 3 mod 4 has a prime factor with remainder 3 (a prime factor of the form 4k + 1 can be divided out); for 4·N! − 1 that prime cannot be ≤ N, since it would then divide 1. Explained with a table of 4·N! − 1 and their factors instead of a diagram.
- **Why:** Next Level 5 theorem of the roadmap. Built on the `level-5` branch.
- **Impact:** No id change. Confirms the planned connection `related: [infinitely_many_primes]` and adds `uses: [exists_prime_factor]`. Proof choice that differs from the textbook: 4·N! − 1 instead of 4·p₁⋯p_k − 1 (the README explains that both rest on the same lemma). `infinitely_many_primes`'s `wanted` list still names this theorem; that hand-written entry is left for the maintainers. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the Chinese remainder theorem (Level 5)

- **Type:** theorem
- **Changed:** new folder `theorems/number_theory/elementary_number_theory/chinese_remainder_theorem/` (the first theorem listed under `ring_theory`); generated pages (including the new `categories/ring_theory.md`); `bezout_identity/README.md` (generated connections only); `ROADMAP.md`; `README.md`
- **What:** Added `chinese_remainder_theorem`: for coprime natural numbers m, n and integers a, b, there is an integer x with x ≡ a [ZMOD m] and x ≡ b [ZMOD n], and any two such x are congruent modulo m·n. The explanatory Lean proof imports the library's Bézout's identity: from m·u + n·v = 1, the number x = a·n·v + b·m·u solves both congruences, and multiplying a difference of two solutions by m·u + n·v shows m·n divides it. Includes a 3 × 5 table diagram of the numbers 0–14 by their remainders.
- **Why:** Next Level 5 theorem of the roadmap. Built on the `level-5` branch.
- **Impact:** No id change. Confirms the planned connection `uses: [bezout_identity]` (a real import). Statement choice: two moduli only (several pairwise coprime moduli listed under `wanted`); m, n are natural numbers and a, b, x integers; m = 0 or n = 0 is allowed and harmless (then the other modulus is 1), as the README explains. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add Wilson's theorem (Level 5)

- **Type:** theorem
- **Changed:** new folder `theorems/number_theory/elementary_number_theory/wilson_theorem/`; generated pages; `fermat_little_theorem/README.md` (generated connections only); `ROADMAP.md`; `README.md`
- **What:** Added `wilson_theorem`: for every prime p, `((p - 1)! : ℤ) ≡ -1 [ZMOD p]`. The explanatory Lean proof is the classic pairing: in `ZMod p` the numbers 2, …, p − 2 are matched with their inverses by `Finset.prod_involution` (no number is its own inverse, since k·k = 1 forces k = ±1), so their product is 1 and (p − 1)! = 1 · 1 · (p − 1) = −1. It does not use Mathlib's `ZMod.wilsons_lemma`. Includes a diagram of the inverse pairs modulo 11.
- **Why:** Next Level 5 theorem of the roadmap. Built on the `level-5` branch.
- **Impact:** No id change. Confirms the planned connection `related: [fermat_little_theorem]`. Statement choice: only the direction "p prime ⇒ (p − 1)! ≡ −1" is stated; the converse is listed under `wanted`. The `p − 1` is natural-number subtraction, harmless since p ≥ 2. `fermat_little_theorem`'s `wanted` list still names Wilson's theorem; that hand-written entry is left for the maintainers. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the first isomorphism theorem for groups (Level 5)

- **Type:** theorem
- **Changed:** new folder `theorems/algebra/group_theory/first_isomorphism_theorem/`; generated pages; `lagrange_theorem/README.md` (generated connections only); `ROADMAP.md` (its row, with the new `related` link); `README.md`
- **What:** Added `first_isomorphism_theorem`: for every group homomorphism φ : G →* H, `Nonempty (G ⧸ φ.ker ≃* φ.range)`. The explanatory Lean proof builds the map gK ↦ φ(g) with `QuotientGroup.lift`, proves it injective (φ x = φ y gives x⁻¹y ∈ ker φ), restricts its values to the image and shows it is onto, then combines with `MulEquiv.ofBijective`. It does not use Mathlib's `QuotientGroup.quotientKerEquivRange`. Includes a diagram of φ(x) = 3x on the 12-hour clock.
- **Why:** Next Level 5 theorem of the roadmap. Built on the `level-5` branch.
- **Impact:** No id change. Adds `related: [lagrange_theorem]` (not planned in the roadmap, which listed no connection): both are about cosets, and for finite groups this theorem gives |G| = |ker φ|·|im φ|. Statement choice: the statement says an isomorphism exists (`Nonempty`); the README notes that the proof builds the standard one. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add Cayley's theorem (Level 5)

- **Type:** theorem
- **Changed:** new folder `theorems/algebra/group_theory/cayley_theorem/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** Added `cayley_theorem`: for every group G there is an injective group homomorphism `G →* Equiv.Perm G`. The explanatory Lean proof builds it by hand: g goes to the permutation x ↦ g·x (inverse x ↦ g⁻¹·x), which respects products by associativity, and is injective because applying it to 1 gives back g. Includes a diagram of the four permutations of the 4-hour clock.
- **Why:** Next Level 5 theorem of the roadmap. Built on the `level-5` branch.
- **Impact:** No id change. No relations to existing theorems (the roadmap planned none). Statement choice: "isomorphic to a subgroup of Sym(G)" is stated as "there is an injective homomorphism into `Equiv.Perm G`", which is equivalent (the README explains why); groups may be infinite. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add Euler's theorem (Level 5)

- **Type:** theorem
- **Changed:** new folder `theorems/number_theory/elementary_number_theory/euler_totient_theorem/`; generated pages; `lagrange_theorem/README.md` and `fermat_little_theorem/README.md` (generated connections only); `ROADMAP.md` (its row, and the "groups into number theory" chain marked built); `README.md`
- **What:** Added `euler_totient_theorem`: for all natural numbers n and a with gcd(a, n) = 1, `a ^ Nat.totient n ≡ 1 [MOD n]`. The explanatory Lean proof works in the group of units `(ZMod n)ˣ`, which has φ(n) elements: the powers of a form a subgroup with `orderOf a` elements, so the library's Lagrange's theorem (imported) gives orderOf a ∣ φ(n), hence a^φ(n) = 1. Explained with a table of a⁴ mod 10 instead of a diagram.
- **Why:** Next Level 5 theorem of the roadmap. Built on the `level-5` branch.
- **Impact:** No id change. Confirms both planned connections: `uses: [lagrange_theorem]` (a real import, the first Level 5 chain "groups into number theory") and `generalizes: [fermat_little_theorem]`. Statement choice: no hypothesis n ≥ 1 is needed (n = 0 gives a⁰ = 1, n = 1 makes every congruence true); explained in the README. `fermat_little_theorem`'s `wanted` list still names Euler's theorem; that hand-written entry is left for the maintainers to remove. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add Lagrange's theorem (Level 5)

- **Type:** theorem
- **Changed:** new folder `theorems/algebra/group_theory/lagrange_theorem/` (the first theorem in `group_theory`); generated pages (including the new `categories/group_theory.md` and `levels/level-5.md`); `theorems/number_theory/elementary_number_theory/fermat_little_theorem/README.md` (generated connections only); `ROADMAP.md`; `README.md`
- **What:** Added `lagrange_theorem`: for every finite group G and subgroup H, `Nat.card H ∣ Nat.card G`. The explanatory Lean proof builds the counting argument itself: G splits into the left cosets of H (`Equiv.sigmaFiberEquiv` over the quotient `G ⧸ H`), each coset is in bijection with H through h ↦ g·h, so |G| = (number of cosets)·|H|. It does not quote Mathlib's `Subgroup.card_subgroup_dvd_card`. Includes a diagram of the cosets of {0, 4, 8} in the 12-hour clock.
- **Why:** First Level 5 theorem of the roadmap (group 1: algebra and number theory). Built on the `level-5` branch.
- **Impact:** No id change. Confirms the planned connection `related: [fermat_little_theorem]`. Statement choice: `Nat.card` with a `[Finite G]` hypothesis; without it the statement would be vacuous for infinite groups (`Nat.card` is 0 there). Groups are taken in `Type` (the lowest universe), like the other Tau statements. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Bring the plan and backlog up to date

- **Type:** docs
- **Changed:** `PLAN.md`, `BACKLOG.md`
- **What:** Ticked the Phase 2 and Phase 3 items in `PLAN.md` that are done (first batch chosen and built: Levels 0–4, 38 theorems; conventions adjusted along the way). Rewrote `BACKLOG.md`, which still said the first batch was "to be decided", to record Levels 0–4 as done and Level 5 as the current batch, in two groups.
- **Why:** Both files had fallen behind the actual progress.
- **Impact:** "Freeze conventions v1" stays open.
- **By:** Owner, via Claude Code

## 2026-11-28: Relate the power rule to the binomial theorem

- **Type:** explanation
- **Changed:** `derivative_of_power/meta.yaml`, generated connection sections of `derivative_of_power` and `binomial_theorem`
- **What:** Added `related: [binomial_theorem]` to `derivative_of_power`.
- **Why:** The power rule was built on the `level-4` branch before the binomial theorem existed, so the planned link was left out. The README already explains the binomial expansion; the link lets readers reach that theorem. The proof itself doesn't use it (it uses `product_rule`), so this is `related`, not `uses`; a binomial-theorem proof stays under `wanted`.
- **Impact:** None on statements or proofs.
- **By:** Owner, via Claude Code

## 2026-11-28: Remove wanted entries that are now in the library

- **Type:** fix
- **Changed:** `square_of_sum/meta.yaml`, `pythagorean_theorem/meta.yaml`, their generated README sections
- **What:** Removed "The binomial theorem" from `square_of_sum`'s `wanted` list and "Law of cosines" from `pythagorean_theorem`'s.
- **Why:** Both theorems now exist (Level 3), and their links already appear on these pages as "Generalized by"; the `wanted` lines were stale duplicates.
- **Impact:** None on statements or proofs.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the Level 5 roadmap

- **Type:** docs
- **Changed:** `ROADMAP.md`
- **What:** Added a Level 5 (upper undergraduate) table with 16 planned theorems: four from group theory (Lagrange, Cayley, first isomorphism theorem, Euler's theorem), four from number theory (Wilson, Chinese remainder theorem, infinitely many primes 4k + 3, quadratic reciprocity), Cantor's theorem, five from real analysis and topology (intermediate value theorem, Bolzano–Weierstrass, extreme value theorem, Heine–Borel, Basel problem), Cayley–Hamilton, and the fundamental theorem of algebra. Added two new chains to test, and changed the closing section to say Levels 6 and 7 come later.
- **Why:** The owner asked for the Level 5 roadmap now that Levels 0–4 are built.
- **Impact:** All entries are `planned`. Their planned connections point to existing theorems (e.g. `euler_totient_theorem` generalizes `fermat_little_theorem`, `chinese_remainder_theorem` uses `bezout_identity`) and will be confirmed when each proof is written.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the real numbers are uncountable ; Level 4 complete

- **Type:** theorem
- **Changed:** new folder `theorems/foundations/set_theory/reals_uncountable/`; generated pages; `ROADMAP.md` (its row, plus the Level 4 chains under "Chains to test"); `README.md` (Level 4 marked complete)
- **What:** Added `reals_uncountable`: `¬ Set.Countable (Set.univ : Set ℝ)`. The explanatory Lean proof proves Cantor's diagonal argument for 0–1 sequences directly (no list `ℕ → (ℕ → Bool)` is onto), and turns 0–1 sequences into different reals by reading them as base-3 digits, using Mathlib's `Cardinal.cantorFunction_injective` for that one step. Includes a diagonal-table diagram.
- **Why:** Last Level 4 theorem of the roadmap. Built on the separate `level-4` branch while Level 3 is written elsewhere. With this commit Level 4 is complete.
- **Impact:** No id change. Proof choice that differs from the common textbook version: the diagonal is taken over 0–1 sequences, sent into ℝ with base-3 digits, instead of decimal expansions of reals, which avoids the problem of numbers with two expansions (0.0999… = 0.1); the proof README explains why. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the handshake lemma (Level 4)

- **Type:** theorem
- **Changed:** new folder `theorems/combinatorics/graph_theory/handshake_lemma/` (the first theorem in the `combinatorics` domain); generated pages; `ROADMAP.md`; `README.md`
- **What:** Added `handshake_lemma`: for every finite simple graph G (`SimpleGraph V`, `Fintype V`, decidable adjacency), the sum of the degrees equals 2 × the number of edges, and that sum is even. The explanatory Lean proof is a hand-written double count of the ordered pairs (v, w) of adjacent vertices: grouped by v they give the degrees, grouped by the edge {v, w} they give exactly two pairs per edge. Includes a diagram of a five-vertex graph with its degrees.
- **Why:** Next Level 4 theorem of the roadmap. Built on the separate `level-4` branch while Level 3 is written elsewhere.
- **Impact:** No id change. Statement choice: both "sum of degrees = 2·|E|" and "the sum is even" are stated (the roadmap's title names the second); only simple graphs are covered, not multigraphs or graphs with loops (listed under `wanted`). Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add e is irrational (Level 4)

- **Type:** theorem
- **Changed:** new folder `theorems/number_theory/elementary_number_theory/e_irrational/`; generated pages; `theorems/number_theory/elementary_number_theory/sqrt_two_irrational/README.md` (generated connections only); `ROADMAP.md`; `README.md`
- **What:** Added `e_irrational`: `Irrational (Real.exp 1)`. Mathlib (v4.36.0) has no proof of this, so the Lean proof is a new, explanatory formalization of Fourier's proof: if e = p/q, then q!·(e − S_q), with S_q = ∑_{k≤q} 1/k!, is an integer strictly between 0 and 1. It uses Mathlib's bounds on partial sums of the exponential series (`Real.sum_le_exp_of_nonneg`, `Real.exp_bound`) as building blocks. Includes a diagram of the partial sums.
- **Why:** Next Level 4 theorem of the roadmap. Built on the separate `level-4` branch while Level 3 is written elsewhere.
- **Impact:** No id change. Confirms the planned connection: `related: [sqrt_two_irrational]`. The proof README notes one difference from the textbook proof: the tail of the series is bounded with Mathlib's `Real.exp_bound`, giving x ≤ (q + 2)/(q + 1)², instead of the geometric-series bound 1/q. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the harmonic series diverges (Level 4)

- **Type:** theorem
- **Changed:** new folder `theorems/analysis/sequences_and_series/harmonic_series_diverges/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** Added `harmonic_series_diverges`: the partial sums ∑_{i<n} 1/(i + 1) = 1 + 1/2 + ⋯ + 1/n tend to +∞. The explanatory Lean proof is Oresme's grouping: each block 1/(2ᵏ + 1) + ⋯ + 1/2ᵏ⁺¹ is at least 1/2, so the partial sum up to 2ᵏ is at least 1 + k/2 (by induction), and the partial sums increase. Includes a diagram of the grouped terms.
- **Why:** Next Level 4 theorem of the roadmap. Built on the separate `level-4` branch while Level 3 is written elsewhere.
- **Impact:** No id change. Statement choice: "diverges" is stated as "the partial sums tend to +∞" (stronger than "has no finite sum", and equivalent for positive terms); terms are written 1/(i + 1) from i = 0 so no 1/0 appears. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the fundamental theorem of calculus (Level 4)

- **Type:** theorem
- **Changed:** new folder `theorems/analysis/real_analysis/fundamental_theorem_of_calculus/`; generated pages; `theorems/analysis/real_analysis/mean_value_theorem/README.md` (generated connections only); `ROADMAP.md`; `README.md`
- **What:** Added `fundamental_theorem_of_calculus`, in its second-part form: if a ≤ b, f is continuous on [a, b] with derivative f'(x) at every x in (a, b), and f' is continuous on [a, b], then ∫ x in a..b, f' x = f(b) − f(a). The explanatory Lean proof follows the standard textbook route: the area function G(x) = ∫ₐˣ f' has G' = f' (first part, Mathlib's `intervalIntegral.integral_hasDerivAt_right`), so f − G has derivative 0, and Tau's `mean_value_theorem` (imported) shows f − G takes the same value at a and b. Includes an area diagram.
- **Why:** Next Level 4 theorem of the roadmap. Built on the separate `level-4` branch while Level 3 is written elsewhere.
- **Impact:** No id change. Confirms the planned connection: `uses: [mean_value_theorem]`, through a real Lean import. Statement choice: only the second part is stated, with f' continuous on [a, b] and a derivative required only inside (a, b); the more general version for a Riemann-integrable f' and the first part as a theorem of its own are listed under `wanted`. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the mean value theorem (Level 4)

- **Type:** theorem
- **Changed:** new folder `theorems/analysis/real_analysis/mean_value_theorem/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** Added `mean_value_theorem`: if a < b, f is continuous on [a, b] and differentiable on (a, b), then deriv f c = (f(b) − f(a))/(b − a) for some c in (a, b). The explanatory Lean proof subtracts the secant line from f and applies Rolle's theorem, taken from Mathlib as a building block (`exists_deriv_eq_zero`). Includes a secant–tangent diagram.
- **Why:** Next Level 4 theorem of the roadmap, and a building block for the fundamental theorem of calculus. Built on the separate `level-4` branch while Level 3 is written elsewhere.
- **Impact:** No id change. The statement matches the textbook hypotheses exactly. Rolle's theorem is not a separate Tau theorem yet; it is listed under `wanted`. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the derivative of xⁿ is nxⁿ⁻¹ (Level 4)

- **Type:** theorem
- **Changed:** new folder `theorems/analysis/real_analysis/derivative_of_power/`; generated pages; `theorems/analysis/real_analysis/product_rule/README.md` (generated connections only); `ROADMAP.md`; `README.md`
- **What:** Added `derivative_of_power`: for every natural number n and real x, y ↦ yⁿ has derivative n·x^(n − 1) at x. The explanatory Lean proof is by induction on n, writing yᵏ⁺¹ = yᵏ · y and importing `product_rule` for the step. Includes a diagram of the tangents to x² and x³ at x = 1.
- **Why:** Next Level 4 theorem of the roadmap. Built on the separate `level-4` branch while Level 3 is written elsewhere.
- **Impact:** No id change. The roadmap planned "uses `binomial_theorem`", but that is a Level 3 theorem not on this branch and the induction proof doesn't need it; the binomial proof is listed under `wanted`, and the actual dependency is `uses: [product_rule]`. Only natural-number exponents are covered; n − 1 is natural-number subtraction, which is harmless because for n = 0 it is multiplied by 0 (the README explains this). Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the product rule for derivatives (Level 4)

- **Type:** theorem
- **Changed:** new folder `theorems/analysis/real_analysis/product_rule/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** Added `product_rule`: if real functions f and g have derivatives f' and g' at x, then y ↦ f(y)·g(y) has derivative f'·g(x) + f(x)·g' at x (stated with Mathlib's `HasDerivAt`, so it also says the product is differentiable there). The explanatory Lean proof works from the limit of difference quotients: it splits the slope of f·g into slope(f)·g(y) + f(x)·slope(g) and takes limits, using Mathlib only for "differentiable implies continuous" and limits of sums and products. Includes an area-model diagram.
- **Why:** First Level 4 theorem of the roadmap. Built on a separate branch (`level-4`) while Level 3 is written elsewhere.
- **Impact:** No id change. The statement is pointwise (differentiable at one point x), matching ProofWiki; no Level 3 theorems are referenced. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add Fermat's little theorem; Level 3 complete

- **Type:** theorem
- **Changed:** new folder `theorems/number_theory/elementary_number_theory/fermat_little_theorem/`; generated pages (including the connections sections of `binomial_theorem` and `euclid_lemma`); `ROADMAP.md`; `README.md`
- **What:** Added `fermat_little_theorem`: for every prime p and natural number a, aᵖ ≡ a (mod p). The `explanatory` proof is Euler's induction on a: by the library's binomial theorem, (a + 1)ᵖ ≡ aᵖ + 1 (mod p), because p divides C(p, k) for 0 < k < p; that lemma is proved from p! = C(p, k)·k!·(p − k)! with the library's Euclid's lemma (used twice). Both are real Lean imports. A table of a⁵ mod 5 instead of a diagram; three allowlisted sources. This is the eighth and last Level 3 theorem from the roadmap, so Level 3 is complete (30 theorems in total).
- **Why:** Last Level 3 theorem on the roadmap.
- **Impact:** No id change. Statement choice: the form aᵖ ≡ a for natural a, which needs no coprimality condition; the textbook form a^(p−1) ≡ 1 (mod p) for p ∤ a is listed under `wanted:`. Connections: `uses` `binomial_theorem` and `euclid_lemma` (the roadmap planned only `euclid_lemma`); the binomial theorem over ℝ is transferred to ℕ with `exact_mod_cast`. The roadmap's "Chains to test" notes now record which Level 3 links are real imports and which are only `related` or `generalizes`. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the Cauchy–Schwarz inequality (Level 3)

- **Type:** theorem
- **Changed:** new folder `theorems/analysis/inequalities/cauchy_schwarz_inequality/`; generated pages (including the connections section of `am_gm_two`); `ROADMAP.md`; `README.md`
- **What:** Added `cauchy_schwarz_inequality`: for lists a, b of n real numbers, (Σ aᵢbᵢ)² ≤ (Σ aᵢ²)(Σ bᵢ²). The `explanatory` proof uses Lagrange's identity: summing (aᵢbⱼ − aⱼbᵢ)² over all pairs gives 2·((Σ aᵢ²)(Σ bᵢ²) − (Σ aᵢbᵢ)²), which is a sum of squares and so not negative. A diagram shows the geometric meaning (a · b = ‖a‖‖b‖ cos θ); three allowlisted sources.
- **Why:** Next Level 3 theorem.
- **Impact:** No id change. Statement choice: the finite-sum form over ℝ (Cauchy's inequality), indexed by `Fin n`, rather than the general inner product space form, which is listed under `wanted:`. `related` to `am_gm_two` as planned. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the law of cosines (Level 3)

- **Type:** theorem
- **Changed:** new folder `theorems/geometry/euclidean_geometry/law_of_cosines/`; generated pages (including the connections sections of `pythagorean_theorem` and `pythagorean_identity`); `ROADMAP.md`; `README.md`
- **What:** Added `law_of_cosines`: for points A, B, C of the Euclidean plane, AB² = BC² + AC² − 2·BC·AC·cos ∠ACB, i.e. c² = a² + b² − 2ab cos γ. The `explanatory` proof follows the vector proof of `pythagorean_theorem`: with u = A − C and v = B − C, c² = ‖u − v‖² = ‖u‖² − 2⟪u, v⟫ + ‖v‖², and ⟪u, v⟫ = ab cos γ. Two diagrams (a 5-8-7 triangle with γ = 60°, and the arrows u, v, u − v) and two allowlisted sources.
- **Why:** Next Level 3 theorem.
- **Impact:** No id change. Statement choice: the angle sits at C and the names match the library's Pythagorean theorem (a = BC, b = AC, c = AB); there is no non-degeneracy hypothesis, and the statement stays true for collinear or coinciding points (the README explains why). Connections: `generalizes` `pythagorean_theorem` as planned, plus `related` `pythagorean_identity` (used by the classic coordinate proof, described in the README). `pythagorean_theorem` still lists the law of cosines under `wanted:` in its hand-written `meta.yaml`; that file was not edited, so a maintainer may want to drop that line. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the Pythagorean identity sin²x + cos²x = 1 (Level 3)

- **Type:** theorem
- **Changed:** new folder `theorems/geometry/trigonometry/pythagorean_identity/`; generated pages (including the connections section of `pythagorean_theorem`); `ROADMAP.md`; `README.md`
- **What:** Added `pythagorean_identity`: for every real x, sin² x + cos² x = 1. The theorem README explains it with the unit circle and the Pythagorean theorem (with a diagram); the `explanatory` Lean proof uses the algebraic argument cos 0 = cos(x − x) = cos x · cos x + sin x · sin x (`Real.cos_sub`). Two allowlisted sources.
- **Why:** Next Level 3 theorem; first theorem in the `trigonometry` area.
- **Impact:** No id change. The READMEs say plainly that Mathlib defines sine and cosine by power series (through the complex exponential), not by the unit circle, so the Lean proof is not the circle picture; they also note that `Real.cos_sub` is proved from the exponential's addition rule and does not depend on this identity. `related` to `pythagorean_theorem` as planned. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the pigeonhole principle (Level 3)

- **Type:** theorem
- **Changed:** new folder `theorems/combinatorics/enumerative_combinatorics/pigeonhole_principle/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** Added `pigeonhole_principle`: for finite types α, β with |β| < |α|, every f : α → β has x ≠ y with f x = f y. The `explanatory` proof is by contradiction: otherwise f is one-to-one, so the set of occupied boxes has |α| elements, yet it is a subset of β. A diagram of five pigeons in four holes; two allowlisted sources.
- **Why:** Next Level 3 theorem.
- **Impact:** No id change. Statement choice: the function form (as in Wikipedia's formal version) rather than "n objects in m boxes"; the two are the same thing with f sending each object to its box. No connections (none were planned). Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the binomial theorem (Level 3)

- **Type:** theorem
- **Changed:** new folder `theorems/combinatorics/enumerative_combinatorics/binomial_theorem/`; generated pages (including the connections sections of `pascal_rule` and `square_of_sum`); `ROADMAP.md`; `README.md`
- **What:** Added `binomial_theorem`: for real x, y and natural n, (x + y)ⁿ = Σ_{k=0}^{n} C(n, k) xᵏ y^(n−k). The `explanatory` proof is by induction on n: split off the k = 0 term, apply Pascal's rule, and recognise x·(x + y)ⁿ and y·(x + y)ⁿ. Pascal's rule comes from the library through a real Lean import of `pascal_rule` (translated from subset counts to `Nat.choose` with `Finset.card_powersetCard`). A diagram shows the eight choices behind (x + y)³; two allowlisted sources.
- **Why:** Next Level 3 theorem; links counting to algebra and is needed by Fermat's little theorem.
- **Impact:** No id change. Statement choice: terms are written C(n, k) xᵏ y^(n−k) (ProofWiki writes x^(n−k) yᵏ; the same sum with x and y swapped); n − k is natural-number subtraction but k ≤ n throughout. Connections as planned: `uses` `pascal_rule`, `generalizes` `square_of_sum`. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add Pascal's rule (Level 3)

- **Type:** theorem
- **Changed:** new folder `theorems/combinatorics/enumerative_combinatorics/pascal_rule/`; generated pages (including the connections section of `card_powerset`); `ROADMAP.md`; `README.md`
- **What:** Added `pascal_rule`, stated by counting subsets: the (k+1)-element subsets of {0, …, n} are as many as the k-element plus the (k+1)-element subsets of {0, …, n − 1}, i.e. C(n+1, k+1) = C(n, k) + C(n, k+1). The `explanatory` proof splits the subsets by whether they contain the new element n and counts each group with a one-to-one map, like the `card_powerset` proof. Two diagrams (Pascal's triangle; the split of the 2-element subsets of {0, 1, 2, 3}) and three allowlisted sources.
- **Why:** Next Level 3 theorem; needed by the binomial theorem.
- **Impact:** No id change. Statement choice: Mathlib's `Nat.choose` is defined by Pascal's recursion, so a statement with `Nat.choose` would hold by definition; the subset-counting form makes it a real theorem. It also uses the shifted form C(n+1, k+1) to avoid natural-number subtraction (textbook: C(n, k) = C(n−1, k−1) + C(n−1, k) for 1 ≤ k ≤ n). `related` to `card_powerset` (the roadmap listed no connection). Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the sum of a geometric series (Level 3)

- **Type:** theorem
- **Changed:** new folder `theorems/analysis/sequences_and_series/geometric_series_sum/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** Added `geometric_series_sum`: for real r ≠ 1, 1 + r + ⋯ + r^(n−1) = (rⁿ − 1)/(r − 1). Lean statement, an `explanatory` telescoping proof (multiply by r − 1, neighbouring powers cancel, divide), theorem and proof READMEs, a diagram of 1 + 1/2 + 1/4 + 1/8, and two allowlisted sources.
- **Why:** First theorem of Level 3 on the roadmap.
- **Impact:** No id change. The statement includes n = 0 (empty sum, both sides 0); r = 1 is excluded because Lean's division by zero would make the right side 0. `related` to `sum_first_n_naturals` as planned. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the Pythagorean theorem; Level 2 complete

- **Type:** theorem
- **Changed:** new folder `theorems/geometry/euclidean_geometry/pythagorean_theorem/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** For points A, B, C of the Euclidean plane with a right angle at C, BC^2 + AC^2 = AB^2. Degenerate cases (coinciding points, where Lean's angle is pi/2 by convention) are included and still true. Explanatory vector proof: with u = A - C and v = B - C the hypotenuse is u - v, a right angle means <u, v> = 0, and |u - v|^2 = |u|^2 - 2<u, v> + |v|^2. The theorem README also explains the classic rearrangement proof with four triangles (not formalized), and says plainly that Lean checks the vector proof. square_of_sum is related (it appears in the rearrangement calculation) but not imported. Includes three diagrams: squares on the sides of a 3-4-5 triangle, the rearrangement, and the vectors.
- **Why:** Level 2 of the roadmap, easy to hard. Last Level 2 theorem.
- **Impact:** The right angle is at C; degenerate cases with coinciding points are included and stay true. Only `related` to `square_of_sum`, although the roadmap planned `uses`: the Lean proof uses vectors. Last Level 2 theorem, so Level 2 is complete, and the roadmap's "algebra into geometry" chain records what was built. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the angles of a triangle add up to 180 degrees (Level 2)

- **Type:** theorem
- **Changed:** new folder `theorems/geometry/euclidean_geometry/triangle_angle_sum/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** For three different points A, B, C of the Euclidean plane (EuclideanSpace R (Fin 2)), the unoriented angles at A, B and C add up to pi. Flat (collinear) triangles are included and also sum to pi. The README explains the classic proof with a line through A parallel to BC. The Lean proof is mathlib-style: it applies EuclideanGeometry.angle_add_angle_add_angle_eq_pi (proved with vectors) and reorders the angles; the proof README says so plainly. Includes the parallel-line diagram.
- **Why:** Level 2 of the roadmap, easy to hard.
- **Impact:** Proof style `mathlib`: the README explains the classic parallel-line proof, but the Lean proof applies Mathlib's `EuclideanGeometry.angle_add_angle_add_angle_eq_pi` (proved with vectors), and the proof README says so. The statement asks for three different points in the plane and also covers flat (collinear) triangles. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the triangle inequality for real numbers (Level 2)

- **Type:** theorem
- **Changed:** new folder `theorems/analysis/inequalities/triangle_inequality_real/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** For all real a and b, |a + b| <= |a| + |b|. Proof without cases: add -|a| <= a <= |a| and -|b| <= b <= |b| to get -(|a| + |b|) <= a + b <= |a| + |b|, then use abs_le. Includes a number-line diagram of the steps a = 3 and b = -5.
- **Why:** Level 2 of the roadmap, easy to hard.
- **Impact:** None. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the AM-GM inequality for two numbers (Level 2)

- **Type:** theorem
- **Changed:** new folder `theorems/analysis/inequalities/am_gm_two/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** For real a, b >= 0, sqrt(ab) <= (a + b)/2. Proof: with x = sqrt a and y = sqrt b, (x - y)^2 >= 0 expands to a - 2 sqrt(ab) + b >= 0. The square of a difference is checked with ring rather than by importing square_of_sum (which is listed as related, not used). Includes the semicircle picture for a = 4, b = 1.
- **Why:** Level 2 of the roadmap, easy to hard.
- **Impact:** Allows a, b ≥ 0 (some sources require > 0). Only `related` to `square_of_sum`, although the roadmap planned `uses`: the proof expands the square of a difference with `ring`. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the quadratic formula (Level 2)

- **Type:** theorem
- **Changed:** new folder `theorems/algebra/elementary_algebra/quadratic_formula/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** For real a, b, c with a != 0 and b^2 - 4ac >= 0, a real x solves ax^2 + bx + c = 0 if and only if x = (-b +- sqrt(b^2 - 4ac)) / (2a). Both hypotheses are needed because Lean's division by zero and square root of a negative number both return 0. Proof by completing the square: (2ax + b)^2 = 4a(ax^2 + bx + c) + (b^2 - 4ac), expanded with square_of_sum (a real Lean import), then take square roots and solve. Includes the parabola y = x^2 - 2x - 3 with its roots -1 and 3.
- **Why:** Level 2 of the roadmap, easy to hard.
- **Impact:** Assumes a ≠ 0 and b² − 4ac ≥ 0 and states the "if and only if" (both formulas are roots and there are no others). Uses `square_of_sum` through a real Lean import. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the sum of the first n odd numbers (Level 2)

- **Type:** theorem
- **Changed:** new folder `theorems/analysis/sequences_and_series/sum_first_n_odds/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** For every natural number n, the sum of 2i + 1 over i = 0, ..., n - 1 equals n^2 (the odd numbers are written 2i + 1 to avoid natural-number subtraction). Proof by induction: k^2 + (2k + 1) = (k + 1)^2. Related to sum_first_n_naturals. Includes the L-shaped layers picture.
- **Why:** Level 2 of the roadmap, easy to hard.
- **Impact:** The odd numbers are written 2i + 1 for i = 0, …, n − 1, avoiding natural-number subtraction. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the sum of the first n natural numbers (Level 2)

- **Type:** theorem
- **Changed:** new folder `theorems/analysis/sequences_and_series/sum_first_n_naturals/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** For every natural number n, 2 * (0 + 1 + ... + n) = n(n + 1), stated without division because natural-number division rounds down. Gauss's pairing proof: add the sum to itself written backwards; each of the n + 1 columns i + (n - i) equals n. Includes a grid diagram for n = 4.
- **Why:** Level 2 of the roadmap, easy to hard.
- **Impact:** Stated without division, as 2·(0 + 1 + ⋯ + n) = n(n + 1), because natural-number division rounds down. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the difference of two squares (Level 2)

- **Type:** theorem
- **Changed:** new folder `theorems/algebra/elementary_algebra/difference_of_squares/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** For all real numbers a and b, a^2 - b^2 = (a + b)(a - b). The proof multiplies out (a + b)(a - b) with the distributive law; the middle terms -ab and +ba cancel. Related to square_of_sum. Includes a cut-and-move diagram turning the L-shape a^2 - b^2 into an (a + b) by (a - b) rectangle.
- **Why:** Level 2 of the roadmap, easy to hard.
- **Impact:** Adds a `related` link to `square_of_sum`. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the square of a sum (Level 2)

- **Type:** theorem
- **Changed:** new folder `theorems/algebra/elementary_algebra/square_of_sum/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** For all real numbers a and b, (a + b)^2 = a^2 + 2ab + b^2. The proof multiplies out (a + b)(a + b) with the distributive law, one calc line per step. Includes an area model: a square of side a + b cut into a^2, b^2 and two ab rectangles.
- **Why:** Level 2 of the roadmap, easy to hard.
- **Impact:** None. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add fundamental theorem of arithmetic; Level 1 complete

- **Type:** theorem
- **Changed:** new folder `theorems/number_theory/elementary_number_theory/fundamental_theorem_of_arithmetic/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** Every n >= 1 has exactly one multiset of primes with product n. Existence by splitting off prime factors (uses exists_prime_factor); uniqueness by matching and cancelling primes (uses euclid_lemma). Includes two factor trees of 60 reaching the same primes, and explains why n = 1 is the empty product.
- **Why:** Level 1 of the roadmap, easy to hard. Last Level 1 theorem.
- **Impact:** Uses `exists_prime_factor` and `euclid_lemma`. The statement also covers n = 1 (the empty product); the README explains this. Last Level 1 theorem, so Level 1 is complete, and the roadmap's primes chain is marked as built and verified. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the square root of 2 is irrational (Level 1)

- **Type:** theorem
- **Changed:** new folder `theorems/number_theory/elementary_number_theory/sqrt_two_irrational/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** Classic lowest-terms proof: sqrt 2 = a/b gives a^2 = 2b^2, so a and then b are even, contradicting gcd(a, b) = 1. The step '2 | n^2 implies 2 | n' uses this library's Euclid's lemma. Includes the unit-square diagonal diagram.
- **Why:** Level 1 of the roadmap, easy to hard.
- **Impact:** Uses `euclid_lemma` (with p = 2), a connection the roadmap hadn't predicted. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add Euclid's lemma (Level 1)

- **Type:** theorem
- **Changed:** new folder `theorems/number_theory/elementary_number_theory/euclid_lemma/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** If a prime p divides a*b then p divides a or b. Proof: if p does not divide a, Bezout gives 1 = p*x + a*y, so b = p*(b*x) + (a*b)*y is a multiple of p. Imports bezout_identity. The README shows why 'prime' is needed (6 | 4*9 but 6 divides neither).
- **Why:** Level 1 of the roadmap, easy to hard.
- **Impact:** Uses `bezout_identity` through a real Lean import. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add Bezout's identity (Level 1)

- **Type:** theorem
- **Changed:** new folder `theorems/number_theory/elementary_number_theory/bezout_identity/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** gcd(a, b) = a*x + b*y for all integers a and b, proved by following Euclid's algorithm (gcd(m, n) = gcd(n mod m, m)) and then fixing signs. The README includes the worked example gcd(240, 46) = 47*46 - 9*240 and notes that this version also covers a = b = 0.
- **Why:** Level 1 of the roadmap, easy to hard.
- **Impact:** The statement also covers a = b = 0 (Lean defines gcd(0, 0) = 0); the README explains this. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add there are infinitely many primes (Level 1)

- **Type:** theorem
- **Changed:** new folder `theorems/number_theory/elementary_number_theory/infinitely_many_primes/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** Euclid's proof in the n! + 1 form: if n bounded all primes, a prime factor of n! + 1 would divide both n! and n! + 1, hence 1. The Lean proof imports and uses exists_prime_factor, so the uses link is checked against the code.
- **Why:** Level 1 of the roadmap, easy to hard.
- **Impact:** Uses `exists_prime_factor` through a real Lean import. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add every number greater than 1 has a prime factor (Level 1)

- **Type:** theorem
- **Changed:** new folder `theorems/number_theory/elementary_number_theory/exists_prime_factor/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** Strong induction: a prime is its own prime factor; otherwise take a smaller factor m, which has a prime factor by induction, and pass it along by transitivity. Includes the 60 -> 15 -> 5 chain diagram.
- **Why:** Level 1 of the roadmap, easy to hard.
- **Impact:** Adds a `related` link to `divisibility_transitive`. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add divisibility is transitive (Level 1)

- **Type:** theorem
- **Changed:** new folder `theorems/number_theory/elementary_number_theory/divisibility_transitive/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** For integers, a | b and b | c give a | c, by substituting b = a*k into c = b*l. Uses the English id divisibility_transitive instead of the roadmap's Lean-style dvd_trans. Includes a block diagram 3 | 6 | 24.
- **Why:** Level 1 of the roadmap, easy to hard.
- **Impact:** The roadmap id `dvd_trans` became `divisibility_transitive`, following the naming rule (common English name, not Lean jargon). Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the sum of two odd numbers is even (Level 1)

- **Type:** theorem
- **Changed:** new folder `theorems/number_theory/elementary_number_theory/odd_add_odd/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** For integers m and n, if both are odd then m + n is even: the two leftover 1s pair up. Dot diagram of 5 + 7 = 12; related to the even + even theorem (reverse link generated).
- **Why:** Level 1 of the roadmap, easy to hard.
- **Impact:** Adds a `related` link to `even_add_even`; the reverse link is generated. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add the sum of two even numbers is even (Level 1)

- **Type:** theorem
- **Changed:** new folder `theorems/number_theory/elementary_number_theory/even_add_even/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** For integers m and n, if both are even then m + n is even. Pairing proof: m = a + a and n = b + b regroup as (a + b) + (a + b). Includes a dot diagram of 6 + 4 = 10 in two equal rows.
- **Why:** Level 1 of the roadmap, easy to hard.
- **Impact:** None. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Rename the project from LeanBook to Tau

- **Type:** docs
- **Changed:** every document, `taxonomy.yaml`, `sources.yaml`, `lakefile.toml`, `lake-manifest.json`, `scripts/`, `templates/`, and every Lean file under `theorems/`
- **What:** The project is now called Tau, matching its repository (`lost-notebook/tau`). The Lean package is `tau`, the library `Tau`, and every theorem's namespace changed from `LeanBook.<theorem_id>` to `Tau.<theorem_id>`. Older changelog entries keep the old name, because past entries are never edited.
- **Why:** The owner chose Tau as the project's name; "LeanBook" was a working title.
- **Impact:** Lean code referring to a theorem now uses `Tau.<theorem_id>.<proof_id>`. All four Level 0 theorems were rebuilt and pass every check.
- **By:** Owner, via Claude Code

## 2026-11-28: Add a set with n elements has 2ⁿ subsets; Level 0 complete

- **Type:** theorem
- **Changed:** new folder `theorems/foundations/set_theory/card_powerset/`; generated pages; `ROADMAP.md`; `README.md`; `PLAN.md`
- **What:** Proved by induction: adding one new element splits the subsets into those without it and those with it, two disjoint groups of equal size, so the count doubles. Filed under set theory with counting as a second area. Includes the doubling diagram for {a, b, c}.
- **Why:** Level 0 of the roadmap, easy to hard. Last Level 0 theorem.
- **Impact:** The statement uses Lean's `Type` rather than every universe level; this doesn't change the mathematics. Last Level 0 theorem, so Level 0 is complete; `PLAN.md` ticks the end-to-end pipeline test, done with the four Level 0 theorems. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add composition of one-to-one functions (Level 0)

- **Type:** theorem
- **Changed:** new folder `theorems/foundations/set_theory/injective_comp/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** If f and g are injective, so is g after f. Direct proof that peels off g, then f. Includes an arrow diagram of three sets and lists the surjective and bijective versions as wanted results.
- **Why:** Level 0 of the roadmap, easy to hard.
- **Impact:** The statement uses Lean's `Type` (ordinary types) rather than every universe level; this doesn't change the mathematics. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add contrapositive equivalence (Level 0)

- **Type:** theorem
- **Changed:** new folder `theorems/foundations/logic/contrapositive_equivalence/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** (p implies q) iff (not q implies not p), proved with modus tollens in both directions plus double-negation elimination. Includes the nested regions diagram, a warning not to confuse the contrapositive with the converse, and a related link to De Morgan's laws (the reverse link on De Morgan's page is generated).
- **Why:** Level 0 of the roadmap, easy to hard.
- **Impact:** Adds a `related` link to `de_morgan_laws`; the reverse link is generated. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Add De Morgan's laws (Level 0)

- **Type:** theorem
- **Changed:** new folder `theorems/foundations/logic/de_morgan_laws/`; generated pages; `ROADMAP.md`; `README.md`
- **What:** Both laws for propositions: not (p and q) iff (not p or not q), and not (p or q) iff (not p and not q). Includes the Lean statement, an explanatory case-analysis proof, the theorem and proof READMEs with a step-to-Lean table, a Venn diagram, and ProofWiki/Wikipedia sources. The README notes that one direction needs the law of excluded middle.
- **Why:** Level 0 of the roadmap, easy to hard.
- **Impact:** None. Awaits maintainer review.
- **By:** Owner, via Claude Code

## 2026-11-28: Build the infrastructure (Phase 1)

- **Type:** tooling
- **Changed:** `lean-toolchain`, `lakefile.toml`, `lake-manifest.json`, `scripts/`, `.github/workflows/ci.yml`, `docs/lean-conventions.md`, `templates/`, `AGENTS.md`, `PLAN.md`
- **What:** Created the Lake project with Lean and Mathlib pinned at `v4.36.0`. Added `scripts/validate.py` (metadata, taxonomy, folder location, relations, imports vs `uses`, sources, forbidden Lean constructs), `scripts/generate.py` (category, technique and level pages, README badges and connections, `graph.json`, with a `--check` mode), `scripts/check_axioms.py`, and a CI workflow running all of them. Lean files now start with the module-system header Mathlib recommends.
- **Why:** Phase 1 of the plan, needed before any theorem can be checked.
- **Impact:** Contributors need elan and `lake exe cache get` (see `AGENTS.md`). The validator was tested against a deliberately broken theorem and caught every planted mistake.
- **By:** Owner, via Claude Code

## 2026-11-28: Organize theorem folders by main area

- **Type:** docs
- **Changed:** `PLAN.md` (decision D3), `AGENTS.md`, `docs/categorization.md`, `docs/lean-conventions.md`, `templates/proof/Proof.lean`
- **What:** Theorems now live in `theorems/<domain>/<area>/<theorem_id>/`, where the area is the theorem's main (first) category. Their other areas still list them on generated category pages.
- **Why:** The owner wants every topic in its proper place when browsing, not one long mixed folder.
- **Impact:** Changing a theorem's main area moves its folder and Lean module path; `docs/categorization.md` explains how to do that safely.
- **By:** Owner, via Claude Code

## 2026-11-28: Add roadmap for levels 0–4

- **Type:** docs
- **Changed:** `ROADMAP.md`, `README.md`, `PLAN.md`, `BACKLOG.md`
- **What:** Added `ROADMAP.md` listing 38 planned theorems across levels 0–4, each with a planned id, areas, planned connections and status, plus rules for adding new entries at the right level and the chains to test. Linked it from `README.md`, `PLAN.md` and `BACKLOG.md`.
- **Why:** The owner wants one place listing the topics to cover, easy to hard, which can grow as new ideas come up.
- **Impact:** `BACKLOG.md`'s first batch will be chosen from this roadmap. Levels 5–7 are still to be added.
- **By:** Owner, via Claude Code

## 2026-11-28: Add change-tracking rule

- **Type:** docs
- **Changed:** `AGENTS.md`, `CHANGELOG.md`, `PLAN.md`
- **What:** Added hard rule 11 and a "Recording changes" section to `AGENTS.md`, with an entry format. Created this changelog and added it to the layout in `PLAN.md`.
- **Why:** The owner wants every change explained so the project's history can be tracked properly.
- **Impact:** All future changes must include a changelog entry.
- **By:** Owner, via Claude Code

## 2026-11-28: Initial design documents

- **Type:** docs
- **Changed:** `PLAN.md`, `AGENTS.md`, `CLAUDE.md`, `README.md`, `CONTRIBUTING.md`, `BACKLOG.md`, `taxonomy.yaml`, `sources.yaml`, `docs/`, `templates/`, `.gitignore`
- **What:** Created the project plan, agent rules, categorization rules, Lean conventions, writing guide, review checklist, taxonomy (v1), source allowlist (v1), and templates for theorems and proofs.
- **Why:** Phase 0 of the plan: agree on structure and conventions before any theorems are added.
- **Impact:** None (first version).
- **By:** Owner, via Claude Code
