# Levine hat game: Lean formalization

## Current proof status (December 27, 2026)

**The unrestricted upper bound remains open in Lean.** Of the original 3,882 graph cases, 3,449 have individual proofs in this checkout and 433 still need proofs. The [Linux checks](upper/handoff/CHART_SHARDS.md) contribute 345 distinct proofs outside the incremental index. The book-pair checks for all 8,371 diagrams, the measurable lower bound and the transfer from finite games are complete.

The [incremental theorem](upper/Levine/GraphBatchCoverage.lean) uses 1,367 new cases and 570 earlier cases directly. The [next theorem](upper/Levine/GraphBatchRankThree.lean) also supplies all 419 rank-three cases. It still requires 748 earlier proofs in ranks four through six and 778 cases outside the index, including the 345 additional Linux proofs. The [full historical assembly](upper/Levine/GraphBatchJoin.lean) has yet to pass an end-to-end build. See the [proof status and build instructions](upper/README.md) for the breakdown by rank.

## Historical December 3, 2026 pause checkpoint

The full working snapshot is on `codex/lean-handoff-20261203` at `d106dc33e4afaa1b4181b3d210dc8aa221835484`. It contains all Lean source changes, certificate inputs, generators, and build diagnostics from the paused session. The handoff identifies which declarations passed Lean and which still require repair or replay. [Handoff and resume instructions](https://github.com/willdguo/levine_hat_problem/blob/d106dc33e4afaa1b4181b3d210dc8aa221835484/lean%20formalization/upper/handoff/README.md) · [Full checkpoint](https://github.com/willdguo/levine_hat_problem/commit/d106dc33e4afaa1b4181b3d210dc8aa221835484)

On `main`, Lean checks the unconditional measurable lower bound `Levine.target_le_gameValue`, the implication from the unrestricted upper bound to the exact value, and all regular-book seatings. The unrestricted equality remains open. The historical checkpoint records the book-price and physical-graph obligations at that time. [Game value](upper/Levine/GameValue.lean) · [Seating proof](upper/Levine/BookPairProgress/CurrentSeatingProof.lean)

**In progress.** The target is the unrestricted two-player theorem `V₂ = 7/20`
for arbitrary measurable selectors on two independent fair stacks. The
[sealed proof](https://github.com/willdguo/levine_hat_problem/commit/fce4205eeb33ea8f041ba3ce925b11fb9a53951e)
is the reference, not a formal dependency. A successful build of the current
project does **not** yet prove that theorem.

With Elan installed, run `lake build` from this directory. The toolchain is
pinned; the present modules use only the bundled Lean libraries.

The upper-bound development has its own pinned Lean 4.24.0 and mathlib project. It defines the game on independent infinite stacks, proves the transfer from every finite game to all almost-everywhere measurable selectors, and verifies parts of the finite classification. Its top-level theorem lists the remaining assumptions explicitly. [Upper-bound proof and build instructions](upper/README.md)

## Status

| Component | Status |
| --- | --- |
| Two-triple sign count and monochrome count | Checked in `Levine/Finite.lean` |
| Finite winning probability | Checked: the actual selectors win on a fraction `7/20 − 1/(10·16^m)` for `m` triples |
| Final contraction arithmetic | Checked for a common denominator; not yet lifted to the real supremum |
| Finite cyclic selectors and their first-block signed payoff | Checked in `Levine/Finite.lean`, including cancellation in the one-monochrome cases |
| Uniform finite enumeration and signed payoff recurrence | Checked in `Levine/Finite.lean` |
| Ordered prefix rules and finite lower bound | Checked in `Levine/Prefix.lean`: for each positive q, ordinary rules on 3q+1 hats win with probability greater than `7/20 − 1/(10q)` |
| Padding | Checked in `Levine/Padding.lean`: appending an ignored fair hat to each stack preserves the win fraction; a cofinal family of finite lengths suffices for the upper bound. The cyclic witnesses use the same finite-game enumeration. |
| Lower bound for the real supremum | For every positive error there are measurable rules with win probability above `7/20` minus that error. [Previously verified lower bound](upper/Levine/LowerBridge.lean) |
| Transfer from finite upper bounds to measurable strategies | Proved for all almost-everywhere measurable selectors. [Game.lean](upper/Levine/Game.lean) |
| Proof of completeness for the rank and physical-chart search | Verified in part. The exhaustive pruning to the 477 records remains open in Lean. |
| Fixed-anchor reductions, family inequalities and certificate checks | Lean completes the physical graph classification in ranks one, two, seven and eight and the book-pair checks for all 8,371 regular book diagrams. It excludes 1,808 high-mass rank-five rows. The remaining proof requires the surviving graph cases and final integration of the checked indices. The seating theorem is complete. [Theorem](upper/Levine/UpperProgress.lean) · [Counts and proof status](upper/README.md) |
| End-to-end theorem (upper and lower bounds) | Open |

## Simplifications before formalization

- Use finite truncated cyclic strategies with a fresh fallback hat to prove the
  lower bound on the supremum. This avoids relying on an infinite stopping rule.
- Keep the upper proof and compressed games finite. At the end, truncate the
  selected indices, fix both stacks’ tails, and apply the finite upper bound
  to the resulting rules on the two independent prefixes. Then let the
  truncation length tend to infinity.
- The census need only prove coverage of all charts with exterior score
  strictly above `16/5`. Exact minimax lower tables and uniqueness of the
  canonical records are not needed for the end theorem. For quotient-space
  coverage, check one-vector extensions with explicit equivalence witnesses and
  use the averaging argument to establish an eligible parent.
- Use untrusted search to generate certificates, then prove in Lean that
  acceptance covers the whole search space. Native replay alone is not evidence
  for the formal theorem. Check the final theorem's axiom dependencies and
  reproducibility before marking it complete.
