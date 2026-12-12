# Lean completion checkpoint

Work resumed on December 11 from main at `61bc6134`. The unrestricted upper bound is open in Lean.

`Levine.UpperGraphCases` applies the combined book price theorem to the upper bound and to the game value. Its hypothesis is `Levine.PhysicalRemainder.Required`. The combined book ledgers and this new entry point still need a full build. The graph obligation covers quotient ranks three through seven.

Use Lean 4.24.0 and the pinned dependencies in this directory. The previous build notes are in [BUILD.md](BUILD.md). The following targeted builds passed with local dependency caches.

* `ChartWalshBranch`, `PhysicalCutMaskCoordinates`, `GraphSpanKernelSound` and `GraphSpanChart`
* `RankSevenFifteen.Cache0` through `Cache6`, including all seven Walsh transforms and their lower bounds
* `ChartWalshPrice`, `ChartEdgeColumns`, `ChartWalshBank` and `MiddleRankCosts`
* `ChartWalshVerified`, `LocalStarPrice`, `LocalDoubleCut`, and `ChartStarProfit`
* `RankSevenFifteen.Digits`, `Sound`, `SmallImages`, `ModelCommon` and `Model0` through `Model6`

`ChartWalshVerified.nonnegative_of_visit` connects a successful lift search with a nonnegative sum on the actual cut space. `RankSevenFifteen.Reduction` assembles this argument for row 15. Lean checked all seven individual models, the transfer to arbitrary physical realizations and `RankSevenFifteen.Checked`. The resulting theorem `Levine.RankSeven.Fifteen.checked` proves `PhysicalChartRanks.Checked (SpaceCensus.Archive.basis 7 15)` without any additional hypotheses. `#print axioms` gave `propext`, `Classical.choice` and `Quot.sound`. If regenerating `RankSevenFifteen.Values` with the archived generator, retain its scoped numeral and negation instances for `Quotient.Table 0`.

The kernel checked all 51 images of dimension at most two and all 15 images of dimension three. The latter have 2,097,152 lifts apiece. `RankSevenFifteen.Planes` exports `all_planes`. `RankSevenLiftBatch.Sound` proves that checking a block of lifts at once suffices. A 256-bit slot contains the seven 32-bit price fields for one lift. The spare bits prevent carry between slots. `RankSevenLiftBatch.Join` proves the arithmetic bounds and the decoding of the seven flags. `Fast` shares eight possible stripes per syndrome, so the kernel needs just 512 block tests per image. The first full image took 7.84 seconds and the following fourteen together took 78 seconds. The calculation uses ordinary kernel arithmetic, with no native evaluation axiom.

The checker has since moved into `RankSevenLiftBatch` and now accepts a price table as an argument. The generalized `Bank`, `Join`, `Sound`, `Fast`, `Gain` and `Full` passed Lean. Replaying all 15 three-dimensional images of row 15 with this version also passed. `ChartLinearColumns` proves a faster construction of the packed linear columns by doubling or complementing a half-column.

For row 13 the two candidate exterior prices are given in `handoff/rank_seven_thirteen.py`. This portable script generates the table, exterior data, and two Walsh transform witnesses. Independent integer discovery covered all 67 images, including the 268,435,456 lifts of the four-dimensional image. The Lean target is `RankSevenThirteen.Checked`. Its table and model definitions compiled. The original transform scripts used the ambiguous name `spectrum`. Both the generated sources and generator now specify `ChartWalsh.spectrum`. Both Walsh transforms, all digit and model checks, and all 66 proper images passed. The full image is split across `FullFirst`, `Full1`, `Full5`, `Full9` and `Full13` to let the kernel release memory and reuse earlier checks. `FullFirst` and `Full1` passed. The remaining slices and the assembly still need verification.

The rank-three assembly now has a source entry point in `Levine.RankThreeComplete`. All 57 low-data pages and `RankThreeLowCharts.Bridge` passed the targeted build. The axiom audit for `RankThreeLowCharts.of_replay` gave the same three standard axioms. The registry applies the existing unsigned replay proofs to the signed classification. Run `python3 handoff/graph_replay/assemble_low.py` from this directory to regenerate the 55 pages and registry. This checks the generator inputs for 656 rows, 419 with indexed leaves. Lean must separately check every replay, signed table and chart, and the equality of the resulting list with the archive filter. These builds are pending.

To replay the book certificates and the integration target with a single worker, run

```sh
python3 handoff/serial_lean.py --memory 1800 Levine.UpperGraphCases
```

Before claiming completion, build the unconditional upper bound and equality from source and inspect their types and axiom dependencies.
