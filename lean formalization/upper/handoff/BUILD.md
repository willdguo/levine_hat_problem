# Lean build handoff, December 3, 2026

The verified starting revision of GitHub `main` was `ff6695017a1df72fe1ed3e7b68f41ea97cc57b5d`. This checkpoint contains work above it. The unconditional upper bound and equality are still open. A partial build or an externally generated certificate does not discharge the remaining Lean hypotheses.

## Environment

The upper project pins Lean 4.24.0 (`797c613eb9b6d4ec95db23e3e00af9ac6657f24b`) and mathlib `f897ebcf72cd16f89ab4577d0c826cd14afaafc7`. Its nine dependencies are recorded in `lake-manifest.json`. On the original Apple Silicon machine, the compiler is in `/private/tmp/lean-4.24.0-darwin_aarch64/bin`. Put that directory first in `PATH` if it is still present. On another machine, Elan can select the same release from `lean-toolchain`.

From a fresh checkout, run the following from the repository root. Lake will restore the pinned package revisions. The original run fetched the transitive closure of 66 mathlib imports (3,168 cache entries); the ordinary cache command below also includes the other mathlib modules. Ensure the ProofWidgets checkout has tag `v0.0.74` if using a manually shallow-cloned dependency checkout. An ordinary Lake clone records the tag.

```sh
cd 'lean formalization/upper'
lake --version
lake exe cache get
```

On the 16 GiB host use **at most three simultaneous Lean proof processes across all workers**. A book-table replay, a shared build, and a short debugging run can each use one slot. Multiple unbounded processes grew macOS swap to about 29 GiB. After the independent jobs stopped, small modules fell from roughly one minute each to 4–11 seconds. Use a single kernel thread for each numerical replay. The original shared scheduler used the commands below to preserve standard Lake traces while capping the local build. Only `weakLeanArgs` differ in the temporary configuration.

```sh
export LEAN_NUM_THREADS=1
mkdir -p .lake
sed 's/\["-s131072"\]/["-s131072", "-M1800", "-j1"]/' \
  lakefile.toml > .lake/levine-replay-config.toml
lake -f .lake/levine-replay-config.toml build Levine.GameValue
```

For further targets, replace `Levine.GameValue` with a module name below or in a lane handoff. Start with one target, inspect its diagnostics, then run dependent modules. For the full existing project use its sequential table driver `sh check.sh` with `LEAN_NUM_THREADS=1`. Individual experimental files need explicit builds until the main project imports them. Transient `.lake` files, toolchain downloads, temporary process IDs, scheduler logs and caches are machine-specific. The standard Lake commands reproduce the checks without the temporary scheduler.

## Verified milestones

The following targets succeeded in the pinned compiler. This is a selection of checked entry points, not a claim that every sibling file builds.

| Component | Successful entry points |
| --- | --- |
| Game and lower bound | `Levine.Game`, `Levine.LowerBridge`, `Levine.GameValue`. `winProbability_liftFiniteStrategy` and `CyclicLower.measurable_arbitrarily_close` report only `propext`, `Classical.choice`, `Quot.sound`. |
| Fourier and packed sums | `Levine.CubeFourier`, `Levine.RankSevenAmbient`, `Levine.RankSevenPacked`, `Levine.RankSevenSpectrum`, `Levine.PhysicalFourierBounds`, `Levine.ChartPackedColumns`, `Levine.SevenLaneSum`. The last proves `exists_nonnegative` for the seven biased 32-bit fields. |
| Physical masks and minors | `Levine.LowSignedBits`, `Levine.PhysicalCutMasks`, `Levine.PhysicalCutMaskIndex`, `Levine.PhysicalCutMaskPrice`, `Levine.PhysicalPrefixSearch`, `Levine.GraphicMinorDual`, `Levine.PhysicalMinorReceipt`. |
| Rank seven | `Levine.RankSevenCoreStars`, `Levine.RankSevenFastStars`, `Levine.RankSevenRemainingCores`, `Levine.RankSevenFifteen.Bank`, `Levine.RankSevenFifteen.Values`. |
| Rank six | `Levine.RankSixSigned.Score`, `Levine.RankSixSigned.Glue`. The `Score` build also checked `Cuts01`–`Cuts13`, `Bank` and `Numeric`. |
| Ranks three and five | `Levine.RankThreeCutProfiles.Block00`, `Levine.RankThreeLowData.Page00`, `Levine.RankThreeLowProfiles.Block00`, `Levine.RankThreeLowTargets.Prices`, `Levine.RankFiveSigned.BracketData`, `Levine.RankFiveSigned.Cuts00`, `Levine.RankFiveSigned.Prices`, `Levine.RankFiveSigned.ExtraCuts000`, `Levine.RankFiveSigned.ExtraPrices`, `Levine.LowSignedUniformArithmetic`. |
| Large existing tables | Both `Levine.RankEightDoubledTransform` and `Levine.RankEightTetrahedronTransform` succeeded. The slower table took 439 seconds. |

At the pause, the edited `UpperProgress` imported 1,940 local modules including itself. Of those, 175 had a Lake trace and an `.olean` at least as new as its own source in this checkout. This measures reusable build progress; it does not certify that every transitive input is current. A normal `lake build` performs the authoritative trace check. Of 148 timed baseline modules, the median elapsed time was 7.1 seconds, mean 19.6 seconds and 90th percentile 42.7 seconds. Allow roughly 8–24 hours to replay the existing baseline on this host, with significant uncertainty from the unmeasured tables. New certificate generation and formalization are additional work.

## First diagnostics on resumption

1. `Levine.PhysicalCutMaskCoordinates`, at the proof of `quotient_read`, leaves `vector (PackedActions.digit (Archive.words r k) ↑j) = vector (RankSeven.Ambient.column r k j)` in the true branch. The two columns are definitionally equal. Add `RankSeven.Ambient.column` to the final `simp` or close that branch with `rfl`, then build the module. This is the known downstream issue after extracting `LowSignedBits`.
2. `Levine.ChartWalshBranch` rejected the local identifier `matches` in `nonnegative_at` (line 75 at first replay). Rename the binder and its references and rebuild. `Levine.PhysicalFourierBounds` already passed.
3. `Levine.RankSevenFifteen.Cache0` and `.Cache1` failed to elaborate generated numeric leaves (`OfNat (Table 0) 112` in `.Cache0`). Inspect the leaf constructor needed by `Table 0`. Fix the shared generator and validate one cache before regenerating or replaying the other six.
4. Validate `Levine.RankEightFourier` on its concrete rank-eight cases after the generic pairing lemmas moved into `Levine.CubeFourier`. Validate `Levine.PhysicalCutMaskStars` and `Levine.PhysicalLeafWitness` after the mask import split. Resume the separate graph and book obligations according to their handoffs. When both have unconditional proof terms, run a clean build and `#print axioms` on the actual unrestricted equality.
