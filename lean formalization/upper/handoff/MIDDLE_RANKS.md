# Physical graphs in ranks four through six

## Current replay

From `lean formalization/upper`, the following commands use the checked-in
archives directly. The Python generator uses the standard library, reads
the published Lean chart and mask data, and needs no search solver.

```sh
python3 handoff/middle_rows.py --registry
python3 handoff/middle_rows.py --all --audit
lake build Levine.LocalDoubleData.Selection
```

The first command compares the committed row modules and their registry
byte for byte. The second recomputes integer witnesses for the 1,126
rows in `middle-rank-replay.tar.gz` and the 72 extra candidates in
`middle-exterior.jsonl`. It checks each required pair of normals against
a price or minor. Only the third command checks the registered proofs in Lean.
Each registered theorem contributes a single bit to its rank's index
through `MiddleRankIndex.Verified.single`. The theorem
`LocalDoubleCut.checked_of_selected` applies the proof for the queried
rank and index. Missing rows still require their own proof.

To stage a larger batch outside the source tree, run

```sh
python3 handoff/middle_rows.py --all --write --registry --per-module 12 --out /tmp/LocalDoubleData
```

The `--per-module` option groups up to that many additional rows of one
rank and mass into the same source. This saves repeated imports. Existing
registered modules keep their names and grouping. To select individual
rows, replace `--all` with repeated `--row R K` options. Include every
desired row when regenerating the registry. Copy
the staged modules to `Levine/LocalDoubleData` and rebuild the selection
target before using a larger set. The archive's older
`levine_middle_emitdouble.py` targets the original checker and would
overwrite the accelerated pilot modules.

The generated modules use `LocalDoubleFastSound.lean` to transfer the numerical
calculation to the geometric proof. `LocalDoubleMinors.lean` checks each
minor on the largest mask that avoids its forbidden cuts.
`LocalDoubleParity.lean` proves the recursive incidence formula once,
including both the single-bit masks and the 32-bit matrix entries used
in rank six. These are ordinary Lean proofs. No Python calculation is
assumed as an axiom.

`LocalDoublePruned.lean` proves a shortcut for pairs of normals. The low
bits of two normals determine the same low bits of their sum. For a
fixed price, take the minimum hyperplane payment over all completions
of each of those three prefixes. When the sum of the minima meets the
required payment, one comparison covers every continuation. Otherwise
the checker splits both prefixes by their next bits. At full depth it
checks the proposed price or forbidden minor on that individual pair.

The prefix checker uses this shortcut when the archive supplies a price
for these pairs. The `--direct` option emits the exhaustive route.
Both variants proved the same three pilot statements. On one
shared machine the rank-six pilot took 466 seconds by direct routing
and 26 seconds using the prefix bound. These timings are illustrative.
No elapsed-time assumption enters the proof.

In ranks five and six, `LocalDoubleDirections.lean` also allows a change
of basis in the lift coordinates. The generator tries directions in
reverse order, grouping lifts in pairs and keeping the choice that leaves
the fewest unpaid classes. Lean verifies that the proposed directions
span every lift. The proof shows that both a pair of lifts and their sum
stay in the corresponding classes at every split.

In detail, write $H$ for the span of the unused directions and
$x,y$ for the current partial choices. Each pair of lifts has the
form $(x+u,y+v)$ with $u,v\in H$. Its sum lies in $x+y+H$
because $u+v\in H$. Thus the three minima over $x+H$, $y+H$
and $x+y+H$ give a lower bound for the payment of every pair in the
class. Theorem `Fast.Directions.checked_of_test` combines this argument
with the price and minor checks at the leaves.

The 72 extra rank-four cases use `LocalDoubleExterior.lean`. Each line
of `middle-exterior.jsonl` specifies the rank, chart index, mass, one or
more lists of fifteen nonnegative exterior weights and any minor witnesses.
The generator computes the score of each cut by maximizing over all
sixteen simplex characters. Lean verifies the proposed upper bounds
on the scores using `ChartWalshPrice.shape`.

Write $U$ for the score bound on a cut and $W$ for the sum of the weights.
The profit of the cut is $16W-5U$. If $H(a)$ sums this profit over cuts
annihilated by the normal $a$, then twice the sum over the intersection
for normals $a,b$ is

$$H(a)+H(b)+H(a+b)-H(0).$$

