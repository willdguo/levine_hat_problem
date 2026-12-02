# The upper bound for Levine’s hat game in Lean

Alice and Bob each have an infinite stack of hats. Each hat is independently white or black with probability $1/2$. Alice looks at Bob’s stack and chooses a position on her own stack. Bob does the same after looking at Alice’s stack. They win if both chosen hats are white.

The proposed upper bound is $7/20$. In `Levine/Game.lean`, the proposition `Levine.UnrestrictedUpperBound` reads

```lean
∀ f g : Rule, AEMeasurable f stackLaw → AEMeasurable g stackLaw →
  winProbability f g ≤ 7 / 20
```

A `Rule` is a function from the entire sequence of bits to a natural-number index. Almost-everywhere measurability includes every measurable rule and allows changes on events of probability zero. The project addresses the upper bound throughout.

## Proof status

**The proof of the unrestricted upper bound is incomplete in Lean.** The strongest combined theorem, `Levine.unrestrictedUpperBound_of_remaining` in `Levine/Remaining.lean`, has five hypotheses.

| Hypothesis | What still needs a Lean proof |
| --- | --- |
| `RankedGraphCheck` | Every loopless, nonbipartite fifteen-edge graph on at most thirty hats with quotient dimension two through eight is on the terminal list or has a valid exclusion price. |
| Mixed placements for five remaining books | For the exceptional seven-hat graph opposite one of these books, rule out a high score for both. There are 92 remaining combinations of book type and normal directions. |
| `DistinctPairChecks` for books | For each aligned pair of books and eight directed test pairs, prove the incompatibility or joint price inequality. The two ends of each test pair may be taken distinct even when scores tie. |
| Thirty seven-hat price tables | Provide a verified table of prices for each of the thirty placements of two seven-hat graphs that survive the geometric checks. |
| `ThirdFiveHatBound` | When all high observations have five-hat graphs and at least one realizes record 464, prove that the finite signed correlation is at most $2/5$. This includes coexistence with either cycle record. |

These hypotheses appear as arguments to the theorem. A successful build checks the implication and all of its imported lemmas. The supplied Python and C++ research programs are independent sources for the remaining finite computations. Their output by itself supplies no Lean proof term for these hypotheses.

Theorem `unrestrictedUpperBound_of_certificate_checks` makes the sizes of four of these checks explicit. The graph catalogue can be certified on at most thirty hats. The mixed placements use at most eighteen hats. For the three five-hat records, Lean checks all 120 placements opposite the exceptional seven-hat graph and rules out simultaneous high scores. This leaves 116 triples of graph types and normal directions for the six books. For either product family, at most thirty-eight hats are needed, including the endpoints of all eight additional edges. In each case Lean proves that valid certificates control the original strategy on arbitrarily many hats. The five-hat hypothesis still asks for one choice of flips that works across all high observations of the same strategy.

Theorem `unrestrictedUpperBound_of_search_checks` also verifies two restrictions used by the published searches. Removing unobserved hats preserves the physical cut space, so the catalogue search need only handle graphs of the specified ranks containing an odd cycle. In a product search, the two endpoints of each arrow may be chosen distinct even at a tie. Theorem `CorePrices.productPrices_of_distinct_pairs` proves that these choices give the required bound on the original game.

## Reading the proof

1. **Reduce infinite stacks to finite stacks.** Theorem `unrestrictedUpperBound_of_finite` in `Game.lean` fixes both infinite tails, averages over finite prefixes, and lets the prefix length tend to infinity. This proves that an upper bound for every finite game applies to every pair of almost-everywhere measurable rules.
2. **Find the fifteen edges.** For a finite rule, consider the difference between the scores of its best and worst choices. Three binary generators define an anchor, and a fourth extends it. At the fifteen nonzero combinations of these generators, record the two physical hats giving the largest and smallest scores. Ties are resolved consistently. Theorem `Catalogue.finite_model` conditions on those at most thirty hats. It gives one distribution on sixteen output labels that reproduces every exterior score, even when the rule uses hats outside the graph.
3. **Enumerate the possible graphs.** A high chart has distinct endpoints and contains an odd cycle. The Walsh transform in `Quotient/Rank.lean` rules out dimension nine and above. In `GraphRankOne.lean`, the twelve possible one-dimensional quotient classes, their vertex configurations, and two signed price certificates rule out dimension one. Theorem `CensusStars.exhaustive` in `CensusOutputs.lean` proves that the search reaches every remaining high graph. It recovers the incident edges of every visible hat and checks all 1,024 possible orientation words after changes of coordinates. To deduce the first hypothesis in the table above, one must still prove that pruning this search leaves only the published records. Theorem `VisibleCensus.terminalCoverage_of_visible` gives an alternative certificate for that step using only the thirty possible endpoints and exact integer weights.
4. **Check the terminal list.** `TerminalCatalogue.lean` proves that the 477 signed records are distinct and verifies their partition. Exact integer certificates eliminate 356 entries. Eight more admit a competing anchor, and a ninth fails the maximizing endpoint comparison. `Classification.triangle_or_core` consequently leaves 102 repeated triangles and ten other graphs at this stage. The argument permits every allowed change of coordinates and arrow directions.
5. **Prove the triangle estimate.** `TrianglePriceCases.lean` checks 102 primary prices and 708 secondary prices. `TriangleBalance.lean` verifies every real parameter in 512 intervals using 4,129 rational boxes. `TrianglePhysicalFamily.lean` turns these calculations into a bound on the actual selectors. `TriangleSeparation.lean` shows that one high repeated triangle forces every other listed high graph at the same anchor to be a repeated triangle. The only possible mixed placement has six shared edges. Their negative contributions force a triangle error, making the exceptional graph’s score at most $2041/640<16/5$.
6. **Separate the remaining families.** For the seven old edges, sum $(\deg(u)\deg(v))^2$ over edges $uv$, counting repetitions. This value is unchanged under an injective relabeling of hats, any change of formal coordinates, and reversal of edges. `CoreGeometry.lean` uses it to rule out every joint placement of a five-hat graph and a book graph. Its other cross-family equalities give 131 initial combinations of graph type and normal directions. The checks for the three five-hat graphs and the first book leave 92 of those combinations. `CorePriceData.lean` gives exact score bounds for all ten individual cores. `SevenProductCases.lean` rules out simultaneous high scores in 930 specified placements of two seven-hat graphs. For five-hat decoders, the four `upper_for_every_decoder` theorems in `FiveHatFirstPhysical.lean`, `FiveHatDistinctPhysical.lean`, `FiveHatPairedFirst.lean`, and `FiveHatPairedSecond.lean` handle both kinds of frequency coincidence on the two reference cycles. Each decoder can inspect all the extra input hats.
7. **Return to the game.** `ProductPhysical.lean` lifts valid joint prices to the pair of physical charts. `Orbit.lean` and `Sharp.lean` then turn the family estimates into a bound of $2/5$ on the signed correlation. The finite scoring identity in `Finite.lean` gives $(1+2/5)/4=7/20$. In the supremum argument the set of possible correlation values includes $2/5$ by definition, so the upper-bound proof can be developed independently of the lower bound.

