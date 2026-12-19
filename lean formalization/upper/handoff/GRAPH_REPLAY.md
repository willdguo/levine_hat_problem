# Low-mass graph verification

See [the current handoff](RESUME.md) for the full build status. The generator uses `GraphSpanFlatGrow` directly for 151 charts, including chart 17. The other 505 use `GraphSpanFlatLock`. Both variants prove the same graph search with the same terminal condition. A complete replay is pending.

The second variant verifies the full 32,768-bit set of admissible closed-edge masks once per chart. All sixteen intervals of root choices then reuse that result. At a leaf the packed population count sums the eight columns of the sixteen bytes separately. Each byte holds a count of at most eight, so no carry enters a neighboring byte. Reduction modulo 255 sums the bytes exactly because 256 is congruent to 1 and the total is at most 128. The Lean proofs `ByteSum.pop128_eq` and `Table.lightSlot_eq` identify these computations with the original count and traversal. The chart data and signed endpoint criterion stay unchanged.

The 360 signed replays with archive indices at least 128 use `GraphSpanIndexCore` for the endpoint lookup. It compares the full list of recovered stars, preserving multiplicity. `RankThreeLowCharts.findStars_eq` proves equality with the existing insertion-sort lookup on every input. The import of the general sorting library is deferred to the assembly, which still proves `Row k` for each chart.

## Historical graph replay notes

The work starts from `ff6695017a1df72fe1ed3e7b68f41ea97cc57b5d`. This lane owns the exhaustive unsigned star search for the 656 rank-three representatives of quotient mass below 26 that remained in `PhysicalRemainder.Required`. The higher-mass rank-three charts and the signed endpoint catalogue are separate lanes. The main theorem still has open hypotheses.

## Results and trust status

* An independent Python enumeration visited every star double cover of each low-mass representative, including repeated hats with the same star. For 237 charts, each full layout either misses the required quotient, is bipartite, or passes an unsigned marked-edge price. For the other 419 charts, 116,067 layouts require a signed endpoint check. Their chart-local IDs and sorted star masks are the inputs to `RankThreeLowData.stars` and `RankThreeLowSigned.listed`.
* `Levine/RankThreeLowCharts/Data00.lean` through `Data54.lean` contain the finite inputs. The 656 `ReplayNNNN.lean` modules encode the exhaustive checks. `First17.lean` separates four root choices from `Replay0017`. The input and replay sources occupy approximately 5.1 MiB. Their effective validation requires checking the compiled Lean declarations, the physical soundness bridge, the endpoint lookup, and the final rank-three assembly. The full replay has not passed.
* The local Lean 4.24 kernel checked the generic cut-span invariant (`GraphCutSpan.span_read`), the exhaustive-search lemma (`GraphSpanSearch.reached` is in namespace `Levine.GraphCutSpan`), the arbitrary-width price summation (`GraphCutSpan.pays_sum`), the ordering and checked-index lemmas in `GraphSpanMachine`, and the pure arithmetic and root sharding definitions in `GraphSpanKernel` and `GraphSpanKernelRoots`. Public declaration names include `Levine.GraphCutSpan.reached`, `Levine.GraphCutSpan.LayoutIndex.found`, and `Levine.GraphCutSpan.Kernel.Table.run_of_segment`.
* `PhysicalStarParity.lean` factors the parity form out of `PhysicalLeafWitness.lean`. The kernel checked the stronger `GraphPrefixParity.Witness.excludes` for a cycle on already closed edges. In the rank-three discovery run the parity test alone recovered exactly the 42 previously known physically impossible charts. The implementation for the 656 charts uses the full cut span.
* `GraphSpanKernelSound.lean` bridges the lightweight checker to the mathematical star search. Its debugging run was stopped under the global Lean process cap. `GraphSpanChart.lean` connects a represented mask to its quotient projection, bipartite exclusion, marked price, and terminal leaf. This file has not completed elaboration. In particular, inspect the linear-map and cast rewrites in `fiber_mem` and `chart_paid` on the first build.
* The initial one-shot kernel experiment on chart 17 had 47,035 native search nodes and was interrupted after about ten minutes under heavy memory contention. A lightweight prototype verified the first single root choice in 1.33 s including process startup. The prototype used simplified definitions. The four-choice production receipt `Levine.RankThreeLowCharts.First17` was queued, and no successful production replay receipt for this lane was observed before the pause.