This identity follows by considering the two bits obtained on each cut.
It includes a single normal when $b=0$ and the whole space when both
are zero. The generator supplies packed hyperplane sums. Lean recomputes
them and verifies the sign of this expression for each pair assigned a
price. Each remaining pair must pass a graphic-minor test. The theorem
`Outer.checked` requires a verified lower bound on the chart's mass and a
check that every admissible restriction has dimension at most two.

A separate [signed parity check](POLAR_SECTIONS.md) applies to another
88 rank-four charts of mass 54. To reproduce them, run
`python3 -B handoff/polar_rows.py` and
`lake build Levine.LocalDoublePolarData.Selection`. Each line of
`middle-polar.jsonl` has the same exterior and minor data as the
previous calculation, together with a list of normals requiring signed
losses. The generator derives the parity witnesses using binary
elimination. For each admissible pair, `Polar.checked` verifies a
weighted exterior, a forbidden minor, or one of the signed proofs for
that exact physical mask. The separate selection module uses the same
verified index interface.

`LocalDoublePackedMinor.lean` accelerates newer receipts. The generator
chooses a small subset of the column patterns in each proposed minor.
Lean checks that those patterns really occur and that together they
exclude every mask on the graphic roster. A single bitwise intersection
checks the zero columns. Weighted vertex prices also reuse the proved
five-edge calculation from `WeightedStarFast.lean`.

`LocalDoubleMinorTable.lean` packs all sixteen possible four-bit column
patterns into a single integer. Each pattern has fifteen bits, one per
edge. Lean proves that each slot contains exactly the edges matching
that pattern. This lets the same table check the unit columns, the zero
columns and the obstruction to a graphic representation.

`LocalDoubleCached.lean` shares a quotient representative across its
sixteen lifts. `LocalDoubleReuse.lean` shares lower halves of incidence
rows whose addresses have matching low bits. Both files prove equality
with the original arithmetic before the smaller calculations are used.

The first packed batches are listed in `FIRST_SPECTRUM_BATCH` in
`middle_rows.py`. Earlier modules keep the validators used when they
were checked. For a price $f$, let $H(q)$ be its sum over the
hyperplane $q\cdot x=0$ and let $W(q)$ be its Walsh coefficient.
Then $2H(q)=W(0)+W(q)$ because
$2\mathbf 1_{q\cdot x=0}=1+(-1)^{q\cdot x}$. At $q=0$ this gives the
sum over the whole cube. `LocalDoubleSpectrum.lean` proves this identity
for the packed hyperplane table. One transform computes all of its
entries. For marked prices, `LocalDoubleSpectrumWords.lean` extracts
the peak and a chosen winner bit from one table of 19-bit records.
For zero-scale star prices, `LocalDoubleSpectrumStar.lean` sums weighted
edge columns and truncates the deficits at zero in parallel. The zero
cut is treated separately. `LocalDoubleSpectrumTest.lean` proves that
the resulting check implies `Fast.data`. Unsupported prices fall back
to the original calculation.

Two rank-four batches use `LocalDoubleSpectrumRoute.lean` and
`LocalDoubleSpectrumXor.lean`. For each fixed first normal $x$, they
permute the table by $y\mapsto x+y$ and test a price for every second
normal $y$ in parallel.

For later batches, `FIRST_GRID_BATCH` selects the matrix proof. Fix two
four-bit labels $s,t$ and let $i,j$ be their lifts. Write $H_s(i)$ for
the hyperplane sum at address $s+16i$. The entry for this pair is

$$H_s(i)+H_t(j)+H_{s\oplus t}(i\oplus j).$$

For a fee $c$ the required total is $H(0)+2c$, where $H(0)$ is the
sum over the whole cube. Store each of the three summands with an
offset of $2^{29}$ and add $2^{29}-H(0)-2c$. The resulting sum
is at least $2^{31}$ exactly when the price covers that pair.

`LocalDoubleGrid.lean` produces the three matrices by permuting packed
digits. Each step flips one address bit when another bit is set.
`LocalDoubleGridLayouts.lean` checks the action on addresses once for
each rank. `LocalDoubleGridBasis.lean` also proves that for any such
linear permutation, equality on unit addresses implies equality
everywhere.

