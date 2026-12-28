# Rechecking the complete proof from source

Run the commands from `lean formalization/upper` in the published repository. The inputs are Lean source files plus compact chart data and deterministic Python generators. The reconstruction reads no prior project objects, hosted job logs, CI credentials or Git history. Python generates Lean terms. The Lean kernel checks the generated terms and exact chart indices.

## How the published proof was checked

The [Linux run](https://github.com/willdguo/levine_hat_problem/actions/runs/52407055866) used Lean objects compiled by earlier jobs. Its [archive list](https://github.com/willdguo/levine_hat_problem/blob/d5fa5fce86bb5f53a2322f67ce57cddd86775aef/lean%20formalization/upper/handoff/final/ci_final.json) identifies the producer revisions and the 486 archives. The job verified those archives and checked that the 28 generated files in `GraphJoin` matched the published files byte for byte. It then [compiled the combined proof](https://github.com/willdguo/levine_hat_problem/blob/d5fa5fce86bb5f53a2322f67ce57cddd86775aef/lean%20formalization/upper/handoff/final/finish.py) and [checked the axiom reports](https://github.com/willdguo/levine_hat_problem/blob/d5fa5fce86bb5f53a2322f67ce57cddd86775aef/lean%20formalization/upper/handoff/final/audit_join.py) for the two final theorems.

The commands below rebuild from source in a fresh directory. They do not need the GitHub archives. The separate `sources` command checks that all 77,455 project modules can be reconstructed in dependency order. Use `build` for the Lean proof check.

## Environment

Use Python 3.11 or 3.12 with NumPy 1.26.2 and the Lean version in `lean-toolchain`. Lake reads the package revisions in `lake-manifest.json`. The dependency command fetches ordinary mathlib dependencies only. You may instead build those public dependencies from source. On an offline machine provide the same pinned packages and import directories beforehand.

```sh
python3 -B handoff/rebuild.py list
python3 -B handoff/rebuild.py dependencies
python3 -B handoff/rebuild.py build
```

The build uses a new `.proof-rebuild` directory and runs a single Lean process at a time. Pass `--work /path/to/empty/directory` for a larger volume. Every dependent module uses the same project object directory, so importing a generated chart cannot hide its support modules. A process failure leaves the latest diagnostics in `last.log`. On a trusted local machine resume that build with the same arguments and `--resume`. Reuse requires matching Lean version, platform, configuration, source hash, imported project object hashes and output hash. Receipts are local acceleration data. For independent verification start in a fresh directory.

One chart at a time is expanded into temporary Lean files. Compiled objects remain until the final import. This is a large computation. Plan for many hours or days, ample disk for the entire object closure and dependencies, and enough memory for the largest chart and final import. The default Lean allocation limits are 10,800 MiB for single modules and 14,000 MiB for the final assembly. They are adjustable with `--memory` and `--final-memory`. They do not bound OS cache use, generator memory, mapped objects or all Lean allocations.

## Book checks

The 175 integer ledger modules and 52 larger price-window modules use smaller Lean reductions. A private lemma joins pairs of adjacent windows at their original offsets. Each public batch keeps its original 96-ticket statement. These proofs are ordinary Lean files under `Levine/BookPairInteger` and `Levine/BookPriceWindows`. The rebuild catalog pins their SHA-256 digests.

The following commands check the book source closure and then verify the seating and diagram theorems with Lean. The build writes the two axiom reports to `book.log` in the chosen work directory. The full build already includes these proofs.

```sh
python3 -B handoff/rebuild.py sources --only book --work .proof-book
python3 -B handoff/rebuild.py build --only book --work .proof-book
```

## Selected checks

Eighteen historical charts also have newer split proofs in the repository. For these charts, `handoff/rebuild/history.json.gz` contains the original packed Lean source texts from revision `8eb35bcf834652cea554276dfb987ec795e423a2`, keyed by chart name. The replay verifies the archive's uncompressed SHA-256 digest and checks those texts with their original theorem and axiom checks. The newer files remain available separately.

```sh
python3 -B handoff/rebuild.py sources --only 6/445 6/490 6/628 5/3 5/62
python3 -B handoff/rebuild.py build --only 6/445 5/62 --work /path/to/chart-check
python3 -B handoff/rebuild.py build --only main history older rank3 --work /path/to/earlier
```

The `sources` command checks regeneration, hashes and dependency order without invoking Lean. The `build --only` command checks just the named charts or families and their prerequisites. Omitting `--only` checks every family and reaches the conclusion. The `main` family supplies 1,367 chart proofs in GraphBatch. The `history` and `older` families supply 1,307 historical charts and 11 literal charts respectively. The rank-three reconstruction covers 419 residual cases. The 778 additional chart IDs close the other disjoint segments. The final proof includes exact masks for 1,722 rank-four, 1,478 rank-five and 263 rank-six cases.

## Conclusion

A successful complete run builds [GraphJoin.CIJoin](../GraphJoin/CIJoin.lean) and writes `conclusion.log`. Inspect `Levine.CI.graphs`, `Levine.CI.upper` and `Levine.CI.value`. Each must report exactly `propext`, `Classical.choice` and `Quot.sound`. The final equality is `Levine.gameValue = 7 / 20`. To inspect the locally built result from the default work directory, use

```sh
lake env sh -c 'LEAN_PATH="$PWD/.proof-rebuild/lib:$LEAN_PATH" lean --stdin' <<'LEAN'
import GraphJoin.CIJoin
#check Levine.CI.upper
#check Levine.CI.value
#print axioms Levine.CI.upper
#print axioms Levine.CI.value
LEAN
```
