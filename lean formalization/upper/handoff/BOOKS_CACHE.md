# Replaying the book price proofs

Start in `lean formalization/upper` with the pinned Lean toolchain and Mathlib installed. To replay a small complete row before the full target, run the following commands.

```sh
python3 handoff/serial_lean.py --memory 2100 Levine.ResidualTransfers.Row0012
python3 handoff/serial_lean.py --memory 2100 Levine.BookPairProgress.CurrentDiagramProof
lake env lean --stdin <<'LEAN'
import Levine.BookPairProgress.CurrentDiagramProof
#print axioms Levine.BookPair.Verified.all_current_diagrams
LEAN
```

The final report should mention only standard Lean axioms. A successful replay of one row establishes the price of that row alone. The combined theorem needs the existing 21 rows, the additional 22 rows and the 43 regenerated rows listed in `BOOKS_AND_RANK5.md`.

## Why the cached check is sound

A ticket can mention up to eight directed edges. Many tickets use the same dimension, sign and endpoint. `BookPairProjectedCache.lean` reduces those natural numbers before indexing the columns. This gives kernel reduction a chance to reuse identical subexpressions. The proof `Projected.Cached.test_eq` equates the new test to the original test for every ticket, and `window_of_scan` returns the original window theorem.

`ResidualTransfers/CachedWindows.lean` checks several small windows together when the basic dimension is small. Its `batch_of_package` theorem applies the window proof at each index. Every generated declaration still concludes the original `Projected.batch` equality. The kernel checks the entire Boolean calculation by type checking a reflexivity proof. The cost comparison, column arithmetic, ticket indices and endpoint checks are unchanged.

Most long ledgers use `ResidualTransfers/TaggedWindows.lean`. Each joint ticket has a natural number encoding of up to eight directed edges, with eleven bits per edge. Dropping the low eleven bits gives the next suffix. Consecutive tickets often share suffixes. The new check evaluates a common suffix via the same function of its numerical tag and starting plane. The lemmas `span_eq` and `sumCode_eq` recover the original dimension and sum for every encoded list, including a truncated list of eight edges. The proof `tagged_eq` then recovers the original test for any ticket. Single-edge tickets follow the original cached path.

For large endpoint trees, `ResidualTransfers/CachedTree.lean` first evaluates the number of hats and the chosen slot. This allows the list of ranked arrows to be reused at different positions. The theorem `PriceLedger.cachedCheck_eq` identifies its result with the ordinary search for every state and every saved-position predicate. `Saved.cached` uses the same full-state equality requirement as `Saved.completes`.

The 25 ledgers spanning several modules use `Projected.append_exact` to join adjacent ranges. Explicit integer endpoints prevent Lean from unfolding a long preceding batch during unification. In the project directory, `python3 handoff/book_ranges.py` regenerates these joins and checks that all leaf intervals are adjacent and cover the declared length. This script is optional. Lean independently checks each join and the physical certificate for each row.

## Checking independent parts

The 43 regenerated ledgers have 304 independent targets once their shared dependencies are available. The partitioner assigns each arithmetic page, large endpoint tree or small combined check to exactly one worker. It estimates cost from the dimension, ticket count and number of saved search positions. The assignments depend only on the source files.

```sh
python3 handoff/book_jobs.py --parts 8
python3 handoff/book_jobs.py --parts 8 --part 3 --run
```

The first command lists all assignments without building. The second runs the third assignment through the serial Lake driver. Use separate checkouts for concurrent workers. Partition reports help locate failures. To establish the theorem in one environment, build `CurrentDiagramProof` and inspect the axiom report as above.
