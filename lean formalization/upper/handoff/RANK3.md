# Rank-three physical census

The source covers the two mass ranges through separate reductions. **The full rank-three theorem still awaits Lean verification.** The numerical counts below come from exact integer certificate replay in Python or C++. The linear-programming solver proposed weights. Every accepted price was reevaluated with integer arithmetic.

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

`RankThreeLowData.stars k id` returns the ascending list of vertex masks for the zero-based local ID. The graph replay must establish that this list covers the residual layouts. `RankThreeLowSigned.listed` takes the resulting `LowStarChart.Pattern`, an ambient decoder, and its high-score hypothesis, and produces `VisibleCensus.Listed`. The module `RankThreeLowUniversal` proves `RankThreeLowSigned.listed_of_profile` for any bank of prices meeting the three finite checks. `RankThreeLowAssembly` supplies the bank and its 32,768 cap checks. `RankThreeLowSigned` supplies the move and price checks. The layout and target pages each store 64 records in one integer. A 17-bit offset gives the start of each chart’s layout range. These changes preserve distinct vertices with equal star masks. `RankThreeLowData.PackedMoves.sound` verifies that moving every packed star at once gives a valid coordinate change. It checks an injection of vertex indices even when star masks coincide.

`RankThreeLowModel.cut_word` proves that repeatedly doubling the cut table by XOR reads off exactly the two endpoints in each edge slot. The checker verifies the cut identity and width once for each of the 10,516 used cuts. Width 15 marks an unavailable entry, which the row test rejects. The width table and profile index use four and sixteen bits per cut respectively. Both are packed to avoid repeated array traversals in the kernel. The active-word masks are stored in groups of 32 with an eleven-bit width field. The low-mass price checks use an orientation-independent width for most local words. The sparse mask selects 330,401 complementary pairs across 50,489 representatives, averaging 6.54 pairs per row. Both local words occur in the mask. The checker verifies their complementary pairing and matching cut labels. Complementing a local word flips all fifteen edge signs. The two fragments of the orientation key both change by XOR with 8, so the combined key is unchanged. Lean proves the resulting two profile tables equal. The checker evaluates one table per pair and doubles the sum. Lean checks the implication from the sparse test to the uniform-price theorem in `RankThreeSparse.sound` (`RankThreeSparseUniform.lean`). `LowSignedUniformArithmetic` extracts the existing numerical definitions into a lightweight import. `PhysicalSignedSheets` was updated to import the moved private arithmetic lemmas.

## Checked in Lean

The following checks used Lean 4.24.0 and cached imports. They do not establish a clean build of the entire dependency tree.

- `RankThreeExteriorCharts.Row.checkedWith` and `RankThreeCircuitCharts.Receipt.checkedWith` establish soundness of their respective tests. The circuit proof was rebuilt from `PhysicalLeafWitness` through the star search, tables and chart data.
- `RankThreeSparse.sound` and `RankThreeLowSigned.listed_of_profile` check the low-mass argument with the cap, move and price checks as explicit hypotheses. Lean verified that decoding the 193 terminal entries gives exactly `RankThreeTerminal.signatures`, in order.
- `#print axioms` on the circuit, sparse and low-mass proofs above reports only `propext`, `Classical.choice` and `Quot.sound`.
- All 48 `RankThreeCutProfiles` blocks, their assembly and `RankThreeSignedPrice` passed. The accelerated bracket check is proved sound in `RankThreeFastBracket`. It adds an edge by propagating the carry of one Boolean plane and builds repeated blocks by multiplication.
- `RankThreeSparseFast` and `RankThreeSparsePairs` passed, as did `RankThreeLowTest` and `RankThreeLowUniversal` after the switch to paired evaluation. A kernel test with the local cut bank for target 118 checked both the full and paired sparse prices. The pairing proof and that test use only the three standard axioms above.
- All 81 `RankThreeLowProfiles` blocks passed, covering 7,709 new cut profiles. The assembled bank, `RankThreeLowModel`, all 32,768 `RankThreeLowCapChecks` entries and `RankThreeLowAssembly` passed. The resulting theorem `RankThreeLowSigned.listed_of_checks` still requires the move and target tests.
- Lean rebuilt all 57 layout pages, 25 target pages, 50 active-mask pages and their low-mass wrappers. An independent Python comparison found identical decoded values for all 116,067 layouts, 50,489 targets, 50,489 masks and 1,523 offsets after packing. The first 2,048-move shard passed on the previous page representation. The new pages still need the full move and price checks.
- Other checked modules include `RankThreeLowTargets.Prices` and `RankThreeExteriorRows.Block00`. Standalone local-bank tests checked individual prices at targets 125 and 703.
- The generator limits each price reduction to at most 1,024 local words. It produced 12,746 contiguous intervals covering the 50,489 targets. Checking those interval endpoints does not verify the price inequalities.

The three high-mass row dispatch proofs now introduce the ambient dimension and endpoints explicitly. The corrected proofs passed a reduced-data elaboration test. Checking every numerical shard and the final selection and count theorems is outstanding.

## Resume

Use the upper project's pinned toolchain and the coordinator's bounded job queue from `lean formalization/upper`. Request the following targets in order and repair the first reported errors. Repeated independent Lake builds can consume large amounts of memory.

1. `Levine.RankThreeLowUniversal`, `Levine.RankThreeExteriorCharts` and `Levine.RankThreeCircuitCharts` check the shared arguments before loading the full price banks.
2. `Levine.RankThreeExteriorRows.Block00`, `Levine.RankThreeCircuitRows.Block00`, `Levine.RankThreeSignedPrice`, and `Levine.RankThreeUniformLayouts.Block00`.
3. `Levine.RankThreeMass26Complete`, `Levine.RankThreeLowAssembly`, then representative shards `Levine.RankThreeLowMoveChecks.From000000` and `Levine.RankThreeLowPriceChecks.From000000`. Measure actual shard time before projecting completion.
4. `Levine.RankThreeLowSigned`, followed by the graph-replay lane's complete low-mass theorem. Inspect `#print axioms` on the public combined result. Native output counts are not a substitute for this step.

The existing Lean sources already hold all data required for these builds. No discovery programs, JSON, compilers other than Lean, or external solver outputs are needed. For future changes, the portable discovery and emission sources are in `handoff/rank3-generators`. They require Python with NumPy and SciPy for discovery and an ordinary C++17 compiler for two numeric passes. `LEVINE_R3_WORK` chooses a writable workspace for intermediate files. The default is `.rank3-work` under the current directory.

To reproduce the numerical handoff, run from a scratch copy containing the repository's `lean formalization/upper/Levine` sources. Run the Python discovery scripts in this order: `exterior`, `compact`, `geometry`, `last`, then `signed` (all filenames start with `levine-r3-`). For low mass, supply the graph-replay lane's `levine-low-r3-leaves/chart-<k>.json` and `open-419.json` inside the intermediate workspace and run `orbits` and `low-data`. To run either C++ checker, give it text lines of the form `chart_id target_id vertex_count ascending_star_masks...` for every target in `levine-r3-orbits/chart-<k>.json`. The outputs of `low-orient.cpp` and `sparse.cpp` are named `levine-r3-canonical-bad.txt` and `levine-r3-sparse-list`. The `low-signedlp` script reads the former. The remaining generator scripts encode these exact results as Lean data. Historical emitters also produce early assembly wrappers. Preserve the hand-edited wrappers in the current Lean sources when regenerating numerical pages.