`LocalDoubleGridPrice.lean` checks that the four stored summands are
nonnegative integers of at most thirty bits. Four such integers
fit in one 32-bit digit. Its high bit records a successful comparison.
`LocalDoubleGridTest.lean` checks each remaining pair individually.
`LocalDoubleGridSingles.lean` chooses prices separately for each set
of labels and handles a single normal using $H_s(i)\geq\mathrm{fee}$.
When a range or coverage test fails, Lean still requires the original
individual price or minor certificate.

A price from another chart can also be tested here. The file
`middle-price-pool.jsonl` gives replacement lists for 188 charts.
The generator checks that each numerical price occurs in the archive
and that each minor belongs to the current chart. It recomputes the
hyperplane sums and checks coverage from scratch. Lean verifies the
new prices and routing table on the current chart.

For 183 charts of ranks four and five, the search tested 3,038
archived star prices on the pairs that had required a minor.
At each step the search took the price that covered the most remaining
pairs. It stopped after sixteen new prices or when none could cover
three more pairs. The search then retained a smaller set of witnesses
for the remaining pairs.
These choices reduce the number of distinct minor receipts in the
revised groups from 36,646 to 5,090.

For five rank-six charts, the search also tested the same prices on
all pairs left unpaid by the first marked price. It kept the cheaper
list after counting a price as seven minor receipts. This reduces the
number of prices from 133 to 87 and the number of minor receipts from
86 to 36. The cost comparison affects only the choice of certificates.
Replaying the saved lists requires only the ordinary Python generator
and Lean.

For a large row, `LocalDoubleBatch.lean` proves that separately validated
lists of prices and minors can be concatenated in order. The generator
divides these lists before validation. Indices in the routing table still
refer to the combined lists. Some source files also group several rows
to share import time. Each row retains its own theorem.

`LocalDoubleUniform.lean` lets several rows share one proof of the
dimension restrictions. The four `R4Batch1` through `R4Batch4`
modules cover all 56 archived rows of mass 54 in this search. At that
mass the possible dimensions require only the empty projection and
the fifteen one-dimensional projections. These give 241 lifts, one
for the empty projection and sixteen for each of the other fifteen.

## Historical notes from 3 December 2026

The following records the state at the earlier pause, on main at
`ff6695017a1df72fe1ed3e7b68f41ea97cc57b5d`. References to pending work
and old scripts below refer to that snapshot.

### Kernel-checked results

* `GraphicMinor.Dual.masks_of_pivots` in `Levine/GraphicMinorDual.lean` proves that four physical cuts with the stated systematic entries on a determining list of pivots have their edge-column patterns in one of the 25 verified masks. The original `physical_masks` theorem now applies this result.
* `PhysicalMinorReceipt.Witness.excludes` and `Witness.Receipt.verified_of_accepts` in `Levine/PhysicalMinorReceipt.lean` passed the normal Lake build with Lean 4.24.0. A receipt specifies four required cut words, the edges used as pivots, and a mask of forbidden words. Lean verifies that any proposed cut space satisfying the receipt cannot be realized by a physical graph.
* These theorems verify a method for rejecting cut spaces. At pause, this lane had no successful end-to-end kernel replay of an archived row using its new pricing methods. Preserve the published bounds on the number of remaining graph rows until a corresponding new theorem builds.

### Source and numerical data

`MiddleRankTest.lean`, `MiddleRankCosts.lean`, and `MiddleRankReceipts.lean` combine three estimates by physical rank. They use the baseline star penalty, an explicit sum of short-cut penalties in full rank or codimension one, and an edge-weighted vertex bound. Every individual penalty is even, which strengthens the rounded weighted inequality. Arithmetic shards in `MiddleRankData/` contain 155 rank-four, three rank-five and three rank-six candidate rows. The arithmetic definitions were separated into `ShortCutNumerics.lean` and `StarNumerics.lean` near pause. Check their imports first. The existing declarations remain under their original namespaces.

`LocalStarPrice.lean` bounds the total vertex deficit on the proposed physical cut space. The earlier bound used all candidate stars above the quotient. `RankFourLocalData/Complete.lean` contains 188 further rank-four candidate rows of mass 54, with separate choices of price for different hyperplanes. Its arithmetic and soundness proofs still need replay. `WeightedStarBudget.bound_with_loss` exposes the common vertex inequality used by both kinds of estimate.

