# Lean completion checkpoint

Work resumed on December 11 from main at `61bc6134`. The unrestricted upper bound is open in Lean.

`Levine.UpperGraphCases` applies the combined book price theorem to the upper bound and to the game value. Its hypothesis is `Levine.PhysicalRemainder.Required`. The seating certificates and `UpperProgress` passed. The combined book ledgers and the new entry point still need a full build. The graph obligation covers quotient ranks three through seven. The kernel checked `Levine.PhysicalRemainder.seven_rows` in `CurrentGraphCounts.lean`. Its remaining list is now exactly `[0, 2, 4, 16]`. Both `seven_rows` and the transfer `PhysicalRemainder.marked` use only `propext`, `Classical.choice` and `Quot.sound`.

Use Lean 4.24.0 and the pinned dependencies in this directory. The previous build notes are in [BUILD.md](BUILD.md). The following targeted builds passed with local dependency caches.

* `ChartWalshBranch`, `PhysicalCutMaskCoordinates`, `GraphSpanKernelSound` and `GraphSpanChart`
* `RankSevenFifteen.Cache0` through `Cache6`, including all seven Walsh transforms and their lower bounds
* `ChartWalshPrice`, `ChartEdgeColumns`, `ChartWalshBank` and `MiddleRankCosts`
* `ChartWalshVerified`, `LocalStarPrice`, `LocalDoubleCut`, and `ChartStarProfit`
* `RankSevenFifteen.Digits`, `Sound`, `SmallImages`, `ModelCommon` and `Model0` through `Model6`

`ChartWalshVerified.nonnegative_of_visit` connects a successful lift search with a nonnegative sum on the actual cut space. `RankSevenFifteen.Reduction` assembles this argument for row 15. Lean checked all seven individual models, the transfer to arbitrary physical realizations and `RankSevenFifteen.Checked`. The resulting theorem `Levine.RankSeven.Fifteen.checked` proves `PhysicalChartRanks.Checked (SpaceCensus.Archive.basis 7 15)` without any additional hypotheses. `#print axioms` gave `propext`, `Classical.choice` and `Quot.sound`. If regenerating `RankSevenFifteen.Values` with the archived generator, retain its scoped numeral and negation instances for `Quotient.Table 0`.

The kernel checked all 51 images of dimension at most two and all 15 images of dimension three. The latter have 2,097,152 lifts apiece. `RankSevenFifteen.Planes` exports `all_planes`. `RankSevenLiftBatch.Sound` proves that checking a block of lifts at once suffices. A 256-bit slot contains the seven 32-bit price fields for one lift. The spare bits prevent carry between slots. `RankSevenLiftBatch.Join` proves the arithmetic bounds and the decoding of the seven flags. `Fast` shares eight possible stripes per syndrome, so the kernel needs just 512 block tests per image. The first full image took 7.84 seconds and the following fourteen together took 78 seconds. The calculation uses ordinary kernel arithmetic, with no native evaluation axiom.

The checker has since moved into `RankSevenLiftBatch` and now accepts a price table as an argument. The generalized `Bank`, `Join`, `Sound`, `Fast`, `Gain` and `Full` passed Lean. Replaying all 15 three-dimensional images of row 15 with this version also passed. `ChartLinearColumns` proves a faster construction of the packed linear columns by doubling or complementing a half-column.

For row 13 the two exterior prices are given in `handoff/rank_seven_thirteen.py`. This portable script generates the table, exterior data, and two Walsh transform witnesses. Independent integer discovery covered all 67 images, including the 268,435,456 lifts of the four-dimensional image. The Lean target is `RankSevenThirteen.Checked`. Its table and model definitions compiled. The original transform scripts used the ambiguous name `spectrum`. Both the generated sources and generator now specify `ChartWalsh.spectrum`. Both Walsh transforms, all digit and model checks, and all 66 proper images passed. The full image is split across `FullFirst`, `Full1`, `Full5`, `Full9` and `Full13` to let the kernel release memory and reuse earlier checks. All 16 slices and the assembly passed. The result `RankSeven.Thirteen.checked` establishes the physical row without additional hypotheses and passed the same axiom audit.

The new modules `RankSevenLiftBatch.Exceptions`, `Blocks`, `Hybrid`, `ChartWalshMasks` and `PhysicalMinorPacked` all compiled. `Exceptions.split_blocks` proves that a list of exceptions is sufficient if the price flags cover all other slots and the second test accepts the exact path of every exception. `gain_or_mask` transfers that result to the physical graph. `PhysicalMinorReceipt.Witness.impossible` disproves a proposed physical realization by checking the pivot columns in one packed comparison. These theorems still need row-specific applications.

For row 16, `python3 handoff/rank_seven_sixteen.py` regenerates two exterior prices and the star price for each of the two minimum cut ranks. `RankSevenSixteen.Bank`, `Digits`, `Values`, `Model`, `Model2`, `Model3`, all four Walsh transforms and `RankSevenSixteen.Reduction` passed. `checked_of_residual` needs the full projection check, checks for all proper projections, and a proof on the remaining exact masks. The same generator helpers still reproduce the row 13 files byte for byte.

The second row 16 generator is `python3 handoff/rank_seven_exceptions.py`. It enumerates 14,712 exceptions to the price test on proper images and proposes graphic minors for all but 194. The Lean checker validates each proposed exclusion on the original 2048-bit mask. For all seven two-dimensional images with exceptions, the kernel checked both the numeric and the residual tests. All seven three-dimensional numeric tests, `Route`, and `FullFirst` passed as well. The three-dimensional residual tests, the rest of the full image, `Plain`, `Proper`, the final masks and the assembly are still pending. These are discovery counts until the complete replay passes.

For the last row 16 masks, `PhysicalBasis` and `PhysicalBasisMove` transfer a systematic basis proof across linear changes of label. Both modules and `RankSevenSixteen.Orbits` passed. Run `python3 handoff/rank_seven_orbits.py` to regenerate the list of 194 proposed transfers to ten systematic forms. `TenCases` checks them and `Assembly` connects their conclusion to the archive row. Those checks are pending.

Run `python3 handoff/gradient_signs.py` for the signed matrices and their path certificates. `GradientSigning` and all ten `RankSevenSixteen.Sign*` modules passed. For each form they check induced cycle products and that the cycle equations span all relations modulo switching. `GradientLanes` and `GradientReceipts` passed. These prove an upper bound for a cut from checked parallel integer comparisons, with arbitrary positive exterior prices. The remaining work includes summing the cuts and checking the specific prices across all orientations.

The rank-three assembly now has a source entry point in `Levine.RankThreeComplete`. All 57 low-data pages and `RankThreeLowCharts.Bridge` passed the targeted build. The axiom audit for `RankThreeLowCharts.of_replay` gave the same three standard axioms. The registry applies the existing unsigned replay proofs to the signed classification. Run `python3 handoff/graph_replay/assemble_low.py` from this directory to regenerate the 55 pages and registry. This checks the generator inputs for 656 rows, 419 with indexed leaves. Lean must separately check every replay, signed table and chart, and the equality of the resulting list with the archive filter. `RankThreeLowCharts.First17` and `Replay0017` passed, taking 13 and 159 seconds respectively. This checks all 64 first choices for that chart. The other replays and the complete assembly are pending.

To replay the book certificates and the integration target with a single worker, run

```sh
python3 handoff/serial_lean.py --memory 1800 Levine.UpperGraphCases
```

Before claiming completion, build the unconditional upper bound and equality from source and inspect their types and axiom dependencies.
