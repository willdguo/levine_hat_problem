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

The 25 original multi-module ledger checks use `Projected.append_exact` to join adjacent ranges. Explicit integer endpoints prevent Lean from unfolding a long preceding batch during unification. In the project directory, `python3 handoff/book_ranges.py` regenerates these joins and checks that all leaf intervals are adjacent and cover the declared length. This script is optional. Lean independently checks each join and the physical certificate for each row.

## Checking independent parts

The 43 regenerated ledgers have 159 independent targets once their shared dependencies are available. The partitioner assigns each arithmetic page, large endpoint tree or small combined check to exactly one worker. It estimates cost from the dimension, ticket count and number of saved search positions. The assignments depend only on the source files.

```sh
python3 handoff/book_jobs.py --parts 8
python3 handoff/book_jobs.py --parts 8 --part 3 --run
```

The first command lists all assignments without building. The second runs the third assignment through the serial Lake driver. Use separate checkouts for concurrent workers. Partition reports help locate failures. To establish the theorem in one environment, build `CurrentDiagramProof` and inspect the axiom report as above.

## Sharing the three maxima across a family

`BookPairEndpointFamily.lean`, `BookPairEndpointPacked.lean`, `BookPairEndpointGroup.lean` and `BookPairEndpointLedger.lean` prove an alternative arithmetic check for tickets that differ in the endpoints of one slot. The direct ledger pages use their original ticket order and the cached checkers above. Rows 8, 9 and 8131 use the symmetry arguments described below. The family check is independently available for ledgers organized by common prefix.

Fix a price, a slot, and all the other edges. For each input word, the only quantity still depending on the final endpoints is the difference of two Boolean indicators. It takes one of the three values −1, 0 and +1. Compute three upper bounds, one for each possibility. `bounds_of_checked` proves these are valid from three packed integer comparisons. `select_peak` proves that bit masks select the appropriate bound separately for each word. `supported_of_approved` turns the sum of the selected bounds into the physical ticket inequality.

The Boolean function `PriceSearch.EndpointFamily.checkFamily` accepts a list of offers for the same final slot and price. The endpoints must lie inside the dimension of the common prefix. `supports_group` proves `PriceSearch.Supported` for each offer in any accepted list.

`Certified.of_clause` checks a list of original ticket indices. A family clause reads the endpoints and ceiling from the ledger and checks the entire edge list and price. An ordinary clause uses the cached individual checks. `Certified.join` proves that combining the two index masks with bitwise OR preserves the guarantee for every marked ticket. `Certified.paid` requires every bit below the actual ticket count, so overlapping groups cannot conceal an omitted ticket.

The smoke test reads 91 nonconsecutive tickets from catalogue row 0. It verifies the marked subset and prints the axioms of the general theorem and the example.

```sh
python3 handoff/serial_lean.py --memory 2100 Levine.BookPairEndpointLedger
python3 handoff/serial_lean.py --memory 2100 Levine.ResidualTransfers.Data0000
lake env lean handoff/book_family_smoke.lean
```

## Using symmetries of a book diagram

`BookPairDiagramSymmetry.lean` verifies a permutation of the named hats, a permutation of the eight slots, and a map on the 32 states. The tests compare every slot sign and the raw scores on words with a single bit set. The theorem `raw_expansion` extends the raw comparisons to every word by linearity. All fresh hats can be held fixed.

Two consequences are useful.

* The theorem `Symmetry.transport` transfers a solution of an entire subtree. The theorem `Symmetry.stabilize` specializes this argument to an action fixing all previous edges and the next slot. Different subtrees can choose different price partitions. `BookPairSymmetrySearch.lean` proves that it suffices to handle children whose singleton fee exceeds the available budget.
* The theorem `Symmetry.transfer` in `BookPairTicketSymmetry.lean` transfers an individual numerical ticket. It checks the dimension and the full list of renamed terms up to permutation. The proof extends the hat permutation to a bijection of words, compares support on each word, then sums over that bijection. `BookPairSymmetryGroup.lean` proves closure under composition so that a small generating set suffices.

`BookPairTicketBatch.lean` checks the proposed representatives. A zero route triggers the original numerical calculation. A nonzero route specifies the representative index and a verified action. It must point to an in-range index with a zero route, so chains and cycles are rejected. The checker also requires the exact price and ceiling to agree. The conclusion of `Plan.paid` covers every index of the original ledger.

The small example below checks an explicit symmetry of catalogue row 0 and transfers a subtree at depth two. The second command lists potential subtree savings on two rows. Python only proposes witnesses and counts the opportunities for reuse.

```sh
lake env lean handoff/book_symmetry_smoke.lean
python3 handoff/book_symmetry.py 0 1
```

