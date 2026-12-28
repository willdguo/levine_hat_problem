# The upper bound for Levine’s hat game in Lean

Alice and Bob each wear an infinite stack of hats. Every hat is independently white or black with probability $1/2$. Alice sees Bob’s entire stack and chooses a position on her own stack. Bob does the same after seeing Alice’s stack. They win if both chosen hats are white.

The upper bound says that whatever rules the two players use, their probability of winning is at most $7/20$. The precise Lean statement is

```lean
∀ f g : Rule, AEMeasurable f stackLaw → AEMeasurable g stackLaw →
  winProbability f g ≤ 7 / 20
```

Here a rule takes an entire infinite sequence of bits as input and returns a natural-number index. Almost-everywhere measurability includes every measurable rule, together with modifications on sets of probability zero. The two players may use different rules. [Game and statement](Levine/Game.lean)

## Proof status

**December 27, 2026.** Lean has checked 1,367 more graph cases against the [new proof index](Levine/GraphBatch.lean). This includes [case 798 in dimension five](Levine/ChartWalshData/Mixed5_798.lean), which already had a proof file but was missing from the December 26 count. The [Linux checks](handoff/CHART_SHARDS.md) cover 364 cases, including 19 already in the index. They add **345 distinct proofs**. With the 1,737 earlier proofs, this checkout contains individual proofs for **3,449 of 3,882 cases**, leaving **433**.

