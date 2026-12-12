# Lean completion checkpoint

Work resumed on December 11 from main at `61bc6134`. The unrestricted upper bound is open in Lean.

`Levine.UpperGraphCases` applies the combined book price theorem to the upper bound and to the game value. Its hypothesis is `Levine.PhysicalRemainder.Required`. The combined book ledgers and this new entry point still need a full build. The graph obligation covers quotient ranks three through seven.

Use Lean 4.24.0 and the pinned dependencies in this directory. The previous build notes are in [BUILD.md](BUILD.md). The following targeted builds passed with local dependency caches.

* `ChartWalshBranch`, `PhysicalCutMaskCoordinates`, `GraphSpanKernelSound` and `GraphSpanChart`
* `RankSevenFifteen.Cache0` through `Cache6`, including all seven Walsh transforms and their lower bounds
* `ChartWalshPrice`, `ChartEdgeColumns`, `ChartWalshBank` and `MiddleRankCosts`

The new `ChartWalshVerified` connects a successful lift search with a nonnegative sum on the actual cut space. `RankSevenFifteen.Reduction` assembles this argument for row 15. These modules, the numerical lift searches, the model identifications and the assembled book proof are still in progress. The digit bounds have their own module so routine edits to the sum proof do not recompute them. If regenerating `RankSevenFifteen.Values` with the archived generator, retain its scoped numeral and negation instances for `Quotient.Table 0`.

To replay the book certificates and the integration target with a single worker, run

```sh
python3 handoff/serial_lean.py --memory 1800 Levine.UpperGraphCases
```

Before claiming completion, build the unconditional upper bound and equality from source and inspect their types and axiom dependencies.
