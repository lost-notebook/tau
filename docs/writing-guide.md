# Writing guide

The READMEs are the part people read. Write them for a curious reader at the theorem's level who has never seen this result.

## Theorem `README.md`

Use these sections, in this order (see `templates/theorem/README.md`):

1. **Title**: the theorem's name.
2. **Badges line**: level, categories, review status. Generated.
3. **Statement**: one plain-English sentence, then the formula.
4. **What it means**: intuition and a concrete example with numbers. A diagram if it helps.
5. **Why it matters**: where it's used, what it led to. Two to four sentences.
6. **Proofs**: one line per proof, linking to its folder, naming the method.
7. **The Lean statement**: the `statement` from `Statement.lean`, then a line-by-line reading in plain English.
8. **Connections**: generated, don't edit.
9. **Sources**: the allowlisted URLs used.

## Proof `README.md`

1. **Title**: "<Theorem>: <method> proof".
2. **Idea**: the key insight in two or three sentences, before any detail.
3. **Proof**: numbered steps. Each step is one idea, small enough to check on its own.
4. **How the Lean proof follows it**: a table mapping each step to the part of `Proof.lean` that carries it out, and the main Mathlib lemmas it uses.
5. **Figures**: diagrams referenced from the steps.

## Style

- **Plain language first, symbols second.** Say what a formula means before or after showing it.
- **One idea per sentence.** Short paragraphs.
- **Define every term** a reader at this level might not know, or link to the theorem in the library that introduces it.
- **Use concrete examples.** "For a triangle with sides 3, 4 and 5: 9 + 16 = 25" beats any abstract sentence.
- **Don't hide steps.** "It is easy to see" and "clearly" are not allowed. If a step is easy, show it in one line.
- **Your own words.** Don't copy from sources.

## Math formatting

GitHub renders LaTeX math in Markdown:

- Inline: `$a^2 + b^2 = c^2$`
- Display:
  ```
  $$
  \sum_{i=0}^{n} i = \frac{n(n+1)}{2}
  $$
  ```

Keep formulas simple enough to render on GitHub. Avoid custom macros and packages.

## Diagrams

- **Geometry always gets a diagram.** Other topics get one when a picture explains more than words (number lines, grids, graphs, area models for algebra).
- Format: **SVG**, written as code, saved in the proof's (or theorem's) `figures/` folder. No screenshots, no images copied from other sites.
- Embed with a description: `![Four copies of the right triangle arranged inside a square of side a + b](figures/rearrangement.svg)`.
- Label points and lengths with the same names as the text ($a$, $b$, $c$, $A$, $B$, $C$).
- Keep them clean: black lines, at most two accent colours, readable in both light and dark mode (set a white background rectangle).
- For flow-style diagrams (proof structure, dependencies), Mermaid code blocks are fine; GitHub renders them.
