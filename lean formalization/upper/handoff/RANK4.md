# Rank-four unsigned graph checks

Run `python3 -B handoff/unsigned_charts.py 5674` from the upper project. The generator reads the quotient basis and proposes two marked edges. It also emits a partition of the 128 possible first stars into eight ranges. The [general theorem](../Levine/GraphSpanUnsigned.lean) checks that a successful traversal with no permitted residual leaves proves the result for every orientation.

The kernel accepted `Levine.RankFourUnsigned.Chart5674.Checked`. The `Data` and `Valid` modules verify the correspondence between chart addresses and cuts, the completeness of the star buckets and the costs at every cut. Eight consecutive intervals cover all 128 choices for the first star. The theorem `RankFourUnsigned.Chart5674.checked` combines them and rules out a high score above quotient 5674 for every orientation. The [middle-rank index](../Levine/ChartWalshData/PivotSelection.lean) uses this theorem.

## Fixed cut spaces and signed checks

The generators in `handoff/fixed_space.py` and `handoff/fixed_signed.py` start with an exact cut space passed to them by a price tree. [FixedSpaceRoutes](../Levine/FixedSpaceRoutes.lean) verifies an explicit transport to a signed layout for each terminal. [SignedStarPairs](../Levine/SignedStarPairs.lean) reduces the cost of its orientation check. Complementing the local hats preserves every cut and the normalized orientation key. Lean checks both the list of cuts and the pairing before replacing the sum by twice the sum on one half.

Lean has checked all 21 blocks of signed layouts using the [cut tables](../Levine/RankFourSigned/Bank.lean) and [individual prices](../Levine/RankFourSigned/Prices.lean). The [combined proof](../Levine/RankFourSigned/PositiveLayouts.lean) covers all orientations of the 273 archived unsigned records whenever the recorded stars occur in the physical graph. For each quotient representative, a separate argument must still prove that every high graph reaches a covered layout.

### Reusing a search under a change of coordinates

[The relabeling lemma](../Levine/ChartWalshRelabel.lean) checks two identities at every address in the chart. The proposed change of the four formal coordinates must carry the word to the word at its proposed new address. Membership of the old address in the source space must agree with membership of the new address in the destination space. The basis change is invertible, and the rank check ensures distinct addresses give distinct words. Thus the address map is injective and hence bijective. The proof transports the cut map, projected image, score and catalogue witness. It never assumes a symmetry of the decoder.

For [chart 2112](../Levine/FixedSpaces/Chart4_2112Relabel.lean), Lean has checked one graph search and two changes of coordinates. This covers the three exceptional spaces sent to this checker. The [complete chart proof](../Levine/ChartWalshData/SignedPivot4_2112.lean) checks the remaining price tree as well. To compare the generated inputs and proofs with the files in the tree, run `python3 -B handoff/fixed_signed.py 2112`. To generate a fresh copy in a separate directory, add `--out DIRECTORY --write`. For the full chart, use `python3 -B handoff/star_walsh.py --frames --priced-packets --sparse-occupancy --fixed 4/2112` to write the file to `Levine/ChartWalshData`. Chart 307 retains its two original independent searches and omits `--sparse-occupancy`.

The [complete proof of chart 307](../Levine/ChartWalshData/SignedPivot4_307.lean) has passed. Its two fixed-space searches cover 496 ordered layouts. The [routing table](../Levine/FixedSpaces/Chart4_307Index.lean) sends eight to the published catalogue and the other 488 to 122 local layout representatives. The remaining cut spaces are covered by the price and graph tests in the chart proof.

For [chart 234](../Levine/FixedSpaces/Chart4_234Relabel.lean), the four fixed-space proofs share one [compact table](../Levine/FixedSpaces/Chart4_234Flat.lean). [The verification theorem](../Levine/SignedStarFlat.lean) checks each copied entry against its source, including the upper bound used when an exact orientation calculation is omitted.

## Historical handoff

The starting GitHub revision was `ff6695017a1df72fe1ed3e7b68f41ea97cc57b5d`. The rank-four graph obligation remains open. The three evidence levels below matter when resuming.

## Checked in Lean

- Lean 4.24.0 accepted `Levine.GraphSpanRoot.visit_of_branches` and `run_of_first` against the `withNat` version of `GraphSpanSearch.visit`. These are generic ways to split a proof of exhaustive graph traversal. There is also a bare-core splitter in `GraphSpanKernelRoots.lean`.
- Lean compiled `Levine.RankFourSigned.Chart1028.Chart` and `Membership` with a 500 MiB memory cap. The kernel proved `Chart1028.table_agrees`, which checks the optimized vertex/address buckets against the chart’s vertex lists and address function. This does **not** prove acceptance of the traversal.

## Replayed outside Lean

