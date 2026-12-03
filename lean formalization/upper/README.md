# The upper bound for Levine’s hat game in Lean

Alice and Bob each wear an infinite stack of hats. Every hat is independently white or black with probability $1/2$. Alice sees Bob’s entire stack and chooses a position on her own stack. Bob does the same after seeing Alice’s stack. They win if both chosen hats are white.

The upper bound says that whatever rules the two players use, their probability of winning is at most $7/20$. The precise Lean statement is

```lean
∀ f g : Rule, AEMeasurable f stackLaw → AEMeasurable g stackLaw →
  winProbability f g ≤ 7 / 20
```

Here a rule takes an entire infinite sequence of bits as input and returns a natural-number index. Almost-everywhere measurability includes every measurable rule, together with modifications on sets of probability zero. The two players may use different rules. [Game and statement](Levine/Game.lean)

## Proof status

**The unrestricted upper bound is still incomplete in Lean.** The theorem `Levine.unrestrictedUpperBound_of_remaining_graphs_seats_and_prices` reduces the upper bound to the three finite statements below. Its conclusion applies to every pair of almost-everywhere measurable rules on independent fair stacks. The two rules may differ. [Combined theorem and measurable specialization](Levine/UpperBookRemainder.lean)

| Remaining hypothesis | What it asks us to prove |
| --- | --- |
| Physical graphs in quotient dimensions three through seven | For each surviving representative, show that every high-scoring graph over it occurs in the published catalogue. The graph uses at most thirty hats. The scoring rule may still consult additional hats. [Surviving rows](Levine/CertifiedCensusFilters.lean) · [Physical classification](Levine/PhysicalChartRanks.lean) |
| 23 book seatings still unchecked | The coverage theorem lists 26 right templates for axis 0 and left template 148. Templates 110, 111, and 112 now have standalone Lean proofs; the other 23 still need proofs. These three receipts have not yet been incorporated into the coverage theorem. [Seating list and coverage theorem](Levine/RegularBookProgress.lean) · [Three new receipts](Levine/BookJoint/Axis0Left148Seats110_112.lean) |
| 112 book diagrams | For each listed diagram, show that its scores are incompatible or supply a joint price for every placement of the eight additional directed edges. These edges can reuse old hats or use fresh ones. [Diagram list and pricing theorem](Levine/RegularBookProgress.lean) |

**Dimension two is complete.** For each of the 130 quotient representatives, Lean recovers the graph on its visible hats. The 16,973 unsigned records reduce to 5,732 canonical records. A price rules out 5,062 of those in every orientation. Lean checks the orientations of the other 670 records and gives a relabeling for each of the 84 signed records that survive. The theorem `RankTwoPhysical.listed` allows the scoring rule to read the entire ambient word. [Physical classification](Levine/RankTwoPhysical.lean) · [Unsigned prices](Levine/LowUnsigned.lean) · [Signed relabelings](Levine/LowSignedPublished.lean)

In dimension five, Lean rules out all 1,808 representatives of mass at least 110. At full cut rank, the shortest representative of each coset is an actual cut. The resulting distinct cuts give a lower bound on the total distance penalty. At smaller cut rank, counting the edges incident to each vertex gives the required estimate. In dimension seven, geometric obstructions and prices exclude 25 of the 37 representatives. [Full-rank argument](Levine/FullCutMass.lean) · [Dimension-five theorem](Levine/FullCutCharts.lean) · [Dimension-seven theorem](Levine/RankSevenPhysicalRows.lean)

Two more tests apply to the surviving graphs. One counts short cuts in a space or hyperplane. The other assigns nonnegative weights to the edges and uses the fact that each edge has two endpoints. Running the integer tests on the complete archive gives 1,331, 3,762, 2,523, 315, and 12 survivors in dimensions three through seven, respectively (7,943 in total). The separate theorem `CertifiedCensus.counts_after_receipts` uses only the numerical certificates already replayed in the kernel. It currently bounds the surviving counts by 1,331, 5,480, 2,523, 315, and 12, respectively. [Short-cut estimate](Levine/SmallCutBound.lean) · [Weighted degree inequality](Levine/WeightedStarBudget.lean) · [Implementation](Levine/UpperIncidenceCensus.lean) · [Kernel-checked counts](Levine/CertifiedCensusCounts.lean)

