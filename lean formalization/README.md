# Levine hat game: Lean formalization

**In progress.** The target is the unrestricted two-player theorem `V₂ = 7/20`
for arbitrary measurable selectors on two independent fair stacks. The
[sealed proof](https://github.com/willdguo/levine_hat_problem/commit/fce4205eeb33ea8f041ba3ce925b11fb9a53951e)
is the reference, not a formal dependency. A successful build of the current
project does **not** yet prove that theorem.

With Elan installed, run `lake build` from this directory. The toolchain is
pinned; the present modules use only the bundled Lean libraries.

## Status

| Component | Status |
| --- | --- |
| Two-triple sign count and monochrome count | Checked in `Levine/Finite.lean` |
| Finite winning probability | Checked: the actual selectors win on a fraction `7/20 − 1/(10·16^m)` for `m` triples |
| Final contraction arithmetic | Checked for a common denominator; not yet lifted to the real supremum |
| Finite cyclic selectors and their first-block signed payoff | Checked in `Levine/Finite.lean`, including cancellation in the one-monochrome cases |
| Uniform finite enumeration and signed payoff recurrence | Checked in `Levine/Finite.lean` |
| Padding and passage to the supremum | Open |
| Transfer from measurable strategies to finite rules | Open |
| Proof of completeness for the rank and physical-chart search | Open |
| Fixed-anchor reductions, family inequalities and certificate checks | Open |
| End-to-end theorem (upper and lower bounds) | Open |

## Simplifications before formalization

- Use finite truncated cyclic strategies with a fresh fallback hat to prove the
  lower bound on the supremum. This avoids relying on an infinite stopping rule.
- Keep the upper proof and compressed games finite; prove a padding lemma and
  approximate the two measurable selectors independently only at the end.
- The census need only prove coverage of all charts with exterior score
  strictly above `16/5`. Exact minimax lower tables and uniqueness of the
  canonical records are not needed for the end theorem. For quotient-space
  coverage, check one-vector extensions with explicit equivalence witnesses and
  use the averaging argument to establish an eligible parent.
- Use untrusted search to generate certificates, then prove in Lean that
  acceptance covers the whole search space. Native replay alone is not evidence
  for the formal theorem. Check the final theorem's axiom dependencies and
  reproducibility before marking it complete.
