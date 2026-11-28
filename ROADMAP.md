# Roadmap

The topics and theorems Tau plans to cover, from easy to hard, grouped by [level](docs/categorization.md#4-levels).

This list will change. New ideas can be added at any time: place each one under the level it belongs to (see the rules below), not at the end of the list. The level describes how much background a reader needs; it does not force an order of work.

## How to add or change an entry

1. **Pick its level** using the level table in [`docs/categorization.md`](docs/categorization.md#4-levels). If unsure between two levels, pick the higher one.
2. **Add a row to that level's table**, in the position that makes sense next to related theorems.
3. **Give it a planned id** following the id rules in `docs/categorization.md`. This becomes its permanent id when it is added to the library. Entries have no running numbers, so inserting a new one never renumbers the others.
4. **Fill in its areas** using area ids from [`taxonomy.yaml`](taxonomy.yaml), the main area first.
5. **Record the change** in [`CHANGELOG.md`](CHANGELOG.md).

One row is one theorem. If an idea contains two results (e.g. "even + even and odd + odd"), give each its own row.

**Status values:** `planned` → `in progress` → `done` (link to the theorem folder). Level 7B entries, stated but not proved here, are marked `statement only` instead of `done`.

## Level 0: Foundations

Logic and sets.

| Theorem | Planned id | Areas | Connects to | Status |
|---|---|---|---|---|
| De Morgan's laws: "not (A and B)" = "not A or not B" | `de_morgan_laws` | `logic` | related `contrapositive_equivalence` | [done](theorems/foundations/logic/de_morgan_laws/) |
| A statement is equivalent to its contrapositive | `contrapositive_equivalence` | `logic` | related `de_morgan_laws` | [done](theorems/foundations/logic/contrapositive_equivalence/) |
| The composition of two one-to-one functions is one-to-one | `injective_comp` | `set_theory` | | [done](theorems/foundations/set_theory/injective_comp/) |
| A set with n elements has 2ⁿ subsets | `card_powerset` | `set_theory`, `enumerative_combinatorics` | | [done](theorems/foundations/set_theory/card_powerset/) |

## Level 1: Arithmetic

Elementary number theory.

| Theorem | Planned id | Areas | Connects to | Status |
|---|---|---|---|---|
| The sum of two even numbers is even | `even_add_even` | `elementary_number_theory` | related `odd_add_odd` | [done](theorems/number_theory/elementary_number_theory/even_add_even/) |
| The sum of two odd numbers is even | `odd_add_odd` | `elementary_number_theory` | related `even_add_even` | [done](theorems/number_theory/elementary_number_theory/odd_add_odd/) |
| If a divides b and b divides c, then a divides c | `divisibility_transitive` | `elementary_number_theory` | related `exists_prime_factor` | [done](theorems/number_theory/elementary_number_theory/divisibility_transitive/) |
| Every number greater than 1 has a prime factor | `exists_prime_factor` | `elementary_number_theory` | related `divisibility_transitive` | [done](theorems/number_theory/elementary_number_theory/exists_prime_factor/) |
| There are infinitely many primes | `infinitely_many_primes` | `elementary_number_theory` | uses `exists_prime_factor` | [done](theorems/number_theory/elementary_number_theory/infinitely_many_primes/) |
| √2 is irrational | `sqrt_two_irrational` | `elementary_number_theory` | uses `euclid_lemma` | [done](theorems/number_theory/elementary_number_theory/sqrt_two_irrational/) |
| Euclid's lemma: if a prime divides ab, it divides a or b | `euclid_lemma` | `elementary_number_theory` | uses `bezout_identity` | [done](theorems/number_theory/elementary_number_theory/euclid_lemma/) |
| Bézout's identity: gcd(a, b) = ax + by for some integers x, y | `bezout_identity` | `elementary_number_theory` | | [done](theorems/number_theory/elementary_number_theory/bezout_identity/) |
| Fundamental theorem of arithmetic: every number factors uniquely into primes | `fundamental_theorem_of_arithmetic` | `elementary_number_theory` | uses `exists_prime_factor`, `euclid_lemma` | [done](theorems/number_theory/elementary_number_theory/fundamental_theorem_of_arithmetic/) |

## Level 2: School mathematics

Algebra, geometry, inequalities.

| Theorem | Planned id | Areas | Connects to | Status |
|---|---|---|---|---|
| (a + b)² = a² + 2ab + b² | `square_of_sum` | `elementary_algebra` | related `difference_of_squares`, `am_gm_two`, `pythagorean_theorem` | [done](theorems/algebra/elementary_algebra/square_of_sum/) |
| a² − b² = (a + b)(a − b) | `difference_of_squares` | `elementary_algebra` | related `square_of_sum` | [done](theorems/algebra/elementary_algebra/difference_of_squares/) |
| 1 + 2 + … + n = n(n + 1)/2 | `sum_first_n_naturals` | `sequences_and_series`, `elementary_algebra` | related `sum_first_n_odds` | [done](theorems/analysis/sequences_and_series/sum_first_n_naturals/) |
| 1 + 3 + 5 + … + (2n − 1) = n² | `sum_first_n_odds` | `sequences_and_series`, `elementary_algebra` | related `sum_first_n_naturals` | [done](theorems/analysis/sequences_and_series/sum_first_n_odds/) |
| The quadratic formula | `quadratic_formula` | `elementary_algebra`, `polynomials` | uses `square_of_sum` | [done](theorems/algebra/elementary_algebra/quadratic_formula/) |
| AM–GM for two numbers: (a + b)/2 ≥ √(ab) | `am_gm_two` | `inequalities` | related `square_of_sum` | [done](theorems/analysis/inequalities/am_gm_two/) |
| Triangle inequality: \|a + b\| ≤ \|a\| + \|b\| | `triangle_inequality_real` | `inequalities` | | [done](theorems/analysis/inequalities/triangle_inequality_real/) |
| The angles of a triangle add up to 180° | `triangle_angle_sum` | `euclidean_geometry` | | [done](theorems/geometry/euclidean_geometry/triangle_angle_sum/) |
| The Pythagorean theorem | `pythagorean_theorem` | `euclidean_geometry`, `elementary_algebra` | related `square_of_sum` | [done](theorems/geometry/euclidean_geometry/pythagorean_theorem/) |

## Level 3: Pre-university

Series, counting, trigonometry.

| Theorem | Planned id | Areas | Connects to | Status |
|---|---|---|---|---|
| Sum of a geometric series | `geometric_series_sum` | `sequences_and_series` | related `sum_first_n_naturals` | [done](theorems/analysis/sequences_and_series/geometric_series_sum/) |
| The binomial theorem | `binomial_theorem` | `enumerative_combinatorics`, `elementary_algebra` | uses `pascal_rule`; generalizes `square_of_sum` | [done](theorems/combinatorics/enumerative_combinatorics/binomial_theorem/) |
| Pascal's rule: C(n, k) = C(n−1, k−1) + C(n−1, k) | `pascal_rule` | `enumerative_combinatorics` | related `card_powerset` | [done](theorems/combinatorics/enumerative_combinatorics/pascal_rule/) |
| The pigeonhole principle | `pigeonhole_principle` | `enumerative_combinatorics` | | [done](theorems/combinatorics/enumerative_combinatorics/pigeonhole_principle/) |
| sin²x + cos²x = 1 | `pythagorean_identity` | `trigonometry` | related `pythagorean_theorem` | [done](theorems/geometry/trigonometry/pythagorean_identity/) |
| Law of cosines | `law_of_cosines` | `euclidean_geometry`, `trigonometry` | generalizes `pythagorean_theorem`; related `pythagorean_identity` | [done](theorems/geometry/euclidean_geometry/law_of_cosines/) |
| Cauchy–Schwarz inequality | `cauchy_schwarz_inequality` | `inequalities`, `linear_algebra` | related `am_gm_two` | [done](theorems/analysis/inequalities/cauchy_schwarz_inequality/) |
| Fermat's little theorem | `fermat_little_theorem` | `elementary_number_theory` | uses `binomial_theorem`, `euclid_lemma` | [done](theorems/number_theory/elementary_number_theory/fermat_little_theorem/) |

## Level 4: Undergraduate core

Calculus, discrete mathematics.

| Theorem | Planned id | Areas | Connects to | Status |
|---|---|---|---|---|
| The derivative of xⁿ is nxⁿ⁻¹ | `derivative_of_power` | `real_analysis` | uses `product_rule` | [done](theorems/analysis/real_analysis/derivative_of_power/) |
| The product rule for derivatives | `product_rule` | `real_analysis` | | [done](theorems/analysis/real_analysis/product_rule/) |
| Mean value theorem | `mean_value_theorem` | `real_analysis` | | [done](theorems/analysis/real_analysis/mean_value_theorem/) |
| Fundamental theorem of calculus | `fundamental_theorem_of_calculus` | `real_analysis` | uses `mean_value_theorem` | [done](theorems/analysis/real_analysis/fundamental_theorem_of_calculus/) |
| The harmonic series 1 + ½ + ⅓ + … diverges | `harmonic_series_diverges` | `sequences_and_series` | | [done](theorems/analysis/sequences_and_series/harmonic_series_diverges/) |
| e is irrational | `e_irrational` | `elementary_number_theory`, `real_analysis` | related `sqrt_two_irrational` | [done](theorems/number_theory/elementary_number_theory/e_irrational/) |
| Handshake lemma: the sum of all vertex degrees in a graph is even | `handshake_lemma` | `graph_theory` | | [done](theorems/combinatorics/graph_theory/handshake_lemma/) |
| The real numbers are uncountable (Cantor's diagonal argument) | `reals_uncountable` | `set_theory` | | [done](theorems/foundations/set_theory/reals_uncountable/) |

## Level 5: Upper undergraduate

Abstract algebra, number theory, real analysis, topology.

| Theorem | Planned id | Areas | Connects to | Status |
|---|---|---|---|---|
| Lagrange's theorem: the order of a subgroup divides the order of the group | `lagrange_theorem` | `group_theory` | related `fermat_little_theorem` | [done](theorems/algebra/group_theory/lagrange_theorem/) |
| Cayley's theorem: every group is a group of permutations | `cayley_theorem` | `group_theory` | | [done](theorems/algebra/group_theory/cayley_theorem/) |
| First isomorphism theorem for groups | `first_isomorphism_theorem` | `group_theory` | related `lagrange_theorem` | [done](theorems/algebra/group_theory/first_isomorphism_theorem/) |
| Euler's theorem: a^φ(n) ≡ 1 (mod n) when gcd(a, n) = 1 | `euler_totient_theorem` | `elementary_number_theory`, `group_theory` | generalizes `fermat_little_theorem`; uses `lagrange_theorem` | [done](theorems/number_theory/elementary_number_theory/euler_totient_theorem/) |
| Wilson's theorem: (p − 1)! ≡ −1 (mod p) for every prime p | `wilson_theorem` | `elementary_number_theory` | related `fermat_little_theorem` | [done](theorems/number_theory/elementary_number_theory/wilson_theorem/) |
| Chinese remainder theorem | `chinese_remainder_theorem` | `elementary_number_theory`, `ring_theory` | uses `bezout_identity` | [done](theorems/number_theory/elementary_number_theory/chinese_remainder_theorem/) |
| There are infinitely many primes of the form 4k + 3 | `infinitely_many_primes_3_mod_4` | `elementary_number_theory` | uses `exists_prime_factor`; related `infinitely_many_primes` | [done](theorems/number_theory/elementary_number_theory/infinitely_many_primes_3_mod_4/) |
| Quadratic reciprocity | `quadratic_reciprocity` | `elementary_number_theory` | related `fermat_little_theorem` | [done](theorems/number_theory/elementary_number_theory/quadratic_reciprocity/) |
| Cantor's theorem: no set maps onto its own power set | `cantor_theorem` | `set_theory` | related `card_powerset`, `reals_uncountable` | [done](theorems/foundations/set_theory/cantor_theorem/) |
| Intermediate value theorem | `intermediate_value_theorem` | `real_analysis` | | [done](theorems/analysis/real_analysis/intermediate_value_theorem/) |
| Bolzano–Weierstrass: every bounded sequence of reals has a convergent subsequence | `bolzano_weierstrass` | `real_analysis`, `sequences_and_series` | | [done](theorems/analysis/real_analysis/bolzano_weierstrass/) |
| Extreme value theorem: a continuous function on [a, b] attains a maximum and a minimum | `extreme_value_theorem` | `real_analysis`, `general_topology` | uses `bolzano_weierstrass`; related `mean_value_theorem` | [done](theorems/analysis/real_analysis/extreme_value_theorem/) |
| Heine–Borel: a closed bounded interval [a, b] is compact | `heine_borel` | `general_topology`, `real_analysis` | related `bolzano_weierstrass` | [done](theorems/topology/general_topology/heine_borel/) |
| Basel problem: 1 + 1/4 + 1/9 + … = π²/6 | `basel_problem` | `sequences_and_series` | related `harmonic_series_diverges` | [done](theorems/analysis/sequences_and_series/basel_problem/) |
| Cayley–Hamilton theorem: every square matrix satisfies its own characteristic polynomial | `cayley_hamilton` | `linear_algebra` | | [done](theorems/algebra/linear_algebra/cayley_hamilton/) |
| Fundamental theorem of algebra: every non-constant complex polynomial has a root | `fundamental_theorem_of_algebra` | `complex_analysis`, `polynomials` | related `quadratic_formula`, `extreme_value_theorem` | [done](theorems/analysis/complex_analysis/fundamental_theorem_of_algebra/) |

The "Connects to" column shows the planned links. They will be confirmed when each theorem is written, because the actual proof decides what it uses.

## Chains to test

Some of these form natural chains. They will be used later to test that the connections between theorems work:

- **Primes:** `exists_prime_factor` → `infinitely_many_primes`, and `bezout_identity` → `euclid_lemma` → `fundamental_theorem_of_arithmetic` (which also uses `exists_prime_factor`). Also `euclid_lemma` → `sqrt_two_irrational`. ✅ Built and verified in Level 1.
- **Algebra into geometry:** `square_of_sum` → `pythagorean_theorem` → `law_of_cosines`. In Level 2, `square_of_sum` → `quadratic_formula` was built and verified; `pythagorean_theorem` is only *related* to `square_of_sum`, because its Lean proof uses vectors and doesn't need it. In Level 3, `law_of_cosines` *generalizes* `pythagorean_theorem` but doesn't import it: its vector proof is the Pythagoras proof with the dot product kept.
- **Sums into series:** `sum_first_n_naturals` → `geometric_series_sum`. In Level 3 this is only a *related* link: the telescoping proof of `geometric_series_sum` doesn't need the earlier sum.
- **Algebra into counting into calculus:** `square_of_sum` → `binomial_theorem` → `derivative_of_power`. In Level 3, `binomial_theorem` *generalizes* `square_of_sum` (n = 2) and *uses* `pascal_rule` through a real import; `fermat_little_theorem` uses `binomial_theorem` and `euclid_lemma`. ✅ `pascal_rule` → `binomial_theorem` → `fermat_little_theorem` built and verified. In Level 4, `derivative_of_power` was proved by induction with `product_rule` instead, so the link from `binomial_theorem` is recorded under `wanted`.
- **Calculus:** `product_rule` → `derivative_of_power`, and `mean_value_theorem` → `fundamental_theorem_of_calculus`. ✅ Built and verified in Level 4.
- **Groups into number theory (Level 5):** `lagrange_theorem` → `euler_totient_theorem`, which generalizes `fermat_little_theorem`. ✅ Built and verified: the Euler's theorem proof imports the library's Lagrange's theorem.
- **Completeness of the reals (Level 5):** `bolzano_weierstrass` → `extreme_value_theorem`, the fact behind Rolle's theorem and so behind `mean_value_theorem`; `heine_borel` gives the same compactness in topological form. ✅ Built and verified: the extreme value theorem proof imports the library's Bolzano–Weierstrass theorem. `extreme_value_theorem` is *related* to `mean_value_theorem` (the mean value theorem proof takes Rolle's theorem from Mathlib), and `heine_borel` is *related* to `bolzano_weierstrass`: it is proved directly with open covers.
- **Fixed points (Level 6):** `banach_fixed_point_theorem` → `picard_lindelof`. ✅ Built and verified: the Picard–Lindelöf proof imports the library's Banach fixed-point theorem and applies it to an iterate of the Picard map.
- **Additive combinatorics (Level 7A):** `szemeredi_regularity_lemma` → `corners_theorem` → `roth_theorem_3ap`. ✅ `corners_theorem` → `roth_theorem_3ap` built and verified: the Roth proof imports the library's corners theorem and applies it to the set of points (t + a, t). The first link is only *related*: the corners proof applies Mathlib's corners theorem, whose triangle removal lemma uses Mathlib's own regularity lemma, so it cannot import the library's `szemeredi_regularity_lemma`.
- **Fermat (Levels 2 → 7):** `pythagorean_theorem` → `fermat_last_theorem_four` → `fermat_last_theorem_three` → `fermat_last_theorem` (7B). ✅ Built: `fermat_last_theorem` is stated (statement only, not proven) and generalizes the two proven cases `fermat_last_theorem_four` and `fermat_last_theorem_three`; `fermat_last_theorem_four` is *related* to `pythagorean_theorem`.

## Level 6: Graduate

Graduate algebra, analysis, topology, probability, combinatorics and number theory. Every entry has the needed building blocks in Mathlib.

| Theorem | Planned id | Areas | Connects to | Status |
|---|---|---|---|---|
| Sylow theorems: a finite group has subgroups of every prime-power order dividing its order, and they are all conjugate | `sylow_theorems` | `group_theory` | related `lagrange_theorem` | [done](theorems/algebra/group_theory/sylow_theorems/) |
| Fundamental theorem of Galois theory: intermediate fields correspond to subgroups of the Galois group | `fundamental_theorem_of_galois_theory` | `field_theory`, `group_theory` | related `first_isomorphism_theorem` | [done](theorems/algebra/field_theory/fundamental_theorem_of_galois_theory/) |
| Galois's criterion: if a polynomial is solvable by radicals, its Galois group is solvable | `galois_solvability_criterion` | `field_theory`, `group_theory` | related `quadratic_formula`, `fundamental_theorem_of_galois_theory` | [done](theorems/algebra/field_theory/galois_solvability_criterion/) |
| Hilbert's basis theorem: polynomials over a Noetherian ring form a Noetherian ring | `hilbert_basis_theorem` | `ring_theory` | [done](theorems/algebra/ring_theory/hilbert_basis_theorem/) |
| Hilbert's Nullstellensatz | `hilbert_nullstellensatz` | `algebraic_geometry`, `ring_theory` | related `hilbert_basis_theorem`, `fundamental_theorem_of_algebra` | [done](theorems/geometry/algebraic_geometry/hilbert_nullstellensatz/) |
| Spectral theorem: a symmetric (self-adjoint) operator has an orthonormal basis of eigenvectors | `spectral_theorem` | `linear_algebra`, `functional_analysis` | related `cayley_hamilton` | [done](theorems/algebra/linear_algebra/spectral_theorem/) |
| Cauchy's integral formula | `cauchy_integral_formula` | `complex_analysis` | | [done](theorems/analysis/complex_analysis/cauchy_integral_formula/) |
| Liouville's theorem: a bounded entire function is constant | `liouville_theorem` | `complex_analysis` | uses `cauchy_integral_formula`; related `fundamental_theorem_of_algebra` | [done](theorems/analysis/complex_analysis/liouville_theorem/) |
| Dominated convergence theorem | `dominated_convergence_theorem` | `measure_theory` | | [done](theorems/analysis/measure_theory/dominated_convergence_theorem/) |
| Banach fixed-point theorem: a contraction of a complete metric space has a unique fixed point | `banach_fixed_point_theorem` | `general_topology`, `functional_analysis` | | [done](theorems/topology/general_topology/banach_fixed_point_theorem/) |
| Baire category theorem | `baire_category_theorem` | `general_topology` | related `reals_uncountable` | [done](theorems/topology/general_topology/baire_category_theorem/) |
| Tychonoff's theorem: a product of compact spaces is compact | `tychonoff_theorem` | `general_topology` | related `heine_borel` | [done](theorems/topology/general_topology/tychonoff_theorem/) |
| Hahn–Banach theorem | `hahn_banach_theorem` | `functional_analysis` | | [done](theorems/analysis/functional_analysis/hahn_banach_theorem/) |
| Picard–Lindelöf theorem: existence and uniqueness of solutions of ODEs | `picard_lindelof` | `differential_equations` | uses `banach_fixed_point_theorem` | [done](theorems/analysis/differential_equations/picard_lindelof/) |
| Strong law of large numbers | `strong_law_of_large_numbers` | `probability` | | [done](theorems/probability_statistics/probability/strong_law_of_large_numbers/) |
| Hall's marriage theorem | `hall_marriage_theorem` | `combinatorial_structures`, `graph_theory` | related `pigeonhole_principle` | [done](theorems/combinatorics/combinatorial_structures/hall_marriage_theorem/) |
| Fermat's theorem on sums of two squares: a prime p ≢ 3 (mod 4) is a sum of two squares | `fermat_two_squares` | `diophantine_equations`, `elementary_number_theory` | uses `wilson_theorem`, `pigeonhole_principle`; related `infinitely_many_primes_3_mod_4` | [done](theorems/number_theory/diophantine_equations/fermat_two_squares/) |
| Lagrange's four-square theorem: every natural number is a sum of four squares | `lagrange_four_squares` | `diophantine_equations` | related `fermat_two_squares` | [done](theorems/number_theory/diophantine_equations/lagrange_four_squares/) |
| Dirichlet's theorem: every arithmetic progression a, a + d, a + 2d, … with gcd(a, d) = 1 contains infinitely many primes | `dirichlet_primes_in_ap` | `analytic_number_theory` | generalizes `infinitely_many_primes`, `infinitely_many_primes_3_mod_4` | [done](theorems/number_theory/analytic_number_theory/dirichlet_primes_in_ap/) |

## Level 7: Research

Major results from research mathematics. Level 7 has two parts.

### 7A: Research results with complete Lean proofs

Each of these has a full proof in Mathlib, so it can be added with a verified proof like every other theorem.

| Theorem | Planned id | Areas | Connects to | Status |
|---|---|---|---|---|
| Fermat's Last Theorem for n = 4: x⁴ + y⁴ = z⁴ has no solutions in positive integers | `fermat_last_theorem_four` | `diophantine_equations` | related `pythagorean_theorem` | [done](theorems/number_theory/diophantine_equations/fermat_last_theorem_four/) |
| Fermat's Last Theorem for n = 3 | `fermat_last_theorem_three` | `diophantine_equations` | related `fermat_last_theorem_four` | [done](theorems/number_theory/diophantine_equations/fermat_last_theorem_three/) |
| Ax–Grothendieck theorem: a one-to-one polynomial map ℂⁿ → ℂⁿ is onto | `ax_grothendieck` | `algebraic_geometry`, `logic` | | [done](theorems/geometry/algebraic_geometry/ax_grothendieck/) |
| Erdős–Ginzburg–Ziv theorem: any 2n − 1 integers include n whose sum is divisible by n | `erdos_ginzburg_ziv` | `combinatorial_structures`, `elementary_number_theory` | related `pigeonhole_principle`, `fermat_little_theorem` | [done](theorems/combinatorics/combinatorial_structures/erdos_ginzburg_ziv/) |
| Cauchy–Davenport theorem: \|A + B\| ≥ min(p, \|A\| + \|B\| − 1) in ℤ/pℤ | `cauchy_davenport` | `combinatorial_structures` | related `erdos_ginzburg_ziv` | [done](theorems/combinatorics/combinatorial_structures/cauchy_davenport/) |
| Szemerédi's regularity lemma | `szemeredi_regularity_lemma` | `graph_theory`, `combinatorial_structures` | | [done](theorems/combinatorics/graph_theory/szemeredi_regularity_lemma/) |
| Corners theorem: dense sets in a grid contain a corner (x, y), (x + d, y), (x, y + d) | `corners_theorem` | `combinatorial_structures` | related `szemeredi_regularity_lemma` | [done](theorems/combinatorics/combinatorial_structures/corners_theorem/) |
| Roth's theorem: dense sets of integers contain three-term arithmetic progressions | `roth_theorem_3ap` | `combinatorial_structures` | uses `corners_theorem` | [done](theorems/combinatorics/combinatorial_structures/roth_theorem_3ap/) |
| Kruskal–Katona theorem | `kruskal_katona` | `enumerative_combinatorics`, `combinatorial_structures` | | [done](theorems/combinatorics/enumerative_combinatorics/kruskal_katona/) |

### 7B: Statements only (open, or not yet formalized)

These are stated precisely in Lean but not proved in this library. Three are open problems: Goldbach's conjecture, the twin prime conjecture and the Collatz conjecture. Two are proved elsewhere but not in this library: Fermat's Last Theorem (Wiles, with Taylor, 1994–95; the proof is not yet formalized in Lean) and the Riemann hypothesis (a Lean proof by Levent Alpöge, 2026, far too large to include). Each is added with `status: statement_only`, which `AGENTS.md` allows only when the owner explicitly asks for it; the owner approved these five. Each entry has a `Statement.lean` checked by Lean, a README explaining what is known, and no proof.

| Problem | Planned id | Areas | Connects to | Status |
|---|---|---|---|---|
| Fermat's Last Theorem: xⁿ + yⁿ = zⁿ has no positive integer solutions for n ≥ 3 | `fermat_last_theorem` | `diophantine_equations` | generalizes `fermat_last_theorem_three`, `fermat_last_theorem_four` | [statement only](theorems/number_theory/diophantine_equations/fermat_last_theorem/) |
| Riemann hypothesis | `riemann_hypothesis` | `analytic_number_theory` | related `basel_problem`, `dirichlet_primes_in_ap` | [statement only](theorems/number_theory/analytic_number_theory/riemann_hypothesis/) |
| Goldbach's conjecture: every even number greater than 2 is a sum of two primes | `goldbach_conjecture` | `elementary_number_theory` | | [statement only](theorems/number_theory/elementary_number_theory/goldbach_conjecture/) |
| Twin prime conjecture: there are infinitely many primes p with p + 2 also prime | `twin_prime_conjecture` | `elementary_number_theory` | related `infinitely_many_primes` | [statement only](theorems/number_theory/elementary_number_theory/twin_prime_conjecture/) |
| Collatz conjecture | `collatz_conjecture` | `elementary_number_theory` | | [statement only](theorems/number_theory/elementary_number_theory/collatz_conjecture/) |