Lean also checks all 32,768 possible patterns of crossing edges in the marked-edge price table. Each pattern records which of fifteen edges cross a cut. The marked-edge estimate lets a graph use a different price on each of its allowed cut spaces. [Complete table check](Levine/MarkedCutTests.lean) · [Marked-edge inequality](Levine/MarkedCutPrice.lean) · [Application to graphs](Levine/SingleMarkedCharts.lean)

For the book diagrams, Lean proves the low-score condition for 7,592 entries and supplies a joint price for 667 more. This accounts for 8,259 of all 8,371 diagrams. The placement theorem connects this finite calculation to graphs in which the players share an arbitrary collection of hats. [Verified rows and remaining diagrams](Levine/RegularBookProgress.lean) · [Placement argument](Levine/BookPairCoverage.lean)

Lean checks a relabeling into the 477 published records for each of the 2,973 signed records produced by the original graph search. In dimension three it also verifies all 193 relabelings from a separate orientation search. These comparisons include the order of the two endpoints on each of the fifteen edges. The outstanding graph hypothesis requires proving that every high-scoring physical graph in the remaining dimensions reaches one of the published records. [Relabelings from the original search](Levine/RawPhysical/Complete.lean) · [Dimension-three relabelings](Levine/RankThreeTerminal.lean) · [Manuscript and computational supplement](https://github.com/willdguo/levine_hat_problem/tree/fce4205eeb33ea8f041ba3ce925b11fb9a53951e/CAMPAIGN_035_20261026/ROUTES/SHARP_20261201/RELEASE_SHARP_BUILD)

## Reading the proof

1. **Pass from finite to infinite stacks.** Fix both infinite tails and average over the first $n$ hats. The resulting rules give a finite game after out-of-range choices are replaced. The probability of changing a choice tends to zero, since each rule outputs a finite index almost surely. Thus a bound uniform in $n$ gives the same bound for every pair of measurable rules on infinite stacks. The Lean theorem is `unrestrictedUpperBound_of_finite`. [Finite-to-infinite proof](Levine/Game.lean)
2. **Find the graph of a finite strategy.** Choose three binary observations and their products to form an anchor. Adding a fourth gives fifteen nonzero combinations. At each one, record the two hats giving the highest and lowest scores. These are the directed edges of the graph. Conditioning on the at most thirty recorded hats preserves the physical exterior scores, even when the rule uses additional hats. [Construction and conditioning](Levine/Catalogue.lean)
3. **Classify high scores.** The quotient-space calculation excludes dimension nine and above. Separate prices exclude dimension one. In dimension eight, the physical graph must contain a tetrahedron or a doubled triangle. Both force a bound on the average of its fifteen exterior scores. This rules out every high graph in that dimension. Lean verifies the complete list of admissible quotient spaces in all eight ranks and shows how to recover the physical edge orientations over each listed space. Among the 477 distinct signed records on the published terminal list, 356 fail an exact price test and nine more fail the maximizing-anchor tests. This leaves 102 repeated triangles and ten other graphs. The first hypothesis above is the step that connects the exhaustive search to that terminal list. [Rank bound](Levine/Quotient/Rank.lean) · [Rank one](Levine/GraphRankOne.lean) · [Rank-eight price](Levine/RankEightPhysical.lean) · [Real-valued decoders](Levine/RankEightRealDecoder.lean) · [Physical search](Levine/CensusOutputs.lean) · [Terminal records](Levine/TerminalCatalogue.lean)
4. **Bound the repeated triangles.** When one high observation is a repeated triangle, every other listed high observation at that anchor must also be a repeated triangle. For this family, 102 primary prices, 708 secondary prices, and 4,129 rational boxes give a bound for the entire continuous range of error parameters. [Separation](Levine/TriangleSeparation.lean) · [Price inequalities](Levine/TrianglePriceCases.lean) · [Continuous estimate](Levine/TriangleBalance.lean) · [Application to strategies](Levine/TrianglePhysicalFamily.lean)
5. **Bound the five-hat family.** Each high observation may realize any of three five-hat records. In particular, record 464 can occur together with either of the two cycle records. The proof checks the possible joint placements, then uses one consistent average for the actual rule. The theorem `FiveHats.upper_of_three_five_hat_graphs` proves that the signed correlation in this branch is at most $2/5$. The rule can consult all its other hats. [Five-hat theorem](Levine/FiveHatThreeGraphs.lean)
6. **Price the exceptional seven-hat family.** Two high copies at a common anchor reduce to thirty of the 960 normalized placements. Signed symmetries reduce their prices to eleven representative tables, comprising 5,299 checked records. The theorem `SevenProduct.joint_of_seven_self` constructs the required certificate for every such pair, including all choices of additional hats at the eight product edges. In the mixed cases, Lean also excludes the exceptional graph opposite any five-hat graph and opposite each of the six book types. The last two books, of types 5 and 9, contribute 3,528 and 2,976 layouts respectively. [Seven-hat theorem](Levine/SevenProductComplete.lean) · [Mixed five-hat placements](Levine/MixedFamilies.lean) · [All mixed book placements](Levine/MixedComplete.lean)
7. **Return to the probability of winning.** After the remaining census and book hypotheses are supplied, the family estimates bound the signed correlation by $2/5$. The finite scoring identity then gives $(1+2/5)/4=7/20$. The supremum in the upper-bound argument is taken over the attainable correlations together with $2/5$, so this argument uses no lower-bound theorem. [Family argument](Levine/Sharp.lean) · [Scoring identity](Levine/Finite.lean)

For the graph census, the eight verified lists contain 12, 130, 1,522, 5,952, 4,349, 648, 37, and 1 representatives in order of increasing dimension. Every eligible space is carried to a listed representative by a change of coordinates. Passing from a quotient to an actual graph requires a further choice of cut space and edge orientations. Lean proves when graph minors exclude a choice of cut space. It also proves that the integer tests on the 1,024 orientations exclude a high-scoring physical graph whenever the stated inequalities hold. The published enumeration visits 39,770,848 spaces in rank six and 6,070,099 in rank seven after its graph-minor tests. Verifying those enumerations in Lean is part of the outstanding census hypothesis. [Complete quotient coverage](Levine/Quotient/Archive/Complete.lean) · [Normalized physical graphs](Levine/ArchivePhysical.lean) · [Graph-minor test](Levine/GraphicCriterion.lean) · [Integer orientation test](Levine/GradientNative.lean) · [Weighted test](Levine/GradientMixture.lean)

For pairs of books, Lean proves that matching old edges determines how to align the coordinates and signs on both charts. It checks every rotation of every single book against 155 local templates per axis. It also proves that the enumeration of additional shared hats includes every possible overlap. The book-pair hypothesis follows from two specific statements about the 8,371 diagrams in the catalogue. Every physical pair must reduce to a listed diagram, and each listed diagram must either have low score or carry a valid price. For example, Lean proves a complete product price for diagram 3385 using 728 numerical checks and a proof that its search covers every placement of the eight edges. It also proves a product price for diagram 8325, where the checking order can depend on earlier edges. [Diagram 3385](Levine/BookPairFirstPrice.lean) · [Diagram 8325](Levine/BookPairRoutedPrice.lean) · [Single-book templates](Levine/BookSingles/Complete.lean) · [Common coordinates](Levine/BookNormalizedFrames.lean) · [All overlaps](Levine/BookSeatings.lean) · [Relabeling](Levine/BookOrbitMoves.lean) · [Catalogue requirements](Levine/BookPairCoverage.lean) · [Upper bound from these checks](Levine/UpperCatalogue.lean)

## Measurable lower bound

For every real $\varepsilon>0$, there are measurable rules whose probability of winning is greater than $7/20-\varepsilon$. The proof lifts the finite cyclic strategies to infinite fair stacks without changing their win probability. This establishes the lower bound on the supremum without assuming any part of the upper bound. [Lower-bound theorem](Levine/LowerBridge.lean) · [Finite-to-infinite identity](Levine/Game.lean)

## Building and inspecting the theorem

The project uses Lean 4.24.0. Its mathlib revision is pinned in `lake-manifest.json`. With the Lean toolchain manager `elan` installed, run these commands from this directory.

```sh
lake exe cache get
sh check.sh
```

The script checks the larger numerical tables in sequence to limit memory use. To inspect the target, the remaining hypotheses, and the axiom dependencies of the checked theorem, run

```sh
lake env lean --stdin <<'LEAN'
import Levine
#print Levine.UnrestrictedUpperBound
#check Levine.unrestrictedUpperBound_of_remaining_graphs_seats_and_prices
#check Levine.winProbability_le_of_remaining_graphs_seats_and_prices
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
#print axioms Levine.BookPair.Verified.distinct_pairs_of_remaining
#print axioms Levine.unrestrictedUpperBound_of_remaining_graphs_seats_and_prices
LEAN
```