`OrbitData0009.lean` and `OrbitPrices0009.lean` are a complete arithmetic example. On row 9 the group has 192 elements. The checker verifies seven generators, then pays 50 of 1,464 singletons and 165 of 2,762 joint tickets directly. Every other price is obtained by an individually verified transfer. The theorem `Row0009.verifiedPrices` quantifies over all 4,226 tickets. The listed file imports are the only inputs to Lean.

To reproduce the files in a temporary directory and compare them against the checked sources, run from the upper project.

```sh
scratch=$(mktemp -d)
python3 handoff/book_orbits.py 9 --directory "$scratch"
cmp "$scratch/OrbitData0009.lean" Levine/ResidualTransfers/OrbitData0009.lean
cmp "$scratch/OrbitPrices0009.lean" Levine/ResidualTransfers/OrbitPrices0009.lean
python3 handoff/serial_lean.py --memory 2100 Levine.ResidualTransfers.OrbitPrices0009
```

## Reusing complete subtrees

`BookPairSymmetryNotebook.lean` proves the correctness of the endpoint search with saved solutions. The proof still checks the sorted singleton fees, every relevant pair budget and the remaining-slot estimates. It either pays an affordable extension immediately, continues to the child, or applies a previous solution for the same ordered prefix and dimension. Theorem `Receipt.move` allows a previous solution to be transported only after the renamed edge list has been checked.

Row 9 uses this method for the endpoint search as well as the arithmetic method above. Its original search contains 2,332 nodes, including the root. The generator selects three subtrees to verify and nine branches to cover by symmetry. This leaves 901 nodes, counting references as one node each. The resulting Lean theorem is `Levine.BookPair.ResidualTransfers.Row0009.priced`. The older direct checks of this row remain available separately.

```sh
scratch=$(mktemp -d)
python3 handoff/book_subtrees.py 9 --out "$scratch/OrbitSearch0009.lean" --row-proof "$scratch/Row0009.lean"
cmp "$scratch/OrbitSearch0009.lean" Levine/ResidualTransfers/OrbitSearch0009.lean
cmp "$scratch/Row0009.lean" Levine/ResidualTransfers/Row0009.lean
python3 handoff/serial_lean.py --memory 2100 Levine.ResidualTransfers.Row0009
```

## Checking packed transfers

`BookPairFastTransfer.lean` proves a shorter calculation of the same ticket condition for joint entries. Each action comes with a word holding the images of 16 possible hat labels and eight slots. `Fast.valid` checks that word against the verified action. For a joint ticket the checker converts each base-2048 digit into the renamed slot and endpoints. It compares the resulting list with the representative's digits up to permutation. The theorem `Fast.inspect_ok` proves that this implies the original condition, including dimension, price and ceiling.

The optional generator flags `--compact`, `--fast` and `--page-size` select a smaller generating set, the packed test, and the size of each independent arithmetic file. The original proof of every action remains a Lean kernel check. Generated windows are joined using exact interval endpoints.

Row 8 uses the packed checker. Two generators suffice for the twelve-element group. It requires 206 direct singleton prices and 4,556 direct joint prices for the 10,647 original tickets. The endpoint proof verifies nine subtrees and transports twelve solutions. To reproduce and compare all six generated orbit files and the final theorem, run the following commands from the upper project.

```sh
scratch=$(mktemp -d)
python3 handoff/book_orbits.py 8 --directory "$scratch" --compact --fast --page-size 4096
python3 handoff/book_subtrees.py 8 --out "$scratch/OrbitSearch0008.lean" --row-proof "$scratch/Row0008.lean"
for file in "$scratch"/*.lean
do
  cmp "$file" "Levine/ResidualTransfers/$(basename "$file")"
done
python3 handoff/serial_lean.py --memory 2100 Levine.ResidualTransfers.Row0008
```

## Limiting the size of a search replay

`book_subtrees.py` accepts an optional `--cap` argument for large searches. When many small branches survive the `--limit` threshold, their parent could still be expensive. The generator lets the largest children obtain separate proofs until the parent fits the cap. It also sorts saved solutions by a numerical encoding of their prefixes and uses `BookPairSymmetrySplit.lean` to dispatch each lookup. The dispatch hint only selects which proofs to try. Each leaf still checks the dimension and the entire edge list.

The following variant of the row 9 endpoint proof exercises the cap and the binary lookup without replacing the regular row 9 file.

```sh
scratch=$(mktemp -d)
python3 handoff/book_subtrees.py 9 --limit 300 --cap 800 --out "$scratch/Example.lean"
python3 handoff/serial_lean.py --memory 2100 Levine.BookPairSymmetrySplit
python3 handoff/serial_lean.py --memory 2100 Levine.ResidualTransfers.OrbitData0009
lake env lean "$scratch/Example.lean"
```