The manuscript, signed records, and original computational supplement are pinned to the same public revision. [Manuscript and verification supplement](https://github.com/willdguo/levine_hat_problem/tree/fce4205eeb33ea8f041ba3ce925b11fb9a53951e/CAMPAIGN_035_20261026/ROUTES/SHARP_20261201/RELEASE_SHARP_BUILD)

The largest outstanding computation concerns the list of 477 graphs. The public census program visits 39,770,848 cut spaces at rank six and 6,070,099 at rank seven after its graph-minor tests. Its output files record the survivors. Lean must also justify discarding every omitted space. In `Quotient/Archive/Model.lean`, theorem `Archive.descend` proves how to verify the published quotient-space tables one dimension at a time. The subsequent checks on physical cut spaces are a further part of the census.

For each of the six book graphs, `Books.readScore_eq` in `BookModels.lean` proves that the supplement's integer formula gives the physical score at every input word and every output label, with the stated scaling factor. Theorem `Books.three_axes` verifies the reduction of fifteen possible old hyperplanes to three. For the exceptional seven-hat graph, `SevenProduct.certificate_of_ledger` in `SevenProductCertificate.lean` proves that a verified table of prices gives the required physical inequality, including for product edges that use additional hats.

`BookPrototypes.lean` identifies each labeled book with its prototype and proves that two books at a common physical anchor must use the same one of the three axes. The seven-hat comparison has a different enumeration. Theorem `SevenProduct.high_survivor` in `SevenProductRouting.lean` proves that two high physical copies must realize one of thirty signed placements, with all eight product signs identified. The numerical prices for those placements constitute a separate check.

In `WeightedCuts.lean`, pairing an input with its global color reversal gives the weighted signed-cut test used in the high-rank census. `CutSpectrum.lean` expresses its threshold as a sum of Fourier coefficients. `TetrahedronScreen.lean` proves a stronger test when six edges form a tetrahedron. Four triangle parity conditions force either this tetrahedron or a triangle with each edge doubled. On a tetrahedron, at least one of its three two-against-two cuts loses two units of score when the formal and physical cuts have that split. Theorem `CensusStars.terminalCoverage_of_leaves` transfers a certificate for the leaves of a complete quotient search to arbitrary physical graphs. Checking the combined coverage of the pruning tests on that search is still required.

In `GradientScreen.lean`, theorem `high_requires_gradient` justifies another pruning test. If a matrix reconstructs the incidence columns from its pivot edges, the signs on the active pivot edges reconstruct every actual signed cut. Maximizing over the reconstructed vectors with entries in $\{-1,0,1\}$ and the given support gives a rigorous upper bound.

In `FiveHatMergedFamily.lean`, theorem `FiveHats.Joint.upper_of_two_cycles` proves the full five-hat estimate when each high observation has one of the two cycle records. This includes ties and rules that consult additional hats. In `MixedBookFour.lean`, the proof for the first book opposite the seven-hat graph covers 1,872 physical placements. In `Quotient/Archive/Cover2.lean`, theorem `Archive.cover2` proves that every eligible two-dimensional quotient space can be taken by an invertible change of coordinates to one of the 130 published bases.

## Building and inspecting the theorem

The project uses Lean 4.24.0 and pins mathlib in `lake-manifest.json`. The source archive contains the modules imported by `Levine.lean` and the files needed to build them. With the Lean toolchain manager `elan` installed, run the following commands from this directory.

```sh
lake exe cache get
sh check.sh
```

The script checks the larger tables sequentially to limit peak memory use, then builds the project. To inspect the hypotheses and the axiom dependencies, run

```sh
lake env lean --stdin <<'LEAN'
import Levine
#print Levine.UnrestrictedUpperBound
#check Levine.unrestrictedUpperBound_of_checks
#check Levine.unrestrictedUpperBound_of_certificate_checks
#check Levine.unrestrictedUpperBound_of_search_checks
#check Levine.unrestrictedUpperBound_of_remaining
#print Levine.Classification.TerminalCoverage
#print axioms Levine.unrestrictedUpperBound_of_finite
#print axioms Levine.unrestrictedUpperBound_of_remaining
LEAN
```