## Resume and integration

Run Lake from `lean formalization/upper`, using the project's pinned toolchain and the coordinator's process limit. The following targets are independent except for their imports.

```sh
lake build Levine.GraphSpanKernelSound
lake build Levine.GraphSpanChart
lake build Levine.RankThreeLowCharts.First17
lake build Levine.RankThreeLowCharts.Replay0017
```

`GraphSpanKernelRoots` splits each chart's 64 first-star choices into 16 intervals. If one production interval is too costly, split it further and assemble it with `Kernel.combine`. Benchmark one completed chart before launching all 656. `GraphSpanKernel` is core-only. Its bucket entries carry both the actual physical star and the chart address. `Kernel.Table.agrees` checks those addresses. The allowlist for a residual layout only proposes a signed-record index. `LayoutIndex.found` compares the decoded list to the entire sorted star multiset and restores the actual physical hat ordering.

After the first production chart passes, finish the following assembly (no complete assembly file has been written in this lane).

1. For each row `k`, prove `rowK.chart.valid k = true` by kernel reduction. Supply the chart rank with `Archive.dim_of_rank (Archive.dims3 k ... ...)` and use `MarkedCutTable.all_words` for the game prices. The numerical module already supplies `tagsK` and `replayK` when it builds.
2. Apply `GraphCutSpan.Kernel.Table.sound` and then `GraphCutSpan.chart`. The terminal callback receives the actual projected range, the `Represents` predicate and `LowStarChart.Pattern`. The callback is empty on each of the 237 unsigned-only charts. For each of the 419 other charts, apply `indexK.found` to the predicate `indexK.hits (RankThreeLowData.stars k) s` and then `RankThreeLowSigned.listed k id`.
3. Prove in Lean, over the 1,522 archive indices, that each row required by `PhysicalRemainder.remaining 3` is either selected by `RankThreeMass26Complete.selected` or is one of the 656 generated low-mass indices. The compact `selectedThree` and `remaining_three` from `MarkedCensusThree` avoid unfolding the earlier numerical tests. Feed this split and the per-chart proofs to the parent physical-census assembly.
4. Inspect `#print axioms` for the integrated theorem and do the pinned clean build. Continue the separate rank-four through rank-seven and book obligations.

## Discovery and regeneration

`graph_replay/stage.py` restores portable Python scripts, the two exact chart ID lists, all 419 chart-local residual layout files and the native scan outputs. These materials suffice to reconstruct the low-mass data files without running the long sealed-release searches. The archive is approximately 555 KiB. It contains data and logs, with no Lean build products. From the repository root, choose a new staging directory and run:

```sh
python3 'lean formalization/upper/handoff/graph_replay/stage.py' /tmp/levine-low-r3-resume
python3 /tmp/levine-low-r3-resume/levine-emit-low-charts.py
python3 /tmp/levine-low-r3-resume/levine-emit-low-proofs.py
```

The last two commands regenerate the numerical Lean source files in the checkout. To repeat independent discovery, run `levine-prefix-budget-probe.py 3 0 1522` and `levine-mask-cost-probe.py 3 0 1522` with stdout redirected to the staged `levine-prefix-budget-scan.txt` and `levine-masks-outstanding.txt`, respectively, then run `levine-low-r3-leaves.py` from the repository root. Its JSON files give each layout in reverse insertion order, including vertex multiplicities. The signed catalogue consumes their nondecreasing sort. The Python scripts are specialized to rank three in the bit-sliced price and generator paths.

All research, generation and verification processes owned by this lane stopped before the handoff was written. Resume build jobs only after coordination with the parent process owner.
