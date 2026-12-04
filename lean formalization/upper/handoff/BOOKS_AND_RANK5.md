# Regular-book prices and signed rank-five classification

Paused on December 3, 2026. The book scheduler, all its Lake and Lean children, and the native rank-five scans were stopped. All witness data required by the proposed Lean proofs are in the repository.

## Regular books

The theorem to build is `Levine.BookPair.Verified.all_current_diagrams` in `Levine/BookPairProgress/CurrentDiagramProof.lean`. Its inputs are a catalogue index and its membership in the 86-element list on GitHub main at `ff669501`. The proof supplies the price alternative for each member.

| Source group | Rows | What the sources supply |
| --- | ---: | --- |
| `ResidualPricesExistingArithmetic` | 21 | Fifteen existing numerical support theorems and six complete existing arithmetic batches, joined to new endpoint checks. |
| `ResidualPricesNewArithmetic` | 22 | Existing packed ledgers with 557,788 numerical tickets. The endpoint classifications use existing or newly supplied certificates. |
| `ResidualTransfers.Complete` | 43 | Regenerated ledgers containing 1,024,129 tickets. Each physical price theorem joins an exact endpoint search to its numerical support proof. |

The 43 regenerated endpoint searches also passed a separate complete executable replay. This is a discovery cross-check. The final proof invokes Lean's soundness theorem and checks closed Boolean equalities in the kernel. The largest regenerated ledger, row 1, has 200,597 tickets. Its endpoint search uses 199,128 tree nodes.

**Verification at pause.** The following nine regenerated ledger checks had standard project Lake artifacts: 2, 10, 11, 12, 13, 14, 37, 38 and 44. Rows 19 and 21 had also passed a separate pinned Lean run. These checks verify both numerical tickets and endpoint coverage. The physical row theorems need additional project dependencies and had yet to be replayed.

The standard project also checked the numerical batch for existing ledger 218, the adaptive subtree certificate for 25, and the new endpoint certificates for 8148 and 8264. A separate pinned Lean run checked endpoint certificates for 26, 28, 29, 91, 133, 134, 147, 8159, 8161, 8162, 8171, 8191, 8203, 8221, 8268, 8271, 8273, 8274 and 8280. Some of those early runs used the explicit declaration form before equivalent checks were consolidated in `EndpointChecks.lean`. Replay the final source. The combined theorem and its axiom report remain pending.

Large numerical checks live in `Levine/BookPriceWindows/`. The 408 shards each cover at most 4,096 tickets and 256 windows. `ResidualTransfers/WindowRanges.lean` proved both adjacent-batch composition lemmas in the pinned project. No individual range shard had completed its standard Lake replay at pause. The search tree modules name their saved positions explicitly. All proposed subtrees, integer costs and interval boundaries are checked by Lean.

**Observed issue.** One run of row 44 failed loading a toolchain `.ir` header. Its SHA-256 matched the original distribution and an unchanged retry passed. Row 21 was in progress during the stop and already had a successful earlier direct Lean run. The remaining source may still contain elaboration or numerical errors. Resolve the first failing module and rerun its target before claiming the corresponding row.

## Signed rank five

`Levine/RankFiveSigned/Published.lean` supplies a proposed `RankFiveSigned.listed` theorem for every orientation of a physical star list containing a rank-five raw record. The archive offsets are 1466 through 1684. The 219 raw signed records have 216 distinct unsigned lists. Their catalogue targets, 334 through 442, occupy 107 unsigned target layouts. Among the 1,024 orientations of each target layout, the uniform comparison leaves a total of 121. Of these, 109 match published signatures and 12 have explicit exterior prices.

`Levine/RankFiveSigned/Leaves.lean` extends the signed check to all **1,574** native uniform-positive layouts across **30** chart indices. These have 1,853 uniform-positive orientations. There are 741 additional unsigned orbits. Their 915 exceptional orientations all have explicit integer prices. The native signed outputs matched the 219 packed source rows in order. Once compiled, `RankFiveSigned.listed_of_test` takes an actual star pattern and `leafTest chart pos s = true`. It classifies every orientation on that pattern, including selectors that read extra hats.

**Verification at pause.** The standard Lake replay passed `BracketData`, `Cuts00`, `ExtraCuts000`, `Prices` and `ExtraPrices`. The remaining bracket pages, terminal and priced diagrams, transports, the complete leaf lookup, and the main rank-five theorem are pending. The archived 30-chart count guides witness generation. It cannot establish coverage of arbitrary physical graphs.

