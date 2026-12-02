# The upper bound for Levine’s hat game in Lean

Alice and Bob each wear an infinite stack of hats. Every hat is independently white or black with probability $1/2$. Alice sees Bob’s entire stack and chooses a position on her own stack. Bob does the same after seeing Alice’s stack. They win if both chosen hats are white.

The upper bound says that whatever rules the two players use, their probability of winning is at most $7/20$. The precise Lean statement is

```lean
∀ f g : Rule, AEMeasurable f stackLaw → AEMeasurable g stackLaw →
  winProbability f g ≤ 7 / 20
```

Here a rule takes an entire infinite sequence of bits as input and returns a natural-number index. Almost-everywhere measurability includes every measurable rule, together with modifications on sets of probability zero. The two players may use different rules. [Game and statement](Levine/Game.lean)

## Proof status

**The unrestricted upper bound is still incomplete in Lean.** The strongest combined theorem is `Levine.unrestrictedUpperBound_of_census_and_books`. It proves the displayed statement given the three finite hypotheses below. They are explicit arguments of the theorem. [Combined theorem](Levine/Upper.lean)

| Remaining hypothesis | What it asks us to prove |
| --- | --- |
| Graph census | Consider a loopless, nonbipartite graph formed from fifteen directed edges on at most thirty hats. If the associated quotient space has dimension two through eight, the graph must be on the terminal list or admit weights that exclude it. [Precise test](Levine/RankedCensus.lean) |
| Four mixed book types | Show that an exceptional seven-hat graph and a book graph of type 5, 7, 8, or 9 cannot both give high scores on a common anchor. The four types leave 76 combinations of graph type and normal directions. [Remaining types](Levine/MixedBookFourSix.lean) |
| Pairs of books | For every aligned pair among the six book types and every placement of eight more directed edges, show that the two scores are incompatible or give a price certificate for their joint contribution. The eight edges can use fresh hats or reuse hats from either graph. [Precise test](Levine/BookPairs.lean) |