`LocalDoubleCut.lean` combines short cuts, marked-edge prices, local vertex prices and forbidden four-axis minors for intersections of up to two hyperplanes. `DoubleMarkedCharts.twice_total` exposes the existing intersection identity for a general integer-valued price. `LocalDoubleRouting.lean` lets a pair of normals point directly to one price or minor. The three initial complete-row replay targets are `LocalDoubleData/R4K52.lean`, `R5K17.lean` and `R6K7.lean`. The rank-six incidence matrix is generated recursively in `SingleCutMatrix6.lean`. All three targets are pending.

`FullChartMinor.lean` applies a numerical witness to the full lift of rank-four representative 188. It uses the published bases through `CutChartWords.lean`. Its build was queued. `LocalDoubleFast.lean` is a lightweight numerical checker awaiting its first build and an equivalence proof connecting it to `LocalDoubleRouting.lean`. Current pilot targets use the latter directly.

The native searches produced the following distinct candidate row indices. Counts exclude overlaps between the three searches shown here. Other lanes may independently cover some of the same rows.

| Rank | Mixed-rank costs | Local hyperplane prices | Prices and minors | Distinct indices |
| --- | ---: | ---: | ---: | ---: |
| 4 | 155 | 188 | 579 | 922 |
| 5 | 3 | 0 | 522 | 525 |
| 6 | 3 | 0 | 25 | 28 |

The last search covers masses 52 and 54 at rank four, 108 at rank five and 218 at rank six. Its archived JSONL files contain the chosen prices for each admissible dimension and the cut words and pivots of each graph-minor witness. Only the three pilot rows have been emitted as Lean files. Lower-mass charts can admit three or four independent defining normals and remain outside this particular checker. Signed terminal lifts are handled by separate lanes.

### Resuming

The following commands are for resumption only. From `lean formalization/upper` with the pinned toolchain and populated mathlib cache, replay the small targets before scheduling the larger shards. On the 16 GB shared machine the environment owner should sequence these commands through the existing scheduler.

```sh
lake build Levine.FullChartMinor
lake build Levine.MiddleRankTest
lake build Levine.MiddleRankData.Rows6_0
lake build Levine.MiddleRankReceipts
lake build Levine.RankFourLocalData.Rows0
lake build Levine.RankFourLocalData.Complete
lake build Levine.SingleCutMatrix6
lake build Levine.LocalDoubleData.R4K52
lake build Levine.LocalDoubleData.R5K17
lake build Levine.LocalDoubleData.R6K7
```

1. Repair any diagnostics in the generic geometric proof and each imported arithmetic module. Check that the prospective `LocalDoubleFast` tables and routing have a proved correspondence with the geometric checker before changing the build targets to use them.
2. Measure kernel time and peak memory on all three pilots. Then emit further hybrid rows in measured batches, join their row proofs, and integrate successfully replayed rows into the top-level remainder. The hybrid generator currently has a three-row pilot loop. Extend it by iterating saved JSONL records and calling `mk(r,k,L,record)`. Select a compact witness if another lane already proves the same chart.
3. Join `MiddleRankCosts.checked_of_selected`, `RankFourLocal.checked_of_selected`, and the new complete-row results to the remaining-graph theorem. Replay the resulting top-level theorem, inspect its axiom dependencies, and recompute counts from the actual combined predicate.
4. For unresolved rows, continue the graph-search and signed-lift work with the other lanes. Passing native pricing checks alone does not prove completeness of that search.

### Replay archive

`middle-rank-replay.tar.gz` contains the candidate data, the exact native search and Lean-emission scripts, and short search summaries. Its SHA-256 is `aaf519c382661547089e920533e76128283e922f816ae524b848fcb366cf9078`. It contains no executable binaries or Lean caches.

The saved scripts use the repository root as their working directory and `/private/tmp` for intermediate files. On this host the following setup restores that layout. On another host, update the scratch paths in a temporary copy of the scripts. Python 3.11, NumPy, and SciPy were used. The archive is sufficient to emit the stored certificates without re-running the optimizer.

```sh
tar -xzf 'lean formalization/upper/handoff/middle-rank-replay.tar.gz' -C /private/tmp
python3 /private/tmp/levine_middle_emit.py
python3 /private/tmp/levine_middle_emitlocal.py
OPENBLAS_NUM_THREADS=1 python3 /private/tmp/levine_middle_emitdouble.py
```

The emitters rewrite their generated Lean sources. Compare output against the retained sources before applying it, especially if the interfaces have been edited after the pause.