Row 8131's first interval is independently reproducible with the following commands. Each additional interval needs its own proof before it contributes to the complete row.

```sh
scratch=$(mktemp -d)
python3 handoff/book_orbits.py 8131 --directory "$scratch" --compact --fast --page-size 8192
cmp "$scratch/OrbitData8131.lean" Levine/ResidualTransfers/OrbitData8131.lean
cmp "$scratch/OrbitWindow8131Part000.lean" Levine/ResidualTransfers/OrbitWindow8131Part000.lean
python3 handoff/serial_lean.py --memory 2100 Levine.ResidualTransfers.OrbitWindow8131Part000
```

The full endpoint search of row 8131 uses 134 checks and 83 explicit transfers. Its generated search retains 38,308 of the 93,467 nodes, counting references as one node each. The theorem `completeSearch` supplies the solved root once the price table and its header have been verified.

```sh
scratch=$(mktemp -d)
python3 handoff/book_subtrees.py 8131 --limit 320 --cap 1100 --out "$scratch/OrbitSearch8131.lean"
cmp "$scratch/OrbitSearch8131.lean" Levine/ResidualTransfers/OrbitSearch8131.lean
python3 handoff/serial_lean.py --memory 2100 Levine.ResidualTransfers.OrbitSearch8131
```

## Different orders of the same slots

`BookPairSymmetryPerm.lean` extends the argument to prefixes with different parent branches. The theorem `Receipt.movePerm` checks that renaming one list gives a permutation of the other. Every placement realizes each edge of the first list precisely when it realizes each edge of the reordered list. The earlier solution can therefore be used regardless of which slot the search visited first.

The optional `--reorder` pass groups equal multisets of renamed edges at a fixed hat count. It may choose a small branch as the representative of a large one. A transferred branch always refers to an already established theorem. The following test of row 9 uses 18 checked subtrees and 46 moves, retaining 407 of 2,332 nodes.

```sh
scratch=$(mktemp -d)
python3 handoff/book_subtrees.py 9 --reorder --minimum 8 --limit 300 --cap 800 --out "$scratch/Permuted.lean"
python3 handoff/serial_lean.py --memory 2100 Levine.BookPairSymmetryPerm
python3 handoff/serial_lean.py --memory 2100 Levine.ResidualTransfers.OrbitData0009
lake env lean "$scratch/Permuted.lean"
```

## Keeping the joint arithmetic lightweight

`BookPairPackedMachine.lean` checks intervals of joint tickets using integers, lists and the ledger data. An interval containing a singleton is rejected, so the first page still uses the full test. Subsequent pages can use the `--integer-pages` option. The generated `OrbitRoute` file provides the same route tree and packed permutations in a smaller import environment.

`BookPairPackedBridge.lean` proves that every accepted interval gives the original ticket condition. The bridge is applied at the final join with the actual diagram, baseline, ledger, route tree, packed action words and action count. If one copy disagrees with the other, the two types no longer match. Lean checks that match before using the result.

The first two pages of row 8131 illustrate the two calculation paths.

```sh
scratch=$(mktemp -d)
python3 handoff/book_orbits.py 8131 --directory "$scratch" --compact --fast --integer-pages --page-size 8192
cmp "$scratch/OrbitRoute8131.lean" Levine/ResidualTransfers/OrbitRoute8131.lean
cmp "$scratch/OrbitWindow8131Part001.lean" Levine/ResidualTransfers/OrbitWindow8131Part001.lean
python3 handoff/serial_lean.py --memory 2100 Levine.ResidualTransfers.OrbitWindow8131Part001
```

## Complete replay of row 8131

The 94,642 ledger prices use 15,771 direct calculations and 78,871 transfers. The first page covers every singleton. The remaining eleven use the integer-only checker. The final arithmetic proof uses `ClassModels.verified8131` to identify the baseline and bound the chart scores. The complete row then combines that proof with the endpoint search, sorted singleton coverage, pair budgets and tail windows.

```sh
scratch=$(mktemp -d)
python3 handoff/book_orbits.py 8131 --directory "$scratch" --compact --fast --integer-pages --page-size 8192
python3 handoff/book_subtrees.py 8131 --limit 320 --cap 1100 --out "$scratch/OrbitSearch8131.lean" --row-proof "$scratch/Row8131.lean"
for file in "$scratch"/*.lean
do
  cmp "$file" "Levine/ResidualTransfers/$(basename "$file")"
done
python3 handoff/serial_lean.py --memory 2100 Levine.ResidualTransfers.Row8131
```

## Guided endpoint search