The computational supplement supplies the original enumerations. Their outputs alone do not discharge these three Lean hypotheses. [Manuscript and computational supplement](https://github.com/willdguo/levine_hat_problem/tree/fce4205eeb33ea8f041ba3ce925b11fb9a53951e/CAMPAIGN_035_20261026/ROUTES/SHARP_20261201/RELEASE_SHARP_BUILD)

## Reading the proof

1. **Pass from finite to infinite stacks.** Fix both infinite tails and average over the first $n$ hats. The resulting rules give a finite game after out-of-range choices are replaced. The probability of changing a choice tends to zero, since each rule outputs a finite index almost surely. Thus a bound uniform in $n$ gives the same bound for every pair of measurable rules on infinite stacks. The Lean theorem is `unrestrictedUpperBound_of_finite`. [Finite-to-infinite proof](Levine/Game.lean)
2. **Find the graph of a finite strategy.** Choose three binary observations and their products to form an anchor. Adding a fourth gives fifteen nonzero combinations. At each one, record the two hats giving the highest and lowest scores. These are the directed edges of the graph. Conditioning on the at most thirty recorded hats preserves the physical exterior scores, even when the rule uses additional hats. [Construction and conditioning](Levine/Catalogue.lean)
3. **Classify high scores.** The quotient-space calculation excludes dimension nine and above. Separate prices exclude dimension one. For the remaining ranks, the exhaustive search theorem explains how to recover all physical orientations. Among the 477 distinct signed records on the published terminal list, 356 fail an exact price test and nine more fail the maximizing-anchor tests. This leaves 102 repeated triangles and ten other graphs. The first hypothesis above is the step that connects the exhaustive search to that terminal list. [Rank bound](Levine/Quotient/Rank.lean) · [Rank one](Levine/GraphRankOne.lean) · [Physical search](Levine/CensusOutputs.lean) · [Terminal records](Levine/TerminalCatalogue.lean)
4. **Bound the repeated triangles.** When one high observation is a repeated triangle, every other listed high observation at that anchor must also be a repeated triangle. For this family, 102 primary prices, 708 secondary prices, and 4,129 rational boxes give a bound for the entire continuous range of error parameters. [Separation](Levine/TriangleSeparation.lean) · [Price inequalities](Levine/TrianglePriceCases.lean) · [Continuous estimate](Levine/TriangleBalance.lean) · [Application to strategies](Levine/TrianglePhysicalFamily.lean)
5. **Bound the five-hat family.** Each high observation may realize any of three five-hat records. In particular, record 464 can occur together with either of the two cycle records. The proof checks the possible joint placements, then uses one consistent average for the actual rule. The theorem `FiveHats.upper_of_three_five_hat_graphs` proves that the signed correlation in this branch is at most $2/5$. The rule can consult all its other hats. [Five-hat theorem](Levine/FiveHatThreeGraphs.lean)
6. **Price the exceptional seven-hat family.** Two high copies at a common anchor reduce to thirty of the 960 normalized placements. Signed symmetries reduce their prices to eleven representative tables, comprising 5,299 checked records. The theorem `SevenProduct.joint_of_seven_self` constructs the required certificate for every such pair, including all choices of additional hats at the eight product edges. In the mixed cases, Lean also excludes the exceptional graph opposite any five-hat graph and opposite book types 4 and 6. [Seven-hat theorem](Levine/SevenProductComplete.lean) · [Mixed five-hat placements](Levine/MixedFamilies.lean) · [The two books](Levine/MixedBookFourSix.lean)
7. **Return to the probability of winning.** After the remaining census and book hypotheses are supplied, the family estimates bound the signed correlation by $2/5$. The finite scoring identity then gives $(1+2/5)/4=7/20$. The supremum in the upper-bound argument is taken over the attainable correlations together with $2/5$, so this argument uses no lower-bound theorem. [Family argument](Levine/Sharp.lean) · [Scoring identity](Levine/Finite.lean)

Two parts of the remaining computations already have reusable Lean proofs. For the census, every eligible three-dimensional quotient is equivalent to one of the 1,522 archived representatives. Physical cut spaces over a quotient still have to be checked individually or excluded in groups. The published calculation visits 39,770,848 spaces in rank six and 6,070,099 in rank seven after its graph-minor tests. [Quotient coverage](Levine/Quotient/Archive/Cover3.lean) · [Cut-space tests](Levine/CutLiftFilters.lean)

For the book pairs, the six integer score models reproduce the scores of the physical charts. Matching old edges forces a common choice among three axes. The old edges identify the hubs on both charts. Consequently the charts agree on the global reversal and the sign changes on the common anchor. The physical product signs, including different choices of fourth generator, then agree with the signs in the pricing calculation. [Book scores](Levine/BookModels.lean) · [Matching axes](Levine/BookAlignedAxes.lean) · [Common signs](Levine/BookCommonSigns.lean) · [Product signs](Levine/BookPriceSigns.lean)

## Building and inspecting the theorem

The project uses Lean 4.24.0. Its mathlib revision is pinned in `lake-manifest.json`. With the Lean toolchain manager `elan` installed, run these commands from this directory.

```sh
lake exe cache get
sh check.sh
```

The script checks the larger numerical tables in sequence to limit memory use. To inspect the target, the three hypotheses, and the axiom dependencies of the checked theorem, run

```sh
lake env lean --stdin <<'LEAN'
import Levine
#print Levine.UnrestrictedUpperBound
#check Levine.unrestrictedUpperBound_of_census_and_books
#print axioms Levine.unrestrictedUpperBound_of_finite
#print axioms Levine.FiveHats.upper_of_three_five_hat_graphs
#print axioms Levine.SevenProduct.joint_of_seven_self
#print axioms Levine.unrestrictedUpperBound_of_census_and_books
LEAN
```
