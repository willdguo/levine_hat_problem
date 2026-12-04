# Rank-three physical census

The source covers the two mass ranges through separate reductions. At the pause, **the complete rank-three theorem had not been checked by Lean**. The numerical counts below come from exact integer certificate replay in Python or C++. The linear-programming solver proposed weights. Every accepted price was reevaluated with integer arithmetic.

| Remaining in the original graph theorem | Count | Source |
| --- | ---: | --- |
| Rank-three archive representatives | 1,218 | Upstream theorem `PhysicalRemainder.three_count` |
| Mass at least 26 | 562 | `Levine.RankThreeMass26Complete` |
| Mass below 26 | 656 | Star enumeration owned by the graph-replay lane, followed by `Levine.RankThreeLowSigned` |

## High mass

The 562 rows divide into 307 paid by exterior weights alone, 203 requiring impossible star configurations, and 52 requiring signed graph prices as well. Exactly 438 unsigned layouts reach the last step. The uniform price bounds all 1,024 normalized orientations for every one of them. The 307 exterior-only charts use 639 selected price vectors across 37,147 admissible normal slots. The sparse, orientation-specific low-mass checker described below is separate from these 438 uniform-price proofs.

The source entry points are `RankThreeExteriorCharts.Row.checkedWith`, `RankThreeCircuitCharts.Receipt.checkedWith`, `RankThreeSigned.rejects`, and `RankThreeMass26Complete.heavy`. The final module also contains the proposed kernel count of 656 remaining rows.

## Low mass

The input consists of 479 mass-24, 111 mass-22, 60 mass-20, five mass-16 and one mass-12 chart. The graph-replay lane accounts numerically for 237 charts by prices before signed analysis. It provided 116,067 residual layouts on the other 419 charts, in deterministic per-chart order. An orbit witness maps each layout to one of 50,489 representatives under a change of the four formal coordinates. Exact uniform pricing leaves 2,742 signed cases on 1,060 representatives. A portfolio of 52 integer vectors pays 2,549. All 193 remaining ordered signatures occur literally in the pre-existing `RankThreeTerminal.signatures` table.

`RankThreeLowData.stars k id` returns the ascending list of vertex masks for the zero-based local ID. The graph-replay lane proves coverage by this list. `RankThreeLowSigned.listed` takes the resulting `LowStarChart.Pattern`, an ambient decoder, and its high-score hypothesis, and produces `VisibleCensus.Listed`. Its proof splits into `RankThreeLowSigned.listed_of_checks` in the `RankThreeLowAssembly` module, `RankThreeLowMoveChecks`, and `RankThreeLowPriceChecks`. The packed data preserves distinct vertices with equal star masks.

The low-mass price checks use an orientation-independent width for most local words. The sparse mask selects 330,401 complementary pairs across 50,489 representatives, averaging 6.54 pairs per row. Each selected pair is represented by both of its local words. `RankThreeSparseUniform.sound` is the proposed Lean bridge to the existing uniform-price theorem. `LowSignedUniformArithmetic` extracts the existing numerical definitions into a lightweight import. `PhysicalSignedSheets` was updated to import the moved private arithmetic lemmas.

## What Lean had checked at pause

The build coordinator reported successful builds of the following modules. A page of raw data only verifies that the page elaborates. A profile shard checks its individual numerical inequalities.

- `Levine.RankThreeCutProfiles.Block00`
- `Levine.RankThreeLowData.Page00`
- `Levine.RankThreeLowProfiles.Block00`
- `Levine.RankThreeLowTargets.Prices`

There was no successful full build observed for the new chart, move, signed-price or aggregate rank-three theorems. The sparse proof and the 562-row assembly still need elaboration and correction if Lean reports errors. A preliminary isolated microbenchmark was interrupted. Its timing does not establish a full-build estimate. The main theorem still requires the other quotient ranks and the outstanding book proof.

## Resume

Use the upper project's pinned toolchain and the coordinator's bounded job queue from `lean formalization/upper`. Request the following targets in order and repair the first reported errors. Repeated independent Lake builds can consume large amounts of memory.

1. `Levine.LowSignedUniformArithmetic`, `Levine.RankThreeSparseUniform`, `Levine.RankThreeExteriorCharts`, and `Levine.RankThreeCircuitCharts`.
2. `Levine.RankThreeExteriorRows.Block00`, `Levine.RankThreeCircuitRows.Block00`, `Levine.RankThreeSignedPrice`, and `Levine.RankThreeUniformLayouts.Block00`.
3. `Levine.RankThreeMass26Complete`, `Levine.RankThreeLowAssembly`, then representative shards `Levine.RankThreeLowMoveChecks.From000000` and `Levine.RankThreeLowPriceChecks.From000000`. Measure actual shard time before projecting completion.
4. `Levine.RankThreeLowSigned`, followed by the graph-replay lane's complete low-mass theorem. Inspect `#print axioms` on the public combined result. Native output counts are not a substitute for this step.

The existing Lean sources already hold all data required for these builds. No discovery programs, JSON, compilers other than Lean, or external solver outputs are needed. For future changes, the portable discovery and emission sources are in `handoff/rank3-generators`. They require Python with NumPy and SciPy for discovery and an ordinary C++17 compiler for two numeric passes. `LEVINE_R3_WORK` chooses a writable workspace for intermediate files. The default is `.rank3-work` under the current directory.

To reproduce the numerical handoff, run from a scratch copy containing the repository's `lean formalization/upper/Levine` sources. Run the Python discovery scripts in this order: `exterior`, `compact`, `geometry`, `last`, then `signed` (all filenames start with `levine-r3-`). For low mass, supply the graph-replay lane's `levine-low-r3-leaves/chart-<k>.json` and `open-419.json` inside the intermediate workspace and run `orbits` and `low-data`. To run either C++ checker, give it text lines of the form `chart_id target_id vertex_count ascending_star_masks...` for every target in `levine-r3-orbits/chart-<k>.json`. The outputs of `low-orient.cpp` and `sparse.cpp` are named `levine-r3-canonical-bad.txt` and `levine-r3-sparse-list`. The `low-signedlp` script reads the former. The remaining generator scripts encode these exact results as Lean data. Historical emitters also produce early assembly wrappers. Preserve the hand-edited wrappers in the current Lean sources when regenerating numerical pages.
