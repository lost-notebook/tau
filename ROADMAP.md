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

**Status values:** `planned` → `in progress` → `done` (link to the theorem folder).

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

The "Connects to" column shows the planned links. They will be confirmed when each theorem is written, because the actual proof decides what it uses.

## Chains to test

Some of these form natural chains. They will be used later to test that the connections between theorems work:

- **Primes:** `exists_prime_factor` → `infinitely_many_primes`, and `bezout_identity` → `euclid_lemma` → `fundamental_theorem_of_arithmetic` (which also uses `exists_prime_factor`). Also `euclid_lemma` → `sqrt_two_irrational`. ✅ Built and verified in Level 1.
- **Algebra into geometry:** `square_of_sum` → `pythagorean_theorem` → `law_of_cosines`. In Level 2, `square_of_sum` → `quadratic_formula` was built and verified; `pythagorean_theorem` is only *related* to `square_of_sum`, because its Lean proof uses vectors and doesn't need it. In Level 3, `law_of_cosines` *generalizes* `pythagorean_theorem` but doesn't import it: its vector proof is the Pythagoras proof with the dot product kept.
- **Sums into series:** `sum_first_n_naturals` → `geometric_series_sum`. In Level 3 this is only a *related* link: the telescoping proof of `geometric_series_sum` doesn't need the earlier sum.
- **Algebra into counting into calculus:** `square_of_sum` → `binomial_theorem` → `derivative_of_power`. In Level 3, `binomial_theorem` *generalizes* `square_of_sum` (n = 2) and *uses* `pascal_rule` through a real import; `fermat_little_theorem` uses `binomial_theorem` and `euclid_lemma`. ✅ `pascal_rule` → `binomial_theorem` → `fermat_little_theorem` built and verified. In Level 4, `derivative_of_power` was proved by induction with `product_rule` instead, so the link from `binomial_theorem` is recorded under `wanted`.
- **Calculus:** `product_rule` → `derivative_of_power`, and `mean_value_theorem` → `fundamental_theorem_of_calculus`. ✅ Built and verified in Level 4.

## Levels 5 to 7

Levels 5 to 7 (upper undergraduate, graduate and research) will be added later, once the format has been tested on the easier material above.
