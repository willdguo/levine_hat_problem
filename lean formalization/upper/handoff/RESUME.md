# Lean completion checkpoint

Work resumed on December 11 from main at `61bc6134`. The unrestricted upper bound is open in Lean.

The entry point is [UpperGraphCases](../Levine/UpperGraphCases.lean). The only remaining premise of `unrestrictedUpperBound_of_physicalRemainder` is the physical graph classification in dimensions three through six. The bound applies to every pair of almost-everywhere measurable rules.

All book placements and diagram checks are complete. [CurrentDiagramProof](../Levine/BookPairProgress/CurrentDiagramProof.lean) checks that the 86 remaining catalogue indices are covered by the two collections of 21 and 22 prices and the [43 transfers](../Levine/ResidualTransfers/Complete.lean). Lean verifies the final [diagram 1](../Levine/ResidualTransfers/Row0001.lean) using a guided endpoint search. The earlier interface in [UpperRemaining](../Levine/UpperRemaining.lean) still works, and its list of additional price obligations is empty. See [BOOKS_CACHE.md](BOOKS_CACHE.md) for details.

Rank seven is complete. The theorem `PhysicalRemainder.seven_complete` combines 31 earlier checks with the individual proofs for 0, 2, 4, 13, 15 and 16. For row 2, all proper images, all sixteen full-image score checks, all sixteen full-image graph checks, and their assembly into `RankSeven.Two.checked` passed. The hypothesis `PhysicalRemainder.Required` now ranges over ranks three through six. [CurrentGraphCounts](../Levine/CurrentGraphCounts.lean) separately proves that the list of remaining rank-seven rows is empty.

The [rank-three index](../Levine/RankThreeVerified.lean) uses all 26 exterior-price blocks (307 charts), all 26 circuit blocks (203 charts), 52 signed charts of mass 26 and 237 low-mass charts with no surviving layouts. It computes the key from each verified record. The previous 1,218 representatives in `MarkedCensus` are the input to the full heavy and light classification. The original heavy calculation uses that census directly, so its 656 light indices stay fixed as the chart proofs are integrated.

The [rank-three graph checker](../Levine/GraphSpanFlatLock.lean) checks the mask of closed edge sets once per chart, then uses it for each interval of possible first stars. The [population count](../Levine/GraphSpanFlatPop.lean) adds eight bit positions in each byte, then adds the sixteen byte counts modulo 255. There are only 128 bits, so reduction modulo 255 gives the exact sum.

The [middle-rank index](../Levine/MiddleRankIndex.lean) requires a proof about the precise quotient attached to each set bit. The mixed cost checks have passed for 155 representatives in rank four, three in rank five and three in rank six. All 1,198 local proofs using prices and forbidden minors for up to two normals are in the index. See [MIDDLE_RANKS.md](MIDDLE_RANKS.md) for discovery and replay instructions. In rank four, the marked-edge table now covers all 5,952 indices, with 413 selected prices. All 188 rank-four local price proofs also passed and are in the index. The adaptive Walsh index includes 107, 43 and 12 proofs in ranks four, five and six respectively.

In rank four, all 1,807 weighted stars and all 65 two-normal rows passed. The theorem `PhysicalRemainder.four_eq` replaces the numerical conditions with a lookup. All 192 selected rank-five two-normal prices also passed. The corresponding lookup theorems for ranks five and six are `PhysicalRemainder.five_eq` and `PhysicalRemainder.six_eq`. The remaining counts refer to this same graph predicate.

The parallel lift checker tests seven prices together. The proof transfers the constant coefficient to the correct table position for the smaller rank. To regenerate the new inputs, run `python3 -B handoff/parallel_walsh.py 4/2383/2 6/60/1`. These are registered separately from the adaptive checker.