A packet supplies a slot followed by one proposed ticket index and child address for each expensive extension. Lean itself generates the extensions in rank order. `BookPairGuidedSound.lean` proves that each expensive physical placement occurs in this list. The checker requires the proposed index to be in range and the full ordered list of edges to agree with the chosen ticket. It also checks the remaining slots, the stopping inequality and any previously solved subtrees. A child address can select a different search order, but cannot remove a required case.

The following example replays the 901 retained nodes of row 9 with guided ticket lookup. It prints the axioms of the resulting endpoint theorem.

```sh
scratch=$(mktemp -d)
python3 handoff/book_subtrees.py 9 --reorder --minimum 128 --limit 600 --cap 1100 \
  --guided "$scratch/GuideData0009.lean" --out "$scratch/OrbitSearch0009.lean"
python3 handoff/serial_lean.py --memory 2100 Levine.BookPairGuidedSound
python3 handoff/serial_lean.py --memory 2100 Levine.ResidualTransfers.OrbitData0009
{
  echo 'import Levine.BookPairGuidedSound'
  echo 'import Levine.ResidualTransfers.OrbitData0009'
  sed '/^import /d' "$scratch/GuideData0009.lean" "$scratch/OrbitSearch0009.lean"
} > "$scratch/Test.lean"
lake env lean "$scratch/Test.lean"
```

## Checking a smaller ledger

`book_guided.py` keeps all singletons and pairs, then includes the longer tickets used by the retained subtrees. It builds a new `PriceLedger` with a sorted table of those entries. The proof checks every price in the new table, the sorted singleton ranks, the pair and suffix bounds, and the guided search. The old table serves only as input to the generator. A missing price can make a proposed certificate fail. It cannot remove a placement from the theorem.

To test the entire construction in one file without changing row 9, run these commands from the upper project. This example retains 1,440 of 2,762 joint tickets and uses 157 direct joint price calculations.

```sh
scratch=$(mktemp -d)
python3 handoff/book_guided.py 9 --minimum 32 --page-size 1536 --directory "$scratch"
python3 handoff/serial_lean.py --memory 2100 Levine.BookPairGuidedSound
python3 handoff/serial_lean.py --memory 2100 Levine.BookPairPackedBridge
python3 handoff/serial_lean.py --memory 2100 Levine.ResidualTransfers.OrbitData0009
python3 handoff/serial_lean.py --memory 2100 Levine.BookPairProjectedSound
(
  cd "$scratch"
  grep -h '^import ' *.lean | grep -Ev '^import Levine.ResidualTransfers.(Cut|Guide|Orbit)' | sort -u
  cat CutData*.lean GuideData*.lean OrbitData*.lean OrbitRoute*.lean OrbitWindow*.lean \
    OrbitPrices*.lean OrbitSearch*.lean Row*.lean | sed '/^import /d'
) > "$scratch/Test.lean"
lake env lean "$scratch/Test.lean"
```

Row 32 uses the reduced ledger in its final proof. The 888 singletons and 29,717 joint prices supply all the tickets requested in the guided replay. The generator keeps 27,915 of the 44,440 endpoint nodes, with 191 replayed subtrees and 174 transports. Use the following commands to reproduce the sources and recheck the final theorem.

```sh
scratch=$(mktemp -d)
python3 handoff/book_guided.py 32 --directory "$scratch"
for file in "$scratch"/*.lean
do
  cmp "$file" "Levine/ResidualTransfers/$(basename "$file")"
done
python3 handoff/serial_lean.py --memory 2100 Levine.ResidualTransfers.Row0032
```

For a large table, `--group-size 48` names subtrees of up to 48 packets before assembling the root packet tree. This lets Lean elaborate many small definitions independently. It leaves the packet order, child addresses and price assertions unchanged. The following example regenerates the entire proof of row 31.

```sh
scratch=$(mktemp -d)
python3 handoff/book_guided.py 31 --group-size 48 --directory "$scratch"
for file in "$scratch"/*.lean
do
  cmp "$file" "Levine/ResidualTransfers/$(basename "$file")"
done
python3 handoff/serial_lean.py --memory 2100 Levine.ResidualTransfers.Row0031
```

The same commands work for the other grouped rows listed below. Substitute the row number in the generator and use the four-digit row number in the Lean module name.

| Row | Joint entries checked | Direct joint prices | Endpoint nodes retained |
|---|---|---|---|
| 31 | 30,121 | 24,571 | 28,246 |
| 0 | 33,767 | 19,426 | 31,665 |
| 8133 | 34,666 | 22,607 | 33,822 |
| 4 | 30,337 | 19,000 | 29,105 |
| 15 | 43,680 | 41,478 | 43,101 |
| 8227 | 50,202 | 37,452 | 49,583 |
| 1 | 90,232 | 67,669 | 87,634 |
