# Lean completion checkpoint

Work resumed on December 11 from main at `61bc6134`. The unrestricted upper bound is open in Lean.

`Levine.UpperGraphCases` applies the combined book price theorem to the upper bound and to the game value. Its hypothesis is `Levine.PhysicalRemainder.Required`. The combined book ledgers and this new entry point still need a full build. The graph obligation covers quotient ranks three through seven.

Use Lean 4.24.0 and the pinned dependencies in this directory. The previous build notes are in [BUILD.md](BUILD.md). The first replay targets are `Levine.ChartWalshBranch`, `Levine.PhysicalCutMaskCoordinates`, `Levine.RankSevenFifteen.Cache0`, `Levine.GraphSpanKernelSound`, and `Levine.GraphSpanChart`. The initial edits address the reserved binder, the quotient column definition, and the numeral instances for zero-dimensional Walsh tables.

To replay the book certificates and the integration target with a single worker, run

```sh
python3 handoff/serial_lean.py --memory 1800 Levine.UpperGraphCases
```

Before claiming completion, build the unconditional upper bound and equality from source and inspect their types and axiom dependencies.