The guided checker can skip a search for the right price at each branch. It checks exactly the proposed price at each leaf and follows all possible directions at a split. The kernel proves the result for every possible hint table. Regenerate the inputs with `python3 -B handoff/guided_walsh.py 4/3228 4/2552 4/1892 4/5740 4/4688 4/3249 4/5687 4/1318 4/1999 4/60 4/2127 4/1143 4/4569 4/3414 4/2537 4/4619 4/2554 4/5239 4/868 4/4670 4/2656 4/5516 4/5738 4/2328 4/5443 4/3220 4/3616 4/5093`.

In the second search each node can split the remaining choices by a different linear form. `ChartWalshPrice.Adaptive.Pivot.split_cover` proves that every actual annihilator follows a child, and `ChartWalsh.bandMin_le` bounds the coefficients in the surviving frequency mask. Some leaves exhibit a forbidden graph minor. The theorem `ChartWalshPrice.Adaptive.Pivot.Mixed.checked` shows that these two ways of closing a branch can be used together.

Run `python3 -B handoff/index_charts.py --commands` from the upper project to list the regeneration commands for the registered rows. These include `pivot_walsh.py` for price trees, `mixed_walsh.py` for proofs with graph minors, `pivot_groups.py` for groups sharing an import, and `unsigned_charts.py` for a direct graph traversal. The registry in `Levine/ChartWalshData/PivotSelection.lean` records the checked modules. The command `python3 -B handoff/index_charts.py` checks that the registry matches its imports. Lean checks the proofs and derives each chart index from the type of the resulting theorem.

For branches with a uniquely determined cut space, see [the endpoint parity argument](ENDPOINTS.md). It includes the reproduction commands for the signed and compact checks. A [separate collection](../Levine/LocalDoublePolarData/Selection.lean) discharges 88 further rank-four representatives by accounting for the effect of the signs on the score. Regenerate these proofs with `python3 -B handoff/polar_rows.py --write` and run the same command without `--write` to compare the files.

The adaptive checker compares the incidence masks once per rank. `ChartWalshColumns.fastColumn_eq` proves that doubling the column at each step gives the same answer as reading every entry. Use the command below to regenerate the adaptive rows and their selection theorem. The original row 4/3498 is read from its checked source.

```sh
python3 -B handoff/adaptive_walsh.py --registry 4/1102 4/3270 4/4648 4/5278 5/460 5/1094 6/20 \
  --batch 4/2043,2135,2744,2828,3136,3279,3753,3777,3878,4790 \
  --batch 4/4818,4825,4853,4915,4955,4986,5116,5368,5474,5912 \
  --batch 4/2700,3100,640,4267,3131,3836,5400 \
  --batch 5/2383,2540,2937,3200 \
  --batch 5/3923,3924,3937,4154 \
  --batch 6/165,220,303,385 \
  --batch 6/418,480,542,599 \
  --batch 4/2564,2877,3132,3798,5272,4854 \
  --batch 4/5107,5248,5766,3297,3769,4710 \
  --batch 4/4982,4785,4991,5277,2900,4885 \
  --batch 4/4547,5038,3797,5949,5753,1533 \
  --batch 4/2647,3604,3765,2938,3768,3997 \
  --batch 4/3530,3846,2948,5638,3117,3573 \
  --batch 4/5065,1297,5950,3154,3822,5683 \
  --batch 4/5012,434,5048,2340,1875,2528 \
  --batch 4/3115,3298,481,206,3119,3617 \
  --batch 4/4002,1215,2835,2935,4592,5682 \
  --batch 4/2704,2974,5749,833,2478,5751 \
  --batch 4/880,5746,2482,3254,4660,3638 \
  --batch 4/1802,3658,3039 \
  --batch 5/2820,3105,2102 \
  --batch 5/3050,326,2105 \
  --batch 5/1416,1549,2789 \
  --batch 5/3687,3739,2855 \
  --batch 5/3554,3576,3520 \
  --batch 5/3915,2323,2763 \
  --batch 5/4230,2872,3139 \
  --batch 5/2739,371,3257 \
  --batch 5/3834,293,2953 \
  --batch 5/1607,3215,2322 \
  --batch 5/2651,2004,2924 \
  --batch 6/535,379 \
  --batch 6/171
```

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

