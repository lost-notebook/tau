# Szemerédi's regularity lemma: proof by energy increment

[← Back to the theorem](../../)

> **Proof style: `mathlib`.** The Lean proof applies Mathlib's theorem `szemeredi_regularity`, with Mathlib's explicit bound `SzemerediRegularity.bound ε l` as $M$. Mathlib proves it with the energy increment argument below (formalized by Yaël Dillies and Bhavik Mehta). The proof below is a **sketch**: it gives each construction and the reason it works, but the estimates in Steps 4–5, which take several files in Mathlib, are only outlined.

## Idea

Give each partition a score, its **energy**: the average of the squared edge densities between its parts. The energy is between 0 and 1, and it never goes down when parts are cut into smaller pieces. If a partition is not uniform, cutting each part along the subsets that witness non-uniformity raises the energy by a fixed amount, about $\varepsilon^5$. So after at most about $\varepsilon^{-5}$ rounds the partition must be uniform, and counting how much each round multiplies the number of parts gives the bound $M$.

![An ε-uniform equipartition and the definition of an ε-uniform pair.](../../figures/uniform_partition.svg)

## Proof

Fix $\varepsilon > 0$ and $l$; we may assume $\varepsilon < 1$ (for $\varepsilon \ge 1$ any equipartition with enough parts is $\varepsilon$-uniform, because at most all $k(k - 1)$ pairs can be bad). Let $n$ be the number of vertices.

1. **Energy.** For a partition $P$ with $k$ parts, let
   $$q(P) = \frac{1}{k^2} \sum_{U \ne W} d(U, W)^2,$$
   the sum over ordered pairs of different parts. Since $0 \le d \le 1$ and there are fewer than $k^2$ pairs, $0 \le q(P) \le 1$.
2. **Small graphs.** If $n$ is at most the final bound $M$ (defined in Step 6), split the vertices into $n$ single vertices. This is an equipartition with $l \le n \le M$ parts, and it is $\varepsilon$-uniform: for two single vertices, the only pieces with at least $\varepsilon$ times one vertex are the vertices themselves, so the condition holds trivially.
3. **Starting point.** Otherwise $n$ is large. Start with any equipartition $P_0$ into $k_0$ parts, where $k_0 \ge l$ is a fixed number depending on $\varepsilon$ and $l$ (Mathlib takes $k_0 = \max(7, l, \lfloor \log_4(100/\varepsilon^5) \rfloor + 1)$, large enough for the estimates below).
4. **One round (energy increment).** Let $P$ be an equipartition with $k$ parts that is not $\varepsilon$-uniform. For each bad pair $(U, W)$ choose witnesses $U' \subseteq U$, $W' \subseteq W$ with $|U'| \ge \varepsilon |U|$, $|W'| \ge \varepsilon|W|$ and $|d(U', W') - d(U, W)| \ge \varepsilon$. Each part $U$ is cut by the at most $k - 1$ witnesses chosen inside it into at most $2^{k-1}$ pieces; then the pieces are re-cut into an equipartition $P'$ that almost refines this, with at most $k \cdot 4^k$ parts.
   - **Refining does not lower the energy.** By the Cauchy–Schwarz inequality, the average of the squares of the densities between sub-pieces is at least the square of their average, which is $d(U, W)^2$.
   - **Bad pairs raise it.** For a bad pair, the density on $U' \times W'$, a fraction at least $\varepsilon^2$ of $U \times W$, differs from the average by at least $\varepsilon$; the same variance argument then gains about $\varepsilon^2 \cdot \varepsilon^2 = \varepsilon^4$ (times the share of the pair).
   - More than $\varepsilon k(k - 1)$ of the pairs are bad, so in total the energy goes up by about $\varepsilon \cdot \varepsilon^4$. Keeping track of the losses from re-equalizing the sizes, Mathlib proves $q(P') \ge q(P) + \varepsilon^5/4$.
5. **Stopping.** Repeat Step 4 as long as the partition is not $\varepsilon$-uniform. Each round raises the energy by at least $\varepsilon^5/4$, and the energy never exceeds 1, so there are at most $4/\varepsilon^5$ rounds. The last partition is $\varepsilon$-uniform, it is an equipartition, and it has at least $k_0 \ge l$ parts.
6. **The bound.** Each round turns $k$ parts into at most $k \cdot 4^k$ parts. So the final number of parts is at most $M$, the result of applying $k \mapsto k \cdot 4^k$ to $k_0$ about $4/\varepsilon^5$ times (Mathlib adds a final factor to cover Step 2). $M$ depends only on $\varepsilon$ and $l$. For the rounds to be possible, the graph must have enough vertices for every part to be cut; this is where "$n$ is large" from Step 3 is used. ∎

## How the Lean proof follows it

| Step | In `Proof.lean` | Mathlib result used (inside `szemeredi_regularity`) |
|---|---|---|
| The bound $M$ | `refine ⟨SzemerediRegularity.bound ε l, …⟩`, chosen before the graph | `SzemerediRegularity.bound`, `SzemerediRegularity.stepBound`, `SzemerediRegularity.initialBound` |
| Whole theorem | `szemeredi_regularity G hε hl` | `szemeredi_regularity` |
| 1 | Energy and its bounds | `Finpartition.energy`, `Finpartition.energy_nonneg`, `Finpartition.energy_le_one` |
| 2 | The partition into single vertices is uniform | `Finpartition.bot_isUniform` |
| 3 | A starting equipartition | `Finpartition.exists_equipartition_card_eq` |
| 4 | The increment partition and its energy | `SzemerediRegularity.increment`, `SzemerediRegularity.energy_increment` |
| 5–6 | Induction on the number of rounds, stopping after $\lfloor 4/\varepsilon^5 \rfloor + 1$ | inside `szemeredi_regularity` |

None of the steps is written out in `Proof.lean`; the file only chooses $M$ and applies Mathlib's theorem.

[View the Lean proof](Proof.lean)
