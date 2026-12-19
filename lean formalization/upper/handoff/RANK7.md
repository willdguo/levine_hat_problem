# Rank seven is complete

Lean has checked `Levine.PhysicalRemainder.seven_complete` for all 37 quotient representatives. The [current handoff](RESUME.md) records the individual proofs. Run `lake build Levine.PhysicalRemainder` to check their assembly.

## Historical handoff, 3 December 2026

## Checked in Lean

The upstream checkpoint for this work is `ff6695017a1df72fe1ed3e7b68f41ea97cc57b5d`. Its rank-seven physical classification left six archive indices, namely (0,2,4,13,15,16).

The new module `Levine.RankSevenRemainingCores` built successfully. Its theorem `RemainingCores.physical_graphs` applies to any ambient number of hats and produces the complete list of possible incidence patterns on the marked edges. Rows 0 and 2 have eight marked edges and respectively 10 and 13 patterns. The other four rows have nine marked edges and 120 patterns each. The graph enumeration applies to the restrictions. Further score bounds are required for the whole graphs.

`Levine.ChartPackedColumns.spread_eq` and `Levine.SevenLaneSum.exists_nonnegative` also passed Lean. The latter converts a guard bit in a sum of seven packed, biased coefficients into a nonnegative sum in one of the seven coordinates. `Levine.RankSevenFifteen.Bank` and `Values` built, establishing the definitions of the numerical tables. An unconditional proof for any of the six remaining full archive rows was still pending at the pause.

## Row 15

Offline exact integer calculations cover every possible physical cut rank in row 15 with seven prices. The quotient mass is 436. The strict high-score distance bound rules out cut rank 7, so only cut ranks 8 through 11 need replay. In the 11-dimensional chart, these correspond to annihilator dimension 3 down to 0. Every possible four-bit syndrome image and all 128 tails per independent generator were included. There are 573,440 codimension-two lifts and 31,457,280 codimension-three lifts. The independent integer prefix check had zero unpaid leaves in each of the four dimensions.

The seven columns in `RankSevenFifteen/Bank.lean` correspond, in order, to exterior prices 0, 1, 2 and 3, a star price 4, exterior price 5 and star price 6 in `RankSevenFifteen/Models.lean`. The two star prices have scale zero. Paying one of those prices contradicts the number of distinct vertex stars, using cut rank at least 8. The other five contradict the strict exterior-score bound. The packed tables use cut rank 8 for the star prices throughout.

`handoff/rank-seven-replay.tar.gz` contains the final spectra, discovery scripts, source tables, generators and portable C++ prefix replay. The seven by 2,048 signed little-endian 32-bit integers in `levine_r7_compact3.bin` have SHA-256 `621ce0ef83fef0febdec468fef0e53edd7cf97d2994eb535a649c6f47198280c`. From an extracted directory the standalone numerical replay is

```sh
c++ -O3 -std=c++17 levine_r7_prefix.cpp -o r7prefix
for d in 0 1 2 3; do ./r7prefix "$d" levine_r7_compact3.bin; done
```

This replay uses only the final spectra and a C++ compiler. The historical Python generators in the archive use NumPy and SciPy. Some read or write temporary files under `/private/tmp`. The packed integer values and price vectors required by Lean are already present in the checkout. The replay is independent numerical evidence and does not discharge the Lean graph assumption.

### Outstanding kernel replay

1. Fix the shared table-literal generator in `levine_r7_gen_verification.py` from the archive. In the central build, `Cache0.lean` and `Cache1.lean` failed at line 11 with `failed to synthesize OfNat (Table 0) 112` or the analogous numeral. Explicitly typing integer leaves before generating nested product literals is a candidate repair. All seven cache modules use the same generation format. The staged tables check the raw values, Walsh transforms, and inequalities in `ChartWalsh.cacheOK`.
2. Build the pending physical price modules. `ChartPackedColumns.columns` and `columns_read` are in `Levine.ChartEdgeColumns`. `ChartStarProfit.excludes` handles rank lower bounds for the zero-scale vertex prices. `RankSevenFifteen.Models.excludes` ties each of the seven calculated gains to its physical price. `RankSevenFifteen.Sound.exists_paid` connects the packed branch test to an individual cached floor sum.
3. Supply the finite Lean proof that `ChartWalsh.visit p (Fifteen.paid p) 7 [] = true` for each of the 66 permitted syndrome images (`p : Fin 67` with `p.val < 66`). Dimension four is the only omitted image. The final seven-price offline run had 0 uncovered leaves. Dimension two has 716 accepted leaves. Dimension three has 837,327 accepted leaves. Use separate proof shards or a parallel-integer block certificate, then measure one before scheduling the full replay. A preliminary scalar pilot using a large array was interrupted. It established no build-time estimate. The persistent bank now uses a binary tree of 16-entry chunks.
4. Use the actual syndrome image from `ChartWalshPrice.admissible_image`, the `Matches` extension and `visit_sound` in the `ChartWalsh` namespace, the packed sum theorem, `cached_le`, and `nonnegative_at`. Transfer the resulting nonnegative gain using `Models.excludes`. The final theorem to expose is `PhysicalChartRanks.Checked (SpaceCensus.Archive.basis 7 15)`. Integrate that theorem into the remainder before updating counts.
5. Verify the axiom dependencies and build from the exposed entry point. The cache sources, model bridge, and branch tests have distinct proof obligations.

## Other rank-seven progress

For row 2, `RankSevenRowTwoWheel.lean` proposes a reduction from 13 core shapes to one five-vertex wheel. Twelve shapes contain a parallel pair fixing a Fourier frequency. The seven price tables are `RankSevenData/R02M03`, `M05`, `M06`, `M07`, `M09`, `M10`, and `M13` (all filenames begin with `R02`). The generating program reproduced an upstream row-1 certificate byte for byte as a control. The row-2 aggregate and its main-theorem bridge `RankSevenWheelRemainder.lean` were awaiting Lean verification. The price of the wheel itself remains open.

For rows 2, 4, 13, 15 and 16, one exterior price per row respectively pays 42, 43, 56, 43 and 43 entire syndrome images out of 67, according to exact offline arithmetic. The five tables are in `RankSevenData/Lift*.lean`, with aggregation in `RankSevenLiftPrices.lean`. These modules were awaiting kernel verification. Row 0 has the checked finite geometric reduction and still needs additional score bounds. The calculations above fully identify a numerical route for row 15 only.

The rank-seven worker stopped its standalone pilot before the pause and owns no running build, search, or scheduler. The repository's central build process is managed separately.