For the last row 16 masks, `PhysicalBasis` and `PhysicalBasisMove` transfer a systematic basis proof across linear changes of label. Both modules and `RankSevenSixteen.Orbits` passed. Run `python3 handoff/rank_seven_orbits.py` to regenerate the list of 194 proposed transfers to ten systematic forms. `PhysicalBasisXor`, `Moves` and `TenCases` passed. The kernel checked all 194 transfers. `Assembly` still needs the other parts of the row.

Run `python3 handoff/gradient_signs.py` for the signed matrices and their path certificates. `GradientSigning` and all ten `RankSevenSixteen.Sign*` modules passed. For each form they check induced cycle products and that the cycle equations span all relations modulo switching. `GradientLanes` and `GradientReceipts` passed. These prove an upper bound for a cut from checked parallel integer comparisons, with arbitrary positive exterior prices. `GradientTotals` and `GradientBatches` passed as well. They sum the cuts and give a sufficient test across all orientations. Run `python3 handoff/gradient_prices.py` with NumPy to regenerate the cut bounds. `Special`, `Price0` through `Price9` and `Safe` passed. The audit of `RankSeven.Sixteen.ten` and `RankSeven.Sixteen.masks_safe` reported only `propext`, `Classical.choice` and `Quot.sound`. The prices are uniform except at orientation 4 of form 3, where `Special` uses weights (4,1,…,1).

The three-dimensional residuals now use `PhysicalMinorRoster` and `RankSevenSixteen.Quick`, both checked. Four intersections of the input rows locate each column type, and the types jointly rule out the 25 possible column lists. The large full-image and residual theorems are now divided into smaller parts to control kernel memory. `Full1`, `Full5`, `Full9`, `Full13`, their combined `Full`, `Plain` and `Residual53` through `Residual56` passed. `Residual59` and `Residual60` passed as well. The first residual alone checked 2,112 proposed exceptions. The remaining `Residual65`, `Proper`, `Assembly` and `Checked` also passed. The audit of `RankSeven.Sixteen.checked` reported only the three standard axioms.

For row 2, `python3 handoff/rank_seven_two.py` generates certificates from the quotient basis, using NumPy for discovery. The two exterior prices and the star test leave 19,865 proposed exceptions, including 16,346 for the full image. The minor test leaves 77 proposed exact masks, with twelve representative forms. The complete lift replay passed. `RankSevenTwo.Bank`, `Values`, `Model`, `Page`, `Page25` and `Quick` passed. `RankSevenLiftBatch.Pruned`, `RankSevenTwo.Plain`, `Model2`, `Model3`, the four Walsh cache files, `Digits` and `Reduction` also passed. All thirteen `Page` instances, `Route`, `Orbits` and `FullTree` passed. `Page66` groups its two binary trees into named subtrees to bound elaboration time. The full image uses 16 first directions, with independent proofs for scores and graph exceptions. Six dense graph proofs have separate imports for the first and last eight choices of second direction. `QuickColumns.graph_of_quick` proves that the alternative incidence calculation implies the original graph test. Replaying `RankSevenTwo.Checked` requires both sets along with the proper projections and signed prices. All full-image parts, all twelve signed price proofs, and `Safe` passed. The audit of `RankSeven.Two.masks_safe` gave only the standard three axioms. The shared Python helpers still reproduce the row 16 numerical tables and the 22 sign, price and orbit files byte for byte.

