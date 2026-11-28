# Categorization and connections

This defines how every theorem is identified, categorized and linked. The allowed values live in [`taxonomy.yaml`](../taxonomy.yaml), and CI rejects anything else.

## 1. Ids

### Theorem ids
- `snake_case`, lowercase ASCII letters, digits and underscores only, e.g. `pythagorean_theorem`, `infinitely_many_primes`.
- Name the **result**, not the proof: `sqrt_two_irrational`, not `sqrt_two_contradiction`.
- Use the most common English name. Put other names in `aliases` (e.g. `pythagoras_theorem`, "Pythagoras' theorem").
- People's names stay in their common form: `fermat_little_theorem`, `cauchy_schwarz_inequality`.
- **Ids are permanent.** If a better name comes up later, add it to `aliases`.

### Proof ids
- `snake_case`, naming the **method**: `rearrangement`, `similar_triangles`, `induction`, `euclid`.
- Unique within the theorem's `proofs/` folder, and permanent.

## 2. Categories

A category says **what the theorem is about**. Categories form a two-level tree in `taxonomy.yaml`:

```
domain (e.g. geometry)
  └─ area (e.g. euclidean_geometry), mapped to an MSC 2020 code
```

### Rules
1. List **1 to 3 areas** under `categories`. Use area ids, not domain ids. The domain is implied.
2. **The first area is the primary one**: where a mathematician would file the theorem. It decides the theorem's folder, `theorems/<domain>/<area>/<theorem_id>/`, and its main home on the website. The other areas list it on their generated category pages.
3. Add further areas only if the theorem **substantially belongs** there too: its statement involves that area's objects, or it's a standard result taught in that area. Example: Pythagoras is `euclidean_geometry` (primary), and also `elementary_algebra`, because its statement a² + b² = c² is an algebraic relation used throughout school algebra.
4. **Categorize by statement, not by proof method.** A number theory result proved with geometry is still number theory. The method goes under `techniques`.
5. **Use the most specific area** that fits. Don't pick `number_theory`-level generality when `elementary_number_theory` exists.
6. Categories belong to the **theorem**, not to individual proofs.

## 3. Techniques

A technique says **how a proof works**. Techniques belong to **proofs** (in the proof section of `meta.yaml`), because different proofs of the same theorem use different methods.

- List **1 to 3 techniques** per proof, the main one first.
- Only list a technique if the proof would fall apart without it. Every proof does some algebra, so `algebraic_manipulation` is only for proofs that are mainly a calculation.

## 4. Levels

The level says **how much background a reader needs to follow the theorem**. It is used for filtering, not ordering: theorems can be added in any order.

| Level | Name | Reader has learned… |
|---|---|---|
| 0 | Foundations | Basic logic, sets, functions, induction |
| 1 | Arithmetic | Integers, divisibility, primes |
| 2 | School mathematics | School algebra, geometry, simple inequalities |
| 3 | Pre-university | Sequences, series, trigonometry, basic combinatorics, olympiad-style problems |
| 4 | Undergraduate core | Calculus, linear algebra, discrete mathematics, basic probability |
| 5 | Upper undergraduate | Abstract algebra, real analysis, topology, number theory courses |
| 6 | Graduate | Graduate courses in any area |
| 7 | Research | Recent research results and major theorems |

### Rules
- Judge the **statement and the simplest proof in the library**, not the hardest possible proof.
- If unsure between two levels, pick the higher one.
- Hard competition problems about elementary objects are level 3, however hard they are to solve. The level reflects background knowledge, not difficulty. For difficulty, use the optional `difficulty` field (1 = routine, 5 = very hard) on the proof.

## 5. Relations

Relations connect theorems. Write each relation **once**, on the theorem you are adding or editing. The generator adds the reverse link to the other theorem automatically.

| Type | Meaning | Reverse (generated) | Example |
|---|---|---|---|
| `uses` | A proof of this theorem relies on that result | `used_by` | `pythagorean_theorem` uses `area_of_square` |
| `generalizes` | This theorem is a more general version of that one | `generalized_by` | `law_of_cosines` generalizes `pythagorean_theorem` |
| `special_case_of` | This theorem is a special case of that one | `has_special_case` | `pythagorean_theorem` special_case_of `law_of_cosines` |
| `converse_of` | This theorem is the converse of that one | `converse_of` (symmetric) | `pythagorean_converse` converse_of `pythagorean_theorem` |
| `equivalent_to` | The two statements imply each other | `equivalent_to` (symmetric) | |
| `related` | Connected, but not by dependency or generality | `related` (symmetric) | `pythagorean_theorem` related `pythagorean_triples` |

### Rules
1. **Every id in `relations` must already exist** in `theorems/`. Results the library doesn't have yet go under `wanted:` with a short description. This becomes a public to-do list of missing theorems.
2. **`uses` must match the Lean imports.** If a proof imports another LeanBook theorem, list it under `uses`. If you list something under `uses`, a proof must import it. CI checks this. Building blocks from Mathlib are not `uses`; list them under `mathlib`.
3. Don't record both `generalizes` and `special_case_of` for the same pair. Pick the one that fits the theorem you are editing.
4. Use `related` sparingly: only when a reader of one would clearly benefit from the other.

## 6. Changing the taxonomy

The taxonomy will grow. To add an area, technique or relation type:

1. Open a **separate PR** that only changes `taxonomy.yaml`.
2. For an area: give its id, display name, parent domain, MSC 2020 code, and a one-line description. Check that no existing area already covers it.
3. Explain which theorem needs it.

Changing a theorem's primary area moves its folder and changes its Lean module path, so every theorem importing it must be updated in the same PR. Do it only when the original choice was clearly wrong, and record it in the changelog.

Never rename or delete an id that is in use. To retire one, mark it `deprecated: true` with `replaced_by: <new_id>`, and CI will ask for existing entries to be migrated.

## 7. Example

```yaml
id: pythagorean_theorem
title: Pythagorean theorem
aliases: ["Pythagoras' theorem", "Pythagoras theorem"]
categories: [euclidean_geometry, elementary_algebra]
level: 2
relations:
  uses: [area_of_square, area_of_right_triangle]
  special_case_of: [law_of_cosines]
  related: [pythagorean_triples]
wanted:
  - "Distance formula in the plane (uses this theorem)"
proofs:
  - id: rearrangement
    style: explanatory
    techniques: [area_argument, rearrangement]
```