- The native rank-four physical census reproduced the exact 273 signed records in the sealed release. Its output SHA-256 is `77dca0baad0eb8a57a365611c62f5f233580f298c79a21f1defe7043dbe219f0`. The search considered 2,874,551 undirected candidates after its root symmetry and unsigned screens. The uniform signed test left 4,704 orientations on 3,046 layouts across 87 chart representatives. After the weighted tests, the 273 records occupy 38 charts and 266 distinct unordered star multisets. They exactly match Lean’s raw indices 1193 through 1465, with published indices 166 through 333.
- Among these 168 published signatures there are 165 distinct ordered star lists. Of the 1,024 normalized orientations per list, 208 pass the uniform price. The published list accounts for 168 of these. Exact integer evaluation excludes the other 40, including four new nonnegative price vectors obtained by LP discovery. Those vectors can be recovered from `extra.py`. The source in `Levine/RankFourSigned` represents all these checks. The full `PositiveLayouts.listed` proof was awaiting its Lean build at pause.
- The independent `scan_chart.cpp` uses the least uncovered edge, counts both incidences including equal star masks, and records every reachable binary cut space. For all 5,952 chart representatives it visited 2,772,215,835 nodes and 323,861,725 finished layouts. Surjectivity of the projected cut space, the odd-graph condition and the 16 marked bounds leave 5,601,926 layouts on 2,133 charts. This enumeration does not divide by chart symmetries. The per-chart results are in `rank4/cutclasses.tsv`, with columns `chart mass nodes completed residual partial_spaces`. The native release replay before and after weighted pricing is in `rank4/uniform.tsv` and `rank4/signed.tsv` respectively. In the former, the columns are chart, number of uniform-positive orientations, then vertex stars. In the latter they are chart, normalized orientation, then vertex stars.
- Chart 1028 has basis `[1,10,80,640]` and mass 48. Its 453,537 nodes yield 65,888 completed layouts. The marked screens leave 11,688 layouts representing 1,044 cut masks. Four exterior prices cover 1,014 masks. The remaining 30 give 960 layouts in 52 unsigned orbits under a stabilizer of size 24. Eight orbits reach published positive layouts (96 occurrences); all 1,024 orientations of each of the other 44 orbits pass the uniform upper bound. These counts were checked outside Lean.

## Outstanding Lean work

1. Build `Levine.SignedStarTerminal`, then `Levine.RankFourSigned.PositiveLayouts`. The latter’s hypothesis identifies an unsigned leaf with one of the actual 266 archived layouts. It does not claim that every physical graph occurs among them. The sources include 2,275 cut profiles for the terminal checks, reusing 507 existing profiles.
2. Build the chart-1028 submodules `MaskPrices` and `Routes`. The former uses `PhysicalCutMasks.Exterior.Certificate.rejects` with `ChartPackedColumns.columns_read`. The latter uses transport to a signed terminal or one of the 44 uniformly excluded layouts. These physical wrapper modules, including their placement certificates, were not yet typechecked. The last edit of these modules separates the kernel traversal’s integer/list lookup from the proofs for each returned record. Repair any elaboration failures before counting the row.
3. Prove `Chart1028.table.run Chart1028.accepts = true`. No such theorem is currently in the source. A whole-tree Lean `#eval` was interrupted for resource coordination and produced no result. Use `Kernel.Table.slot` and `Kernel.Table.run_of_segment` in `GraphSpanKernelRoots` to certify independent first-star subtrees. There are 128 first-star choices here. Prove chart field correctness `chart.valid 1028 = true` and the rank using `Archive.dim_of_rank (Archive.dims4 ...)`. Apply `Kernel.Table.sound`, then `GraphCutSpan.chart`; its mask/leaf callback splits the accepted disjunction and uses `paid_sound` or `route_sound`. Export `PhysicalChartRanks.Checked (Archive.basis 4 1028)` and integrate it with the current graph remainder. No end-to-end rank-four representative was reported kernel-closed by this lane.
4. Scale the reductions to the remaining representatives that the other graph and LP lanes have not closed. Even a complete check for row 1028 would cover only that row. The `cutclasses.tsv` file can prioritize the next few. In particular, only 172 mass-54 charts have any residual after the native marked tests (1,906 layouts in total); many of these overlap the separate LP lane.

## Reproduction on a fresh checkout

The checked Lean sources themselves contain all needed witness data. From the repository root, the following commands regenerate the numerical discoveries in scratch space. The helpers require C++17, Python 3.11, NumPy and SciPy. `capture.py` takes the quotient table from the [manuscript certificates](../../../paper/certificates.zip) and uses the shared recorder in `rank5/capture.cpp` with rank-five pruning disabled. Both surveys use the release price bank in `raw_weights.txt`.

```sh
export LEVINE_RANK4_WORK="${TMPDIR:-/tmp}/levine-r4-signed"
export OPENBLAS_NUM_THREADS=1
scripts="lean formalization/upper/handoff/rank4"
python3 "$scripts/capture.py"
c++ -O3 -std=c++17 "$scripts/scan_chart.cpp" -o "$LEVINE_RANK4_WORK/scan_chart"
"$LEVINE_RANK4_WORK/scan_chart" "$LEVINE_RANK4_WORK/quotients.data" 0 5951 > "$LEVINE_RANK4_WORK/cutclasses.tsv"
"$LEVINE_RANK4_WORK/scan_chart" "$LEVINE_RANK4_WORK/quotients.data" 1028 1028 "$LEVINE_RANK4_WORK/layout1028.tsv"
python3 "$scripts/termanalyze.py"
python3 "$scripts/extra.py"
python3 "$scripts/chartprices.py" 1028
python3 "$scripts/rowlinks.py" 1028
python3 "$scripts/prepare1028.py"
```

The three following generators rewrite their corresponding Lean witnesses in the checkout. Review a diff afterwards. The portable wrappers were assembled from the working discovery scripts at pause; they have not been rerun end to end in this new location.

```sh
python3 "$scripts/lean_data.py"
python3 "$scripts/build1028.py"
python3 "$scripts/replay1028.py"
```

For verification, use the project’s pinned Lake environment from `lean formalization/upper`. Coordinate process limits with the central build so the large book, graph and mathlib tasks fit in memory.

```sh
lake build Levine.SignedStarTerminal
lake build Levine.RankFourSigned.PositiveLayouts
lake build Levine.RankFourSigned.Chart1028.MaskPrices
lake build Levine.RankFourSigned.Chart1028.Routes
```

The active workers for this lane were stopped at the user’s pause. No background watcher is required.
