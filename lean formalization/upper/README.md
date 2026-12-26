# The upper bound for Levine’s hat game in Lean

Alice and Bob each wear an infinite stack of hats. Every hat is independently white or black with probability $1/2$. Alice sees Bob’s entire stack and chooses a position on her own stack. Bob does the same after seeing Alice’s stack. They win if both chosen hats are white.

The upper bound says that whatever rules the two players use, their probability of winning is at most $7/20$. The precise Lean statement is

```lean
∀ f g : Rule, AEMeasurable f stackLaw → AEMeasurable g stackLaw →
  winProbability f g ≤ 7 / 20
```

Here a rule takes an entire infinite sequence of bits as input and returns a natural-number index. Almost-everywhere measurability includes every measurable rule, together with modifications on sets of probability zero. The two players may use different rules. [Game and statement](Levine/Game.lean)

## Proof status


**December 26, 2026 progress.** A total of 1,737 distinct original outstanding physical-chart cases of 3,882 have independently passed the Lean kernel and axiom audit: 419 in dimension three, 650 in dimension four, 582 in dimension five and 86 in dimension six. The [previous verified index](Levine/NewPhysicalVerifiedBatch6.lean) covers 198 cases, and the separately checked rank indices ([3](Levine/RecoveredPhysicalVerifiedParts/Rank3.lean), [4](Levine/RecoveredPhysicalVerifiedParts/Rank4AfterD20261226_0600.lean), [5](Levine/RecoveredPhysicalVerifiedParts/Rank5AfterD20261226_0700.lean), [6](Levine/RecoveredPhysicalVerifiedParts/Rank6AfterD20261226_0600.lean)) cover 1,541, with two rank-six duplicates in the union. The [remainder filter](Levine/PhysicalRemainderFilter.lean) proves how independently checked indices may be removed from a remaining predicate. A separate comparison against the original open rows leaves 2,145 still to cover. The combined predicate has not yet been recomputed in Lean for all remaining ranks; the unconditional upper bound is still open.


**The unrestricted upper bound is still incomplete in Lean.** The theorem [`Levine.unrestrictedUpperBound_of_physicalRemainder`](Levine/UpperGraphCases.lean) has one hypothesis left. It asks for the classification of the high-scoring physical graphs above the remaining quotient representatives in dimensions three through six. Each graph uses at most thirty hats. The rules may depend on additional hats, and the two players may use different rules. [Remaining cases](Levine/PhysicalRemainder.lean) · [Physical classification](Levine/PhysicalChartPredicate.lean)

**The book-pair proof is complete.** Lean has checked the [possible placements](Levine/BookPairProgress/CurrentSeatingProof.lean) and the [low-score or price condition](Levine/BookPairProgress/CurrentDiagramProof.lean) covering all 8,371 diagrams. [The list of outstanding diagrams](Levine/BookPairProgress/DiagramRemainder.lean) has length zero.

**Dimension two is complete.** For each of the 130 quotient representatives, Lean recovers the graph on its visible hats. The 16,973 unsigned records reduce to 5,732 canonical records. A price rules out 5,062 of those in every orientation. Lean checks the orientations of the other 670 records and gives a relabeling for each of the 84 signed records that survive. The theorem `RankTwoPhysical.listed` allows the scoring rule to read the entire ambient word. [Physical classification](Levine/RankTwoPhysical.lean) · [Unsigned prices](Levine/LowUnsigned.lean) · [Signed relabelings](Levine/LowSignedPublished.lean)

In dimension five, Lean rules out all 1,808 representatives of mass at least 110. At full cut rank, the shortest representative of each coset is an actual cut. The resulting distinct cuts give a lower bound on the total distance penalty. At smaller cut rank, counting the edges incident to each vertex gives the required estimate. [Full-rank argument](Levine/FullCutMass.lean) · [Dimension-five theorem](Levine/FullCutCharts.lean)

Lean has verified [1,288 rank-six layouts](handoff/RANK6_SIGNED.md). Relabeling the hats reduces these to 34 canonical layouts, each with 1,024 normalized orientations. These proofs apply once a graph has been shown to realize one of the layouts.

**Dimension seven is complete.** Lean proves `PhysicalRemainder.seven_complete` for every one of the 37 representatives. The first price checks cover 31 of them. The proofs for the last six combine bounds on whole families of linear maps with graph and orientation tests. The theorem allows additional hats outside the graph. [First 31 rows](Levine/RankSevenPhysicalRows.lean) · [Last row](Levine/RankSevenTwo/Checked.lean) · [Combined proof](Levine/PhysicalRemainder.lean)

A short-cut count and a weighted vertex-degree inequality give the first graph tests. Lean has checked all 530 selected short-cut rows and all 1,956 selected weighted rows. The latter comprise 149 rows in dimension three and [1,807 in dimension four](Levine/WeightedStarData/Complete.lean). A further test assigns a price to a marked edge. Lean verifies this test on all 166 selected representatives in dimension three and all 413 selected representatives in dimension four. [Short-cut estimate](Levine/SmallCutBound.lean) · [Weighted degree inequality](Levine/WeightedStarBudget.lean) · [Dimension-three marked rows](Levine/RankThreeSingleCharts.lean) · [Dimension-four marked rows](Levine/RankFourMarkedData/All.lean)

| Quotient dimension | Original combined remainder (Lean-checked) | Newly covered (independently checked) | Provisional uncovered |
| --- | ---: | ---: | ---: |
| 3 | 419 | 419 | 0 |
| 4 | 1,722 | 650 | 1,072 |
| 5 | 1,478 | 582 | 896 |
| 6 | 263 | 86 | 177 |
| 7 | 0 | 0 | 0 |

As of December 26, 2026, the verified distinct union covers 1,737 of 3,882 originally outstanding representatives; 2,145 remain. The earlier December 24 count double-counted two rank-six representatives. The [rank-four](Levine/RecoveredPhysicalVerifiedParts/Rank4AfterD20261226_0600.lean), [rank-five](Levine/RecoveredPhysicalVerifiedParts/Rank5AfterD20261226_0700.lean), and [rank-six](Levine/RecoveredPhysicalVerifiedParts/Rank6AfterD20261226_0600.lean) indices have been checked and independently audited. The [rank-four conditional assembly](Levine/RankFourConditionalJoin.lean) now checks the old index and its connection to the remaining predicate. The earlier [rank-six conditional coverage theorem](Levine/RankSixPublicCurrentD20261225_0200.lean) isolates its then-remaining 178 obligations, and the [rank-five conditional assembly](Levine/RankFiveConditionalJoin.lean) is checked; none establishes unconditional coverage.

The original counts refer to the graph predicate in the combined theorem. [Kernel-checked counts and indices](Levine/CurrentGraphCounts.lean) The newly covered column comes from the individual checked graph certificates; the last column is arithmetic against the original counts, not yet a new kernel-checked count theorem.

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

The script checks the larger numerical tables in sequence to limit memory use. To inspect the target, the remaining hypothesis, and the axiom dependencies of the checked theorem, run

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
