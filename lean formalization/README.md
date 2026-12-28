# Levine’s two-player hat game in Lean

The value of the game is $7/20$. Each player sees the other player’s entire infinite stack of independent fair hats. The rules can differ and can depend on arbitrarily many coordinates.

The [final proof](upper/GraphJoin/CIJoin.lean) gives two theorems in the namespace `Levine.CI`.

```lean
theorem upper : UnrestrictedUpperBound
theorem value : gameValue = 7 / 20
```

[The game definition](upper/Levine/Game.lean) allows all almost-everywhere measurable rules. The upper bound holds for each pair of rules. The [lower bound](upper/Levine/LowerBridge.lean) uses finite strategies that approach $7/20$. Together they determine the [supremum](upper/Levine/GameValue.lean).

## Verify the result

Use the project in [upper](upper/README.md), which pins Lean 4.24.0 and mathlib. The [rebuild guide](upper/handoff/REBUILD.md) gives the commands for the complete proof and for smaller checks. A full run generates the chart proofs, checks all 3,882 cases and verifies the dependencies of the two final theorems. The [Linux verification](https://github.com/willdguo/levine_hat_problem/actions/runs/52407055866) reported only `propext`, `Classical.choice` and `Quot.sound` for both.

The separate project in this directory contains the original finite-game development. Its `lake build` command covers that smaller project.

## December 3 checkpoint

The December 3 snapshot is on `codex/lean-handoff-20261203` at `d106dc33e4afaa1b4181b3d210dc8aa221835484`. It contains all Lean source changes, certificate inputs, generators, and build diagnostics from the paused session. Its handoff records which declarations had passed Lean at that point. For the completed proof, use the rebuild guide above. [Handoff and resume instructions](https://github.com/willdguo/levine_hat_problem/blob/d106dc33e4afaa1b4181b3d210dc8aa221835484/lean%20formalization/upper/handoff/README.md) · [Full checkpoint](https://github.com/willdguo/levine_hat_problem/commit/d106dc33e4afaa1b4181b3d210dc8aa221835484)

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