For row 4 the new approach keeps the signs on the nine positions carrying the parity equations. `SignedCorePrice` proves the local loss and the transfer from a signed price to every decoder on the ambient cube. `SignedCoreStates` proves that one fixed reversal mask recovers the original orientations from the order of the vertices, independently of their coloring. Both passed. The proposed five discount tables are in `RankSevenFour.Restrictions`. `SignedCoreFlags` proves that a zero intersection of the five sets of failed orientations gives a single price valid for every coloring and every pair of frequencies. `RankSevenLiftBatch.EveryPrice` tests all seven fields simultaneously. Here the last two repeat the first two. These proofs, `RankSevenRemainingCores`, `RankSevenFour.Restrictions`, `Model`, `Bank`, `Values`, `Digits` and `Cache0` passed. Run `python3 handoff/rank_seven_four.py` to derive the numerical data and replays from the flags and quotient. The target is `RankSevenFour.Checked`. `FastCharge` and `Reversals` also passed. In particular the kernel checked all 120 incidence lists, all their colorings and all 512 orientations per list. `Charges0`, the other four Walsh transforms, `Proper` (all 66 proper projections) and the first five directions of the full projection passed. Keep the sixteen parts per direction separate to limit kernel memory. The remaining directions, price comparisons and final assembly have now passed. The audit of `RankSeven.Fourth.checked` gave only the standard three axioms. Both row 4 and row 16 are integrated into `PhysicalRemainder` and the rechecked `UpperProgress`.

For row 0, `python3 handoff/rank_seven_zero.py` derives the proposed bounds for five signed prices on eight positions. The first two prices use unequal weights. For the last price the second component of each flagged pair is zero. If an active cut had this restriction, the signed loss lemma would have to produce an edge in the empty exterior. This permits setting the charge to zero there. A separate search over lifts for all 67 projections found minimum mean gains 11/32, 1/4, 5/16, 5/16 and 3/64. This search guides certificate selection and is outside the proof. `Restrictions`, `Reversals`, `Bank`, `Values`, `Digits` and `Cache0` passed. The remaining four Walsh tables, price comparisons, full lift proof and `RankSevenZero.Checked` have now passed too.

The rank-three assembly target is `Levine.RankThreeComplete`. The packed lookups for the low-mass calculation have passed all 57 layout pages, all 25 target pages, all 50 mask pages and their lookup wrappers. These pages supply the data used by the separate price and graph proofs.

The low-mass graph generator is `python3 -B handoff/graph_replay/levine-emit-low-proofs.py`. The [span update](../Levine/GraphSpanFlatGrow.lean) leaves the span unchanged whenever a star address is already in the span. Otherwise it uses only the address bits present in this rank. The theorem `fastSlot_eq` proves pointwise equality with the earlier pruned traversal. Lean checked the first four choices and the full replay of chart 17 with this version. All 237 unsigned replays are included in the combined proof. Regenerate their group modules with `python3 -B handoff/graph_replay/levine-emit-low-proofs.py --unsigned 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19`. A complete replay of the 656 charts is still pending. Chart 0 passed the current replay. Its signed price checks are a separate obligation.

The general theorem `ChartWalshPrice.Adaptive.checked` in module `ChartWalshAdaptive` allows the exterior price to vary from one prefix to the next. `ChartWalshData.Row4_3498` passed as well. The new adaptive calculations for rank 4 index 1102 and rank 5 index 460 passed. Regenerate them with `python3 handoff/adaptive_walsh.py 4/1102 5/460`. NumPy proposes a short list of prices and Lean verifies the full search. These examples are now in the top-level filter. Use the full command near the top to reproduce its selection.

`LocalDoubleFast`, `LocalDoubleRouting` and `LocalDoubleFastSound` passed. `Fast.checked_of_routed` takes agreement on the incidence bits and base-2³² digits as input, and transfers fast price and minor checks on the lifted pairs to `PhysicalChartRanks.Checked`. The comparisons for ranks four, five and six have all passed, as has the theorem for pruning partial pairs.

To replay the book certificates and the integration target with a single worker, run

```sh
python3 handoff/serial_lean.py --memory 1800 Levine.UpperGraphCases
```

Before claiming completion, build the unconditional upper bound and equality from source and inspect their types and axiom dependencies.