**Outstanding unsigned step.** Prove that every eligible physical graph in each remaining rank-five chart either admits an exclusion or reaches an accepted signed leaf. Chart **2647** was reserved as the next pilot. Its quotient basis is `[1, 10, 80, 642, 1282]` of mass 100. The native search reported 467,279 covers, 7,374 candidates for the signed filter, and two uniform-positive orientations. Both are excluded by signed prices. There is no Lean proof yet that this list of cases exhausts chart 2647. The signed lookup uses zero-based positions within the chart's rows in `handoff/rank5/uniform.tsv`.

## Resume in the pinned project

Run from `lean formalization/upper`. Install the project's pinned Lean 4.24.0 toolchain using Elan, then obtain the pinned mathlib cache. The handoff runner invokes the project's ordinary Lake build once per local module in dependency order. Lake's own traces allow interruption and resumption. Run one book replay at a time on a memory-constrained machine.

```sh
lake exe cache get
python3 handoff/serial_lean.py --memory 800 Levine.ResidualTransfers.Check0002 Levine.ResidualTransfers.WindowRanges
python3 handoff/serial_lean.py --memory 800 Levine.BookPriceWindows.Row0001Part000
python3 handoff/serial_lean.py --memory 1800 Levine.BookPairProgress.CurrentDiagramProof
python3 handoff/serial_lean.py --memory 1800 Levine.RankFiveSigned.Published Levine.RankFiveSigned.Leaves
```

The single-shard command gives an early check of the range command on the largest ledger. The initial small ledgers took 20–100 seconds each, including endpoint coverage, and observed first cut pages took 15–18 seconds. At those rates, budget roughly **12–48 hours** of serial runtime for the full book replay, in addition to cold dependency setup. This is an extrapolation from smaller cases. The remaining rank-five unsigned classification requires new mathematical and computational work and has no measured completion time.

Inspect assumptions after the corresponding builds pass.

```sh
lake env lean --stdin <<'LEAN'
import Levine.BookPairProgress.CurrentDiagramProof
import Levine.RankFiveSigned.Published
import Levine.RankFiveSigned.Leaves
#print axioms Levine.BookPair.Verified.all_current_diagrams
#print axioms Levine.RankFiveSigned.listed
#print axioms Levine.RankFiveSigned.listed_of_test
LEAN
```

## Witness discovery

All required numerical data are already encoded in Lean. The following optional tools support investigating or independently regenerating them.

- `Levine/ResidualTransfers/generate_prices.py ROW` reads the normalized Lean catalogue and emits an uncompressed JSON price ledger. It requires Python 3.11, NumPy and Numba. For example, run `python3 Levine/ResidualTransfers/generate_prices.py 2`. The row-2 ledger was independently regenerated and compared with the original uncompressed witness.
- `handoff/rank5/capture.cpp` is the instrumented native survey. It accepts the original quotient table, weight bank, first and last chart, and the integer 15. It writes `uniform.tsv` and `signed.tsv` in its working directory. The stored copies contain only the relevant finite witnesses. Use an empty working directory for a fresh run. Native exit status 1 reports signed survivors that need the subsequent catalogue lookup.
- `handoff/rank5/termanalyze.py` reads the packed Lean catalogue and the checked-in native weight bank. `handoff/rank5/collect.py` uses the native TSV and the 30-chart counts, checks the changes of basis and finds prices for the additional unsigned orbits. Both require NumPy. Set `LEVINE_RANK5_WORK` to an empty work directory, then run the two scripts in that order. Their outputs include `targetanalysis.json`, `roster.json` and `residualanalysis.json`.

For an independent full native witness run, use the following commands from the repository root. Replaying these calculations is optional for the Lean build.

```sh
repo=$(pwd)
work=$(mktemp -d)
catdir="$repo/CAMPAIGN_035_20261026/ROUTES/SHARP_20261201/catalogue_16_5"
weights="$repo/research_checkpoints/levine_v2/physical_extensions_20261128/sources_by_packet/Levine_physical_extensions_v1/experiments/catalogue_reference/raw_weights.txt"
c++ -O3 -std=c++17 "$repo/lean formalization/upper/handoff/rank5/capture.cpp" -o "$work/capture"
(cd "$work" && ./capture "$catdir/quotients/quotient-rank-5.data" "$weights" 0 4348 15)
```