The Linux jobs checked each chart against its archive ID, joined the charts within each group and checked the resulting axiom reports. The [replay instructions](handoff/CHART_SHARDS.md#run-a-shard) use the checked-in Lean sources. The group proofs still need to be connected to the main theorem.

The [incremental build](Levine/GraphBatchCoverage.lean) uses the 1,367 new cases and [directly replays 570 earlier proofs](Levine/GraphBatchReplayed.lean) from the December 26 snapshot. Its theorem `GraphBatch.upper` still requires the other 1,167 earlier cases and the 778 pending cases. Lean checks both counts. The replayed cases are included in the original 1,737.

The [rank-three proof](Levine/GraphBatchRankThree.lean) supplies all 419 cases in dimension three. Lean checked `GraphBatch.RankThree.upper` after replaying 10,144 sources in 465 modules. This leaves 748 earlier proofs to connect in dimensions four through six and 778 cases outside the index, including the 345 additional Linux proofs. The 419 cases already belong to the original 1,737.

The [assembly proof](Levine/GraphBatchEarlier.lean) shows how to supply the earlier cases from rank three and the six archived indices for ranks four through six. Lean checked this implication, including the two rank-six overlaps. The [full build target](Levine/GraphBatchJoin.lean) applies it to the historical proof modules. **The full target has not been verified end to end.** It requires the archived dependency tree, including the rank-three certificates. Its intended conclusion still requires proofs of the pending cases.

**The unrestricted upper bound is still incomplete in Lean.** The theorem [`Levine.unrestrictedUpperBound_of_physicalRemainder`](Levine/UpperGraphCases.lean) has one hypothesis left. It asks for the classification of the high-scoring physical graphs above the remaining quotient representatives in dimensions three through six. Each graph uses at most thirty hats. The rules may depend on additional hats, and the two players may use different rules. [Remaining cases](Levine/PhysicalRemainder.lean) · [Physical classification](Levine/PhysicalChartPredicate.lean)

**The book-pair proof is complete.** Lean has checked the [possible placements](Levine/BookPairProgress/CurrentSeatingProof.lean) and the [low-score or price condition](Levine/BookPairProgress/CurrentDiagramProof.lean) covering all 8,371 diagrams. [The list of outstanding diagrams](Levine/BookPairProgress/DiagramRemainder.lean) has length zero.

**Dimension two is complete.** For each of the 130 quotient representatives, Lean recovers the graph on its visible hats. The 16,973 unsigned records reduce to 5,732 canonical records. A price rules out 5,062 of those in every orientation. Lean checks the orientations of the other 670 records and gives a relabeling for each of the 84 signed records that survive. The theorem `RankTwoPhysical.listed` allows the scoring rule to read the entire ambient word. [Physical classification](Levine/RankTwoPhysical.lean) · [Unsigned prices](Levine/LowUnsigned.lean) · [Signed relabelings](Levine/LowSignedPublished.lean)

In dimension five, Lean rules out all 1,808 representatives of mass at least 110. At full cut rank, the shortest representative of each coset is an actual cut. The resulting distinct cuts give a lower bound on the total distance penalty. At smaller cut rank, counting the edges incident to each vertex gives the required estimate. [Full-rank argument](Levine/FullCutMass.lean) · [Dimension-five theorem](Levine/FullCutCharts.lean)

Lean has verified [1,288 rank-six layouts](handoff/RANK6_SIGNED.md). Relabeling the hats reduces these to 34 canonical layouts, each with 1,024 normalized orientations. These proofs apply once a graph has been shown to realize one of the layouts.

**Dimension seven is complete.** Lean proves `PhysicalRemainder.seven_complete` for every one of the 37 representatives. The first price checks cover 31 of them. The proofs for the last six combine bounds on whole families of linear maps with graph and orientation tests. The theorem allows additional hats outside the graph. [First 31 rows](Levine/RankSevenPhysicalRows.lean) · [Last row](Levine/RankSevenTwo/Checked.lean) · [Combined proof](Levine/PhysicalRemainder.lean)

A short-cut count and a weighted vertex-degree inequality give the first graph tests. Lean has checked all 530 selected short-cut rows and all 1,956 selected weighted rows. The latter comprise 149 rows in dimension three and [1,807 in dimension four](Levine/WeightedStarData/Complete.lean). A further test assigns a price to a marked edge. Lean verifies this test on all 166 selected representatives in dimension three and all 413 selected representatives in dimension four. [Short-cut estimate](Levine/SmallCutBound.lean) · [Weighted degree inequality](Levine/WeightedStarBudget.lean) · [Dimension-three marked rows](Levine/RankThreeSingleCharts.lean) · [Dimension-four marked rows](Levine/RankFourMarkedData/All.lean)

| Quotient dimension | Original cases | Checked through Dec 26 | In GraphBatch | Additional Linux proofs | Still unproved |
| --- | ---: | ---: | ---: | ---: | ---: |
| 3 | 419 | 419 | 0 | 0 | 0 |
| 4 | 1,722 | 650 | 879 | 128 | 65 |
| 5 | 1,478 | 582 | 451 | 161 | 284 |
| 6 | 263 | 86 | 37 | 56 | 84 |
| 7 | 0 | 0 | 0 | 0 | 0 |
| **Total** | **3,882** | **1,737** | **1,367** | **345** | **433** |

The [original counts](Levine/CurrentGraphCounts.lean) come from the graph predicate in the combined theorem. Lean [compares the open masks](Levine/GraphOpenMasks.lean) with that predicate at each archive ID in dimensions four through six. The [ordered index](Levine/OrderedGraphIndex.lean) attaches a proof to every bit used to discharge a case. Repeated IDs set the same bit.

The December 26 snapshot combines the [first 198 cases](Levine/NewPhysicalVerifiedBatch6.lean) with the separate indices for [dimension three](Levine/RecoveredPhysicalVerifiedParts/Rank3.lean), [four](Levine/RecoveredPhysicalVerifiedParts/Rank4AfterD20261226_0600.lean), [five](Levine/RecoveredPhysicalVerifiedParts/Rank5AfterD20261226_0700.lean) and [six](Levine/RecoveredPhysicalVerifiedParts/Rank6AfterD20261226_0600.lean). The two dimension-six overlaps are counted once. [Dimension three](Levine/RankThreeConditionalJoin.lean) has a separate completeness theorem.

Lean checks the marked-edge price for all 32,768 possible crossing patterns of fifteen edges. When the cut space is defined by two linear equations, the three nonzero combinations of their normals determine its total price. Bounds for normals with a shared binary prefix allow Lean to check many completions together. A separate affine estimate applies after some of the vertex stars of a physical graph have been fixed. For one explicit prefix in dimension three, Lean proves that every completion is excluded, even when the scoring rule consults hats outside the graph. [Marked-edge table](Levine/MarkedCutTests.lean) · [Two-normal calculation](Levine/DoubleMarkedCharts.lean) · [Shared-prefix bounds](Levine/DoubleMarkedBounds.lean) · [Uniform affine estimate](Levine/AffineWordBounds.lean) · [Checked graph prefix](Levine/AffinePrefixEleven.lean)

Lean can check a family of cases in one calculation. The [index of checked rows](Levine/MiddleRankVerified.lean) combines the different tests. Each entry has a proof for that exact quotient, so an overlap between tests removes a row only once. If a bound uses only a few bits of a linear map, [the adaptive Walsh checker](Levine/ChartWalshAdaptive.lean) proves that the same bound holds for all completions of those bits. A [guided search](Levine/ChartWalshGuide.lean) can use a program’s suggestion of which price to try. At every split Lean still checks every allowed direction. A [second checker](Levine/ChartWalshPivotSearch.lean) lets each branch ask about any linear combination of the remaining bits. If a price fails, Lean can instead [check a graph minor](Levine/ChartWalshMixed.lean) that excludes every graph in the branch. A [parity argument](handoff/ENDPOINTS.md) can also rule out a cut space or prove that every orientation loses enough points. This last test completes a [group of 88 rank-four proofs](Levine/LocalDoublePolarData/Selection.lean).

[Chart 1974 in dimension four](Levine/ChartWalshData/SignedPivot4_1974.lean) gives an example of symmetry reduction. The price search leaves thirteen cut spaces. Three representatives suffice for those thirteen. Lean checks the changes of coordinates on a basis, proves that they [transport the entire cut space](Levine/ChartWalshSymmetry.lean), and checks each application to the actual mask. The proof allows an arbitrary decoder and transports it along with the graph.

The [rank-three index](Levine/RankThreeVerified.lean) now includes 307 exterior-price rows, 203 circuit tests, 52 signed graph proofs and 237 exhaustive searches whose leaves all close before signs are chosen. Each price bounds an entire family of orientations. The [graph search](Levine/GraphSpanFlat.lean) discards a partial graph when an unfinished edge has no possible endpoint. Lean proves that this shortcut preserves every possible completed graph.

A [packed comparison](Levine/PackedComparison.lean) checks many 32-bit prices at once. Subtracting a larger price from a smaller one would borrow across a field boundary. Lean proves that checking a single mask detects every such borrow. The [application to prices](Levine/DoubleMarkedPacked.lean) uses this to verify lower bounds on the sums over hyperplanes. This verifies all 65 [selected dimension-four rows](Levine/RankFourDoubleMarkedData/Complete.lean) and all 192 [selected dimension-five rows](Levine/RankFiveDoubleMarkedData/Complete.lean).

The [first book checks](Levine/BookPairProgress/CurrentCases.lean) leave 86 diagrams. Lean has verified prices for all 86. For the final diagram, [91,120 price checks](Levine/ResidualTransfers/OrbitPrices0001.lean) and [the endpoint search](Levine/ResidualTransfers/OrbitSearch0001.lean) give [a price for every placement](Levine/ResidualTransfers/Row0001.lean). For [diagram 8227](Levine/ResidualTransfers/Row8227.lean), the proof uses verified prices to close every branch of the search over edge endpoints. For [diagram 8](Levine/ResidualTransfers/Row0008.lean), Lean checks witnesses for 10,647 prices and the symmetries of the endpoint search. For diagram 9, Lean verifies [215 numerical calculations](Levine/ResidualTransfers/OrbitPrices0009.lean) and proves that symmetries give all 4,226 required comparisons. A price can also be carried to another diagram by a checked relabeling of its hats and directed edges. [Verified diagram coverage](Levine/BookPairProgress/DiagramRemainder.lean) · [Transfer of a price](Levine/BookPriceTransfer.lean) · [Placement argument](Levine/BookPairCoverage.lean)

Lean checks a relabeling into the 477 published records for each of the 2,973 signed records produced by the original graph search. In dimension three it also verifies all 193 relabelings from a separate orientation search. These comparisons include the order of the two endpoints on each of the fifteen edges. The outstanding graph hypothesis requires proving that every high-scoring physical graph in the remaining dimensions reaches one of the published records. [Relabelings from the original search](Levine/RawPhysical/Complete.lean) · [Dimension-three relabelings](Levine/RankThreeTerminal.lean) · [Manuscript and computational supplement](../../paper)

## Reading the proof

1. **Pass from finite to infinite stacks.** Fix both infinite tails and average over the first $n$ hats. The resulting rules give a finite game after out-of-range choices are replaced. The probability of changing a choice tends to zero, since each rule outputs a finite index almost surely. Thus a bound uniform in $n$ gives the same bound for every pair of measurable rules on infinite stacks. The Lean theorem is `unrestrictedUpperBound_of_finite`. [Finite-to-infinite proof](Levine/Game.lean)
2. **Find the graph of a finite strategy.** Choose three binary observations and their products to form an anchor. Adding a fourth gives fifteen nonzero combinations. At each one, record the two hats giving the highest and lowest scores. These are the directed edges of the graph. Conditioning on the at most thirty recorded hats preserves the physical exterior scores, even when the rule uses additional hats. [Construction and conditioning](Levine/Catalogue.lean)
3. **Classify high scores.** The quotient-space calculation excludes dimension nine and above. Separate prices exclude dimension one. In dimension eight, the physical graph must contain a tetrahedron or a doubled triangle. Both force a bound on the average of its fifteen exterior scores. This rules out every high graph in that dimension. Lean verifies the complete list of admissible quotient spaces in all eight ranks and shows how to recover the physical edge orientations over each listed space. Among the 477 distinct signed records on the published terminal list, 356 fail an exact price test and nine more fail the maximizing-anchor tests. This leaves 102 repeated triangles and ten other graphs. The first hypothesis above is the step that connects the exhaustive search to that terminal list. [Rank bound](Levine/Quotient/Rank.lean) · [Rank one](Levine/GraphRankOne.lean) · [Rank-eight price](Levine/RankEightPhysical.lean) · [Real-valued decoders](Levine/RankEightRealDecoder.lean) · [Physical search](Levine/CensusOutputs.lean) · [Terminal records](Levine/TerminalCatalogue.lean)
4. **Bound the repeated triangles.** When one high observation is a repeated triangle, every other listed high observation at that anchor must also be a repeated triangle. For this family, 102 primary prices, 708 secondary prices, and 4,129 rational boxes give a bound for the entire continuous range of error parameters. [Separation](Levine/TriangleSeparation.lean) · [Price inequalities](Levine/TrianglePriceCases.lean) · [Continuous estimate](Levine/TriangleBalance.lean) · [Application to strategies](Levine/TrianglePhysicalFamily.lean)
5. **Bound the five-hat family.** Each high observation may realize any of three five-hat records. In particular, record 464 can occur together with either of the two cycle records. The proof checks the possible joint placements, then uses one consistent average for the actual rule. The theorem `FiveHats.upper_of_three_five_hat_graphs` proves that the signed correlation in this branch is at most $2/5$. The rule can consult all its other hats. [Five-hat theorem](Levine/FiveHatThreeGraphs.lean)
6. **Price the exceptional seven-hat family.** Two high copies at a common anchor reduce to thirty of the 960 normalized placements. Signed symmetries reduce their prices to eleven representative tables, comprising 5,299 checked records. The theorem `SevenProduct.joint_of_seven_self` constructs the required certificate for every such pair, including all choices of additional hats at the eight product edges. In the mixed cases, Lean also excludes the exceptional graph opposite any five-hat graph and opposite each of the six book types. The last two books, of types 5 and 9, contribute 3,528 and 2,976 layouts respectively. [Seven-hat theorem](Levine/SevenProductComplete.lean) · [Mixed five-hat placements](Levine/MixedFamilies.lean) · [All mixed book placements](Levine/MixedComplete.lean)
7. **Return to the probability of winning.** Given the remaining graph classification, the family estimates bound the signed correlation by $2/5$. The finite scoring identity then gives $(1+2/5)/4=7/20$. The supremum in the upper-bound argument is taken over the attainable correlations together with $2/5$, so this argument uses no lower-bound theorem. [Family argument](Levine/Sharp.lean) · [Scoring identity](Levine/Finite.lean)

For the graph census, the eight verified lists contain 12, 130, 1,522, 5,952, 4,349, 648, 37, and 1 representatives in order of increasing dimension. Every eligible space is carried to a listed representative by a change of coordinates. Passing from a quotient to an actual graph requires a further choice of cut space and edge orientations. Lean proves when graph minors exclude a choice of cut space. It also proves that the integer tests on the 1,024 orientations exclude a high-scoring physical graph whenever the stated inequalities hold. The published enumeration visits 39,770,848 spaces in rank six and 6,070,099 in rank seven after its graph-minor tests. Lean's separate proof in dimension seven covers every graph there. Dimension six still needs the graph proofs listed above. [Complete quotient coverage](Levine/Quotient/Archive/Complete.lean) · [Normalized physical graphs](Levine/ArchivePhysical.lean) · [Graph-minor test](Levine/GraphicCriterion.lean) · [Integer orientation test](Levine/GradientNative.lean) · [Weighted test](Levine/GradientMixture.lean)

For pairs of books, Lean proves that matching old edges determines how to align the coordinates and signs on both charts. It checks every rotation of every single book against 155 local templates per axis. It also proves that the enumeration of additional shared hats includes every possible overlap. The seating proof reduces each physical pair to one of the 8,371 diagrams in the catalogue. For each diagram, Lean proves that the scores are too low or verifies a price. For example, Lean proves a complete product price for diagram 3385 using 728 numerical checks and a proof that its search covers every placement of the eight edges. It also proves a product price for diagram 8325, where the checking order can depend on earlier edges. [Diagram 3385](Levine/BookPairFirstPrice.lean) · [Diagram 8325](Levine/BookPairRoutedPrice.lean) · [Single-book templates](Levine/BookSingles/Complete.lean) · [Common coordinates](Levine/BookNormalizedFrames.lean) · [All overlaps](Levine/BookSeatings.lean) · [Relabeling](Levine/BookOrbitMoves.lean) · [Catalogue requirements](Levine/BookPairCoverage.lean) · [Upper bound from these checks](Levine/UpperCatalogue.lean)

## Measurable lower bound

For every real $\varepsilon>0$, there are measurable rules whose probability of winning is greater than $7/20-\varepsilon$. The proof lifts the finite cyclic strategies to infinite fair stacks without changing their win probability. This establishes the lower bound on the supremum without assuming any part of the upper bound. [Lower-bound theorem](Levine/LowerBridge.lean) · [Finite-to-infinite identity](Levine/Game.lean)

## Building and inspecting the theorem

The project uses Lean 4.24.0. Its mathlib revision is pinned in `lake-manifest.json`. With the Lean toolchain manager `elan` installed, run these commands from this directory.

```sh
lake exe cache get
sh check.sh
```

The incremental work has a separate build target. The [batch generator](handoff/star_batch.py) can reproduce the grouped certificates for inspection. The Lean build uses the committed proof files and does not run Python.

```sh
LEAN_NUM_THREADS=1 lake build Levine.GraphBatchEarlier
lake env lean --stdin <<'LEAN'
import Levine.GraphBatchEarlier
#check Levine.GraphBatch.upper
#check Levine.GraphBatch.pending_total
#print axioms Levine.GraphBatch.requestedKeys_eq
#print axioms Levine.GraphBatch.requestedKeys_nodup
#print axioms Levine.GraphBatch.pending_iff
#print axioms Levine.GraphBatch.assembleEarlier
#print axioms Levine.GraphBatch.Replayed.index
#print axioms Levine.GraphBatch.index
#print axioms Levine.GraphBatch.bits_eq
#print axioms Levine.GraphBatch.earlier_total
#print axioms Levine.GraphBatch.pending_total
#print axioms Levine.GraphBatch.unjoined_total
#print axioms Levine.GraphBatch.upper
LEAN
```

To list the inputs still required by the incremental theorem, run the [case listing](handoff/GraphQueue.lean) after the incremental build. The first command prints one `rank/ID` per case outside the index, including the separately verified Linux groups. The second lists earlier proofs still needed in ranks four through six. Rank three has a separate index.

```sh
lake env lean --run handoff/GraphQueue.lean
lake env lean --run handoff/GraphQueue.lean --earlier
```

Lean proves in [`pending_iff`](Levine/GraphBatchCoverage.lean) that proving the graph statement at every key on the first list is equivalent to the pending hypothesis of `GraphBatch.upper`. It also proves that each list has no repeated keys. For each case removed from the list of obligations, the combined theorem must obtain a proof for that exact rank and archive ID.

The proof generator also handles charts where the image is the entire four-dimensional space. For [rank four, case 29](Levine/ChartWalshData/StarBatch4_29.lean) and [rank five, case 2728](Levine/ChartWalshData/StarBatch5_2728.lean), Lean checks the full image alongside the other 66 possible images. For [rank four, case 2628](Levine/ChartWalshData/StarBatch4_2628.lean), a price alone did not settle the search. The proof also checks the graph layouts in a fixed cut space, including the signed tests and relabelings. [Rank-six case 610](Levine/ChartWalshData/StarBatch6_610.lean) checks all required proper images. In [rank-six case 597](Levine/ChartWalshData/StarBatch6_597.lean), the full image has 256 pages. Six affine symmetries leave 46 pages to test directly. For each other page Lean verifies that one of the symmetries reduces the page number and that a proof for the smaller page suffices. Strict decrease ensures termination.

These modules use `--compact` to skip runtime code generation for the certificate data. The Lean kernel still evaluates the same tests. To regenerate the five examples and compare the files, run

```sh
for chart in 4/29 4/2628 5/2728 6/610 6/597; do
  python3 -B handoff/star_batch.py --compact "$chart"
done
```

For [case 1313 in dimension five](Levine/ChartWalshData/StarBatch5_1313.lean), we chose an extra price on the cuts orthogonal to address 97. For [case 491 in dimension six](Levine/ChartWalshData/StarBatch6_491.lean), we chose one on the entire cut space. The [search](handoff/lift_price.py) uses SciPy to find candidate weights, rounds them to integers and evaluates their margins exactly. The [weights](handoff/exterior_hints.py) are recorded, so verifying the proofs does not require the optimizer. Lean checks every use of each price. To repeat the searches with SciPy and NumPy installed, run

```sh
python3 -B handoff/lift_price.py 5/1313 97
python3 -B handoff/lift_price.py 6/491
```

In dimension five the cut space of the chart has nine address bits. The [wider search](Levine/GraphSpanWideTarget.lean) uses the full translation operation for each new vertex star. Lean checks that the precomputed list of possible edge sets agrees with the list calculated from the chart. The proof then applies the same exhaustive graph search as before. Only cases in the proof index count toward the totals above.

For [case 1111 in dimension five](Levine/ChartWalshData/StarBatch5_1111.lean), seven cut spaces require this search. The proposed labels and orientation prices are checked inside the proof. The first space alone has 32 terminal layouts. A label that refers to the published census must be justified by a relabeling of the actual graph.

The [projected graph argument](Levine/GraphCoreCut.lean) treats many layouts together. In case 62 in dimension five, deleting five bridge edges leaves a complete graph on five vertices. For each remaining edge the lists of incident edges determine its two endpoints. The cut determines the required signs relative to a chosen vertex. The proof takes a bound over all possible signs on the deleted edges, so it does not need to enumerate where they attach. The [generator](handoff/fixed_core.py) selects the cut spaces where this works. Each space still needs its own proof of the hypotheses of `CoreCut.safe`.

In [case 604 in dimension six](Levine/ChartWalshData/StarBatch6_604.lean), Lean checks the larger images in separate declarations to keep memory use down. The [generator](handoff/image_walsh.py) links each declaration to the next using `Star.Tail.step`. The chain starts at image 0 and ends after image 66.

For [twelve cut spaces in dimension six, case 65](Levine/FixedSpaces/Chart6_65Relabel.lean), we group the cuts into translates of a four-dimensional subspace. Each group contains 16 cuts. Four physical colorings that produce the generating cuts assign a four-bit label to each hat. The [translation argument](Levine/FiberCut.lean) bounds the score on a whole group while allowing the player's choice to depend on the entire stack. Lean checks 176 group bounds, some of which serve more than one cut space. A chart counts only once its full proof appears in the index.

To reproduce the twelve proofs with the [generator](handoff/fiber65.py), run

```sh
python3 -B handoff/fiber65.py .lake/CheckFibers65.lean
cmp .lake/CheckFibers65.lean Levine/FixedSpaces/Chart6_65Relabel.lean
```

The [parity test for case 65](Levine/FixedSpaces/Batch6_65.lean) divides the table among 16 files. Each file checks 32 pages of 1,024 entries. At each branching point the low bit of the address chooses the next proof. Lean checks the cut mask at the end of this process. This gives a proof for each table lookup, including the padding used to make all pages the same size. The [page generator](handoff/polar_pages.py) regenerates the table and compares the 17 files, including the file that combines the pages.

```sh
python3 -B handoff/polar_pages.py 6/65
```

The new proof index counts each of the independently developed rank-six cases ([61](Levine/ChartWalshData/SignedPivot6_61.lean), [140](Levine/ChartWalshData/SignedPivot6_140.lean), [383](Levine/ChartWalshData/SignedPivot6_383.lean), [408](Levine/ChartWalshData/SignedPivot6_408.lean)) once. Their proofs span several files. The audit follows their imports to the theorem for the stated archive ID. The grouped proof generator does not regenerate those files. To check them with the original module boundaries, run

```sh
LEAN_NUM_THREADS=1 lake build Levine.ChartWalshData.SignedPivot6_61 Levine.ChartWalshData.SignedPivot6_140 Levine.ChartWalshData.SignedPivot6_383 Levine.ChartWalshData.SignedPivot6_408
```

The [graph search for case 1111 in dimension five](Levine/GraphSpanWideSimple.lean) discards a partial layout when two vertex stars already share two retained edges. The separation condition excludes every such layout. Lean proves that checking the surviving branches separately suffices for the full search. The [generator](handoff/fixed_wide.py) chooses where to split the work.

For a three-dimensional image, the [sum over three coordinates](Levine/ChartWalshTripleMerge.lean) uses three six-bit indices. Combining the rows over smaller tables first leaves just one permutation of the full table. Lean checks the linear maps on the coordinate vectors and proves that the resulting test implies the original price test.

The [wide search](Levine/GraphSpanWideStep.lean) divides an expensive branch into intervals of possible next vertex stars. Lean reconstructs the children of the branch and checks that the intervals cover all their indices. The [splitter](handoff/split_wide.py) chooses the interval lengths. A mistaken estimate of the cost of a branch can change the running time, but cannot remove a child from the proof.

In a five-dimensional chart with a full image, each page contains 65,536 possible addresses. The [page proof](Levine/ChartWalshFivePageScan.lean) checks smaller sets of addresses and takes their union. It compares this union with the exact mask left after the page tests. The [rank-five](handoff/split_five.py) and [rank-six](handoff/rank6_full.py) programs can generate a sequence of source files for a large chart. These files only contribute to the totals once the final chart theorem is included in the index.

The [proof for the remaining addresses](Levine/ChartWalshPairCover.lean) lets the generator give an address and its proposed certificate number together. Lean recomputes the cut at that address and checks the certificate. Only a successful check can set the corresponding bit. Lean then compares the union of the bits with the exact set of addresses left over from the price tests. Repeating a successful check cannot fill a missing address.

The [rank-six page calculation](Levine/ChartWalshPageMerge.lean) groups the sixteen summands by the coordinates they use. Lean checks their labels, linear address maps and the bounds that prevent a carry from changing the next packed entry. The theorem `Merge.test_eq` identifies this calculation with the original test.

[Two exceptional spaces in case 1 of dimension six](Levine/FixedSpaces/Chart6_1Relabel.lean) use the translated cuts with a [third tracked edge](Levine/FiberCutThree.lean). In the first space the best two-edge calculation found a sum four above the required bound. The three-edge calculation attains the bound exactly. Lean checks the inequality for both spaces. These two lemmas supply only part of the chart proof.

```sh
python3 -B handoff/fiber65.py --chart 1 .lake/CheckFibers1.lean
cmp .lake/CheckFibers1.lean Levine/FixedSpaces/Chart6_1Relabel.lean
```

To check for duplicate case IDs across the new and replayed modules, run `python3 -B handoff/star_batch.py --audit-index`. Adding `--replay` regenerates the grouped proofs with NumPy in a temporary directory and compares them with the committed modules. The replay checks reproducibility. Lean checks the proof itself.

The 570 earlier charts used directly in this build span 19,076 source files. For local verification, [pack_chart.py](handoff/pack_chart.py) combined each chart's private parts in dependency order and Lean checked the resulting module. The command `python3 -B handoff/pack_chart.py --index` reproduces these grouped sources in `.lake/packed`. Local checks used a compiled dependency cache. A regular build follows the original imports. To check the full historical assembly from those imports, run

```sh
LEAN_NUM_THREADS=1 lake build Levine.GraphBatchJoin
lake env lean --stdin <<'LEAN'
import Levine.GraphBatchJoin
#check Levine.GraphBatch.upper_of_pending
#print axioms Levine.GraphBatch.earlier_checked
#print axioms Levine.GraphBatch.upper_of_pending
LEAN
```

On machines with a compiled dependency cache, [pack_rank_three.py](handoff/pack_rank_three.py) gives a resumable alternative for checking the rank-three imports. It keeps the declarations in dependency order and checks the axioms of the resulting coverage theorem. The [full-image generator](handoff/full_image.py) can split a large input into modules, and [rank6_descent.py](handoff/rank6_descent.py) proposes symmetries between pages of rank-six cases. These tools do not add any cases to the count by themselves.

To check the rank-three contribution after building the incremental target and the packed rank-three imports, run the following from this directory.

```sh
lake env bash -c 'LEAN_PATH="$PWD/.lake/r3join/lib:$LEAN_PATH" lean -j1 -s131072 Levine/GraphBatchRankThree.lean'
```

A clean build can use `lake build Levine.GraphBatchRankThree` to follow the separate source files directly.

The original `check.sh` script checks the larger numerical tables in sequence to limit memory use. To inspect the target, the remaining hypothesis, and the axiom dependencies of the checked theorem, run

```sh
lake env lean --stdin <<'LEAN'
import Levine
#print Levine.UnrestrictedUpperBound
#print Levine.PhysicalRemainder.Required
#check Levine.PhysicalRemainder.seven_complete
#check Levine.unrestrictedUpperBound_of_physicalRemainder
#check Levine.winProbability_le_of_physicalRemainder
#print axioms Levine.unrestrictedUpperBound_of_finite
#print axioms Levine.FiveHats.upper_of_three_five_hat_graphs
#print axioms Levine.SevenProduct.joint_of_seven_self
#print axioms Levine.RankEight.real_decoder
#print axioms Levine.SpaceCensus.Archive.representative
#print axioms Levine.Mixed.mixedSevenExclusion
#print axioms Levine.ScreenedCharts.counts
#print axioms Levine.RankTwoPhysical.listed
#print axioms Levine.PhysicalCuts.counts
#print axioms Levine.CertifiedCensus.counts_after_receipts
#print axioms Levine.PhysicalRemainder.three_count
#print axioms Levine.PhysicalRemainder.four_count
#print axioms Levine.PhysicalRemainder.five_count
#print axioms Levine.PhysicalRemainder.six_count
#print axioms Levine.PhysicalRemainder.seven_complete
#print axioms Levine.PhysicalRemainder.seven_rows
#print axioms Levine.BookPair.Verified.outstanding_count
#print axioms Levine.BookPair.Verified.all_current_diagrams
#print axioms Levine.AffinePrefixEleven.excludes
#print axioms Levine.BookPair.Verified.distinct_pairs_of_current
#print axioms Levine.unrestrictedUpperBound_of_physicalRemainder
LEAN
```
