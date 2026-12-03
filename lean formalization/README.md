# Levine hat game: Lean formalization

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
| Fixed-anchor reductions, family inequalities and certificate checks | Lean completes the physical graph classification in ranks one, two and eight, excludes 31 of 37 rank-seven rows and 1,808 rank-five rows, and settles 8,285 of 8,371 regular book diagrams. The twelve book seatings have a proof. The remaining obligations are the surviving graph cases and the prices for the 86 listed diagrams. [Reduction](upper/Levine/UpperProgress.lean) · [Seating proof](upper/Levine/BookPairProgress/CurrentSeatingProof.lean) · [Contributor handoff](upper/HANDOFF.md) |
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
