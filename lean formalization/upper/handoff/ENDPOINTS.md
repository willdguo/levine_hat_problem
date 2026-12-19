# Checking a whole cut space by parity

The graph has fifteen labelled edges. On an edge directed from $i$ to $j$, a vertex word $X$ gives the cut bit $a=X_i+X_j$ over $\mathbf F_2$. For a second word $Y$, put $b=Y_i+Y_j$. The product word $XY$ is another vertex word, and its cut bit is

$$
X_iY_i+X_jY_j = bX_i + aY_i + ab.
$$

If a set $H$ of edges meets every cut evenly, sum the displayed identity over $H$. Its left side vanishes. The right side gives a linear equation in first-endpoint bits, with coefficients and constant determined by the two cuts. The theorem [`Polar.product`](../Levine/LocalDoublePolar.lean) proves this identity. [`Polar.cycle_of_dual`](../Levine/LocalDoublePolarDual.lean) checks the condition on $H$ by adding incidence columns and restricting the result to the physical cut space.

## What a contradiction proves

A certificate gives cuts, cycles and a list of equations to add. Lean checks that every cut is present and every cycle meets every cut evenly. If the endpoint coefficients cancel and the constant is odd, the equations imply $0=1$. This rules out every graph with the proposed cut space. See [the obstruction theorem](../Levine/ChartWalshPolar.lean).

If some coefficients remain, the same argument proves that some first-endpoint parity is odd. For the marked cuts, a second calculation verifies that this parity forces the score to fall below the unsigned maximum by a specified amount. Only disjoint groups of marked cuts contribute to the sum of the losses. The [score bound](../Levine/LocalDoublePolarScore.lean), [choice of representatives](../Levine/LocalDoublePolarLift.lean) and [sum over groups](../Levine/LocalDoublePolarSum.lean) allow arbitrarily many additional hats and a decoder that reads all of them.

## How the search uses the test

Each path of the [Walsh search](../Levine/ChartWalshSpaces.lean) bounds some coefficients or asks for another linear form. At each split it must cover all possible outcomes. When the remaining frequency masks are singletons, [`cutMask_iff`](../Levine/ChartWalshResolved.lean) proves that taking their common orthogonal complement recovers exactly the physical cut space. The search can then apply either parity argument to this mask.

The [compact version](../Levine/PolarObstruction.lean) stores two ten-bit chart addresses and one fifteen-bit cycle in each equation. It adds the coefficients by XOR, in a separate fifteen-bit block for each cut. [`apply_insert`](../Levine/PolarColumns.lean) proves that a contribution in one block has no effect on any other. A zero count directs the [combined checker](../Levine/ChartWalshCompact.lean) to the signed-loss table.

## Checking large certificates

The [page reader](../Levine/ChartWalshStream.lean) takes a bit offset supplied by the search. It checks the equations starting there. An offset into the middle of a record is harmless because the resulting equations still have to prove a contradiction on the actual cut space. The lemma `scan_eq` identifies the computation with the original product test.

The [score calculation](../Levine/ChartWalshPeak.lean) separates the binary digits of the maximum score into four masks. First Lean checks those digits at every possible cut. To sum the scores on one physical cut space, it intersects each digit mask with the membership mask of that space, counts the set bits, and combines the counts with weights 1, 2, 4 and 8. The lemma `peakSum_eq` proves that subtracting six times the number of cuts gives exactly the excess used in the proof of the signed bound.

## When one vertex is specified

Every vertex determines a cut, its star. For a proposed nonzero star, one can choose a linear lifting of cuts to vertex words that sends that star to the indicator of the vertex. The [affine argument](../Levine/LocalDoublePolarStar.lean) keeps track of this indicator when the lifting is translated. It gives extra parity equations for that particular star.

If the equations rule out some stars, a [signed degree bound](../Levine/LocalDoublePolarVertex.lean) can finish the proof. Suppose the physical cut space has dimension at least $d$ and each remaining nonzero star has weighted degree at least $b \ge 0$. An odd graph has at least $d+1$ vertices incident to edges. Sum their weighted degrees, counting vertices with equal stars separately. Every edge contributes its weight twice, even for negative weights. Therefore $b(d+1) \le 2\sum_e w_e$. A strict reverse inequality excludes the graph.

## Choosing a certificate

In a [linear section](POLAR_SECTIONS.md) every linear relation among cuts also holds among their lifted vertex words. The [weighted check](../Levine/ChartWalshWeighted.lean) can combine these relations with a different price for each cut space. The first test checks the price on every cut. The second checks the loss forced by the proposed groups of parity equations.

For large files, `pivot_intervals.py` divides the test into consecutive ranges of the 67 possible images of the space of equations. The [joining theorem](../Levine/ChartWalshIntervals.lean) needs a proof from 0 up to 67. An omitted interval leaves the theorem inapplicable. Use `c` before the rank for the compact representation, `l` for linear sections and `w` to permit weighted prices. The optional `--stream` flag packs equations into pages and uses the binary score masks when several scores are needed.

## Computing the Walsh coefficients together

One price uses a table of up to 1,024 scores. The [packed transform](../Levine/ChartWalshButterfly.lean) stores these in one natural number with 32 bits per score. A second natural number stores negative contributions. At each stage the transform pairs addresses differing in one bit, adds the paired scores in one half and subtracts them in the other. Subtraction exchanges the two contributions before adding.

The [arithmetic lemmas](../Levine/ChartWalshLanes.lean) show that the shifts and masks act on the intended entries. Each input is below $2^{22}$. After $j$ stages each contribution is below $2^{22+j}$. There are at most ten stages, so no addition carries into the next field. The theorem `Lanes.run_correct` identifies the difference of the final contributions with the defining Walsh sum.

The [coefficient lookup](../Levine/ChartWalshPackedSearch.lean) checks the size bounds and falls back to the ordinary formula if they fail. The [three search equalities](../Levine/ChartWalshPackedTrees.lean) hold for every price table and guide, including incorrect ones. To use the packed calculation on a generated module, run `python3 -B handoff/packed_pivot.py` followed by the module stem, then compile the module with Lean. The registry command below includes this step for modules that use it.

## Computing sixteen lower bounds together

A frequency is an integer whose low four bits specify its syndrome. For each of the sixteen syndromes the search needs a lower bound on every Walsh coefficient still possible at the current node. The [selection proof](../Levine/ChartWalshKeep.lean) follows a true dual word through the search. At the root, zero is the only possible dual word with zero syndrome. At each split, the same child retains the true word in both the graph mask and the packed calculation.

The [score table](../Levine/ChartWalshFloors.lean) adds a common offset to the signed coefficients. The [comparison](../Levine/ChartWalshMinimum.lean) reserves the high bit in each 32-bit field. For two entries $x$ and $y$ below $2^{31}$, the high bit of $2^{31}+x-y$ tells us whether $x$ is at least $y$. Lean checks the size conditions and proves that each comparison gives the smaller entry.

Comparing the two halves of the table and repeating this operation [leaves sixteen entries](../Levine/ChartWalshFold.lean), one per syndrome. The operation preserves a lower bound for each true frequency. Subtracting the common offset then gives the bounds used in the [price test](../Levine/ChartWalshParallelSearch.lean).

To try this calculation on an ordinary generated chart, run `python3 -B handoff/parallel_pivot.py` with the module stem. Its stricter size test can reject a price accepted by the scalar checker. The proof then needs the ordinary generator or a different price.

## Reusing parity checks

A frequency mask with just one bit set has the form $2^j$. Its residue modulo 1,061 gives a convenient address in a [table of proposed indices](../Levine/ChartWalshSingleton.lean). The checker raises two to the proposed power and compares it with the original mask. If the comparison fails, it uses the original logarithm. Thus the proof works for any table, even one with collisions.

To check a cycle, [split its fifteen bits](../Levine/ChartWalshStripes.lean) into three consecutive groups of five. Each group selects one of 32 sums of incidence columns. Taking the XOR of the three selected sums recovers the calculation on all fifteen edges. The theorem `cachedScan_eq` proves equality for every sequence of endpoint equations.

The [weighted price checker](../Levine/ChartWalshTickets.lean) permits a separate Lean theorem for each group of equations. It checks the price bound, disjointness and combined loss for that same cut space. The search can use the resulting proof only if the cut mask agrees exactly. For interval proofs, `python3 -B handoff/quick_pivot.py` applies the two lookup optimizations after `parallel_pivot.py`.

## Permuting larger tables

A controlled flip exchanges the entries whose addresses differ at one bit when a second bit is set. The lemma [`run_any`](../Levine/ChartWalshWide.lean) tracks a sequence of such operations for any number of address bits. The [table construction](../Levine/ChartWalshPlane.lean) places a chosen syndrome on the low bits, repeats its entries and permutes them. The theorem `plane_read` identifies each resulting entry with a coefficient from the original table.

## Checking all triples of lifts

Consider a rank-five chart with a three-dimensional syndrome image. Choose three independent syndromes. Each has 32 possible lifts, so a table with 32,768 entries can test every triple. [The indexing proof](../Levine/ChartWalshModels.lean) supplies an entry for the annihilator of each actual cut space. It also proves that sums of the chosen lifts belong to the same annihilator.

For a given price, [the table checker](../Levine/ChartWalshTotal.lean) adds the relevant Walsh coefficients in parallel. The available bits in each entry suffice because Lean checks the coefficient bounds before adding. A set high bit certifies that this price pays for the entire cut space. [The coverage proof](../Levine/ChartWalshCombined.lean) checks that the union of the proposed prices sets every required bit. The same chart can use the branching proof for smaller images. Lean checks the choice for each of the 67 possible images.

## Sending uncovered lifts to the graph checks

If some of the high bits remain unset, [the mask proof](../Levine/ChartWalshExceptions.lean) reconstructs the corresponding cut spaces. The equations for the lifted syndromes vanish on the actual cuts. Conversely, any linear form vanishing on the cuts has one of the listed syndromes. Injectivity on the annihilator identifies that form with the equation used by the checker. Their common kernel therefore gives exactly the physical cut space.

[The combined checker](../Levine/ChartWalshHybrid.lean) scans the missing bits. Every missing entry must pass a separate test on its own cut space. The generator may give it an arbitrary pointer into the proof data. A pointer is useful only if the proof works for that space. For instance, in chart 5/3065 the table and the price tree leave one lift, and an endpoint parity contradiction excludes it.

## Checking many parity contradictions at once

A single chart may have hundreds of possible cut spaces left after the price tests. We assign each one a block of $2^{r+4}$ bits. The bit for a cut says whether that cut belongs to the space. [The block operations](../Levine/PolarBatchGate.lean) let us check an equation on all blocks together, allowing different cuts and cycles in each block.

[The column check](../Levine/PolarBatchColumns.lean) verifies that each proposed cut is present with the stated edge values and that each cycle is orthogonal to every cut in the block. [The contradiction proof](../Levine/PolarBatchProof.lean) then adds the product equations. In each block the variable coefficients vanish and the constant is odd. A search can use this contradiction only after checking that its actual cut space agrees with the selected block. The order of the blocks and any padding are immaterial to the argument.

## Mixing impossible and signed cases

One chart can require several arguments. In chart 4/5395 the exterior prices leave 44 lifts. The [batch generator](batch_polar.py) groups 43 of them into a single contradiction check. For the last lift it proposes groups of equations for a [linear section](POLAR_SECTIONS.md). The checker counts the resulting losses only after checking the equations, the relations among the cuts and the disjointness of the charged groups.

A hint selects the argument at each exceptional lift. The theorem [`Spaces.Safe.alternate`](../Levine/ChartWalshLinear.lean) proves that this choice is sound for any hint. The selected argument must cover the actual cut space. If a weighted price is needed, [`paidMask_safe`](../Levine/ChartWalshTickets.lean) also requires the actual mask to match the mask of the certified price.

When several linear sections are needed, [`section_safe`](../Levine/ChartWalshSection.lean) uses one table of scores for the chart. Four bit planes store the binary digits of each score. Intersecting each plane with a mask and counting the resulting bits gives the exact sum over the selected cuts. This works for every mask, so it also covers the mask recovered during a search.

A single pass can also collect all the coefficients in a linear combination of endpoint equations. Each coefficient is a subset of the fifteen edges. [The packed check](../Levine/PolarSectionColumns.lean) stores these subsets in separate 16-bit fields and adds them by XOR. Lean proves that every field agrees with the previous coefficient calculation. To check whether a parity loss is forced, the checker counts the set bits in three groups of five using the verified population table.

## A vertex bound shared by many cut spaces

In chart 4/607, three prices cover 998 of the 1,005 cut spaces left by the initial check. In chart 4/3307, five prices cover 908 of the 931. The remaining spaces go through the individual checks above.

Assign a nonnegative weight $w_e$ to each edge and fix a threshold $t$. Write $w(c)$ for the total weight of the edges in a cut $c$. For any possible cut space $S$ of dimension $p$, the [vertex bound](../Levine/WeightedStarBudget.lean) gives

$$
t(p+1) \le 2\sum_e w_e + \sum_{0\ne c\in S}\max(0,t-w(c)).
$$

Indeed, in a loopless nonbipartite graph there are at least $p+1$ distinct nonempty vertex stars. Each is a cut. The total weight of these distinct stars is at most twice the sum of all edge weights, since each edge has two endpoints. Adding each star's deficit raises its contribution to at least $t$. Summing the deficits over all nonzero cuts can only increase the right side.

[The checker](../Levine/ChartWalshVertex.lean) verifies a table of deficits for all cuts in a chart. For any mask it recovers $p$ from the cardinality $2^p$ of the represented space. Intersecting the mask with each of four bit planes then adds precisely the deficits of the cuts in the mask. A strict violation of the displayed inequality rules out that mask. Neither the choice of weights nor the proposed mask assignments need to be trusted.

## Applying vertex prices to entire tables

For a fixed image dimension $d$ the rank of the cut space is $h=r+4-d$.
The proof of [this identity](../Levine/ChartWalshStar.lean) uses the cardinalities of the space and its annihilator. This lets the search charge the fixed fee
$2\sum_e w_e+1-(h+1)t$ at the zero cut. Every space contains that cut once. The additional unit makes nonnegative profit imply a strict violation of the vertex inequality.

The proposed table has mass 80. Its entry at each cut equals 256 plus the shortfall and, at the zero cut alone, the fee. Since $16\cdot80=5\cdot256$, subtracting five times the entry from sixteen times the mass gives the desired profit up to a positive factor of five. [The packed check](../Levine/ChartWalshStarPacked.lean) verifies the entire table as an integer equality and proves that the entries fit without carries.

[The combined check](../Levine/ChartWalshStarSearch.lean) appends only those vertex tables that were checked for the actual image dimension. For each possible lift, either an ordinary price succeeds, a vertex price succeeds, or a separate proof is required for that cut space. The Python search samples candidate prices to reduce the size of the proposed list. Lean checks coverage on all lifts.

The [last image](../Levine/ChartWalshStarPages.lean) can have a separate proof. In rank five the search splits its $2^{20}$ lifts into sixteen pages. Each page fixes the high bits of the four basis lifts. The proof checks the permutation of bits, every page, and the separate tests for any uncovered lifts. In chart 5/1191 one lift needs the additional test.

Chart 4/2809 uses a [graphic test](../Levine/LocalDoubleFull.lean) on the last image. For a graph of cut rank four, each edge column must be a nonzero difference of two of at most five vertex labels. The check forms a mask recording the columns that occur. It requires a price or a separate test at every address that the graph condition permits.

## Contracting edges

An edge contraction identifies its endpoints. On the cut space this amounts to setting the corresponding edge bit to zero. The proof of [the general contraction bound](../Levine/LocalDoubleContraction.lean) chooses a representative of each class of vertices that every allowed coloring colors alike. The graph on these representatives realizes exactly the allowed cuts. Projecting edges this way may create loops or parallel edges, and the proof permits both.

For a graph of cut rank $4+q$, imposing $q$ such conditions leaves rank at least four. [The column check](../Levine/LocalDoubleFrames.lean) exhibits four coordinates that describe all remaining cuts. Each edge key may be changed by adding any chosen pivot edges and any linear combination of the lifted normals. These terms all vanish on the restricted space. The four-coordinate graph test therefore applies, with zero columns allowed. An actual graph has to survive [every contraction tested](../Levine/LocalDoubleFrameSearch.lean).

There is also a [batched version](../Levine/LocalDoubleFrameBatch.lean). It allocates one block of bits per contraction, takes the union over allowed masks, then intersects the blocks. Each contraction can use its own mask. The blocks share only the address of the lift.

In [dimension five](../Levine/LocalDoubleFive.lean) a projected nonzero column can also be chosen directly from the bits of the lift. In each assignment where the chosen bit is set, contraction makes the two endpoint labels coincide. The other assignments remain available for another test.

The [six-dimensional test](../Levine/LocalDoubleSix.lean) contracts a pair of edges. It uses the pair only on assignments where the last two coordinates of its columns form an invertible matrix over the two-element field. On those assignments, [elimination](../Levine/LocalDoubleSixProjection.lean) clears both coordinates by adding pivot columns. These additions preserve the value of every cut that vanishes on both edges. [The parallel test](../Levine/LocalDoubleSixMasks.lean) computes the determinant and the four reduced coordinates at every address. A singular pair never excludes an assignment. The generator option is `--six` for a rank-five chart with a three-dimensional image.

## Checking four independent lifts in pages

For a four-dimensional image in rank five, each of four syndromes has 32 possible lifts. Fix the top bit of each lift. This leaves 16 pages with 65,536 choices apiece. [The address calculation](../Levine/ChartWalshPages.lean) separates the page number from the address in that page. It checks the calculation on unit vectors and proves that it holds on every input by linearity.

The [page bound](../Levine/ChartWalshPageBound.lean) and [coverage theorem](../Levine/ChartWalshPageCoverage.lean) allow each page to use its own prices. In chart 5/3307, for example, price 1 works on pages 2 and 13, and price 0 works on all fourteen other pages. [The final step](../Levine/ChartWalshPageChoice.lean) requires a separate proof for each of the 66 proper images.

The [five-dimensional page test](../Levine/LocalDoubleFivePage.lean) can first discard assignments with a zero edge column or an impossible edge contraction. [The column identity](../Levine/LocalDoubleFivePageColumns.lean) shows that combining the four variable bits with the fixed fifth bit recovers the exact column of the original graph. On each page the remaining assignments must pass a price or reach the separate check with their original address. Chart 5/3812 uses the zero-column test on its sixteen pages and needs no additional contractions on those pages.

For rank six, each lift has two high bits. Their eight bits specify one of 256 pages. The 16 remaining bits specify one of 65,536 columns on the page. Lean checked all 16,777,216 possibilities for chart 6/253.

The `--six-pages` option also permits [pairs of edge contractions on a page](../Levine/LocalDoubleSixPage.lean). The [column calculation](../Levine/LocalDoubleSixPageColumns.lean) combines the four address bits with the two fixed bits of each lift. The graph test uses the resulting six coordinates. A missed price on a permitted address must still pass the guard at its original 24-bit address.

For a large rank-four check, [the split scan](../Levine/LocalDoubleFullSplit.lean) lets Lean verify the residual address mask in pieces. The proof first identifies that mask exactly. Each split assigns its low and high bits to the two children, so a missed address cannot disappear between blocks.

Some charts require more than prices. [The inverse address proof](../Levine/ChartWalshPageSparse.lean) checks the reconstruction on unit vectors and extends it by linearity. For every missing price bit, the checker reconstructs the lift, computes the corresponding cut-space mask, and tests the proposed obstruction on that exact mask. [The combined theorem](../Levine/ChartWalshPageEither.lean) also requires coverage of the smaller images.

## Reproduction

The following examples run from the upper project. The Python generators use NumPy and propose witnesses. Each Lean module contains all the data needed to verify its theorem with the pinned toolchain.

```sh
python3 -B handoff/polar_walsh.py 5/2941
python3 -B handoff/polar_walsh.py --signed 4/2930
python3 -B handoff/compact_walsh.py 4/2676
python3 -B handoff/bundle_walsh.py 5/1095 6/230 c5/3065
python3 -B handoff/batch_polar.py 4/62
python3 -B handoff/batch_polar.py --signed 4/5395 5/1478 4/4400 4/5870 4/3118
python3 -B handoff/batch_polar.py --vertex 4/607 4/3307
python3 -B handoff/star_walsh.py 4/848 5/22 5/1191 5/1836 5/1592
python3 -B handoff/star_walsh.py --graphic 4/2809
python3 -B handoff/star_walsh.py --contracted 4/3098
python3 -B handoff/star_walsh.py --frames 4/18 4/19
python3 -B handoff/star_walsh.py --five 5/3812
python3 -B handoff/star_walsh.py --six 5/3273
python3 -B handoff/paged_walsh.py 5/3307 6/253
python3 -B handoff/paged_walsh.py --guarded 5/519
python3 -B handoff/index_charts.py --commands
lake build Levine.ChartWalshData.PivotSelection
```

The last Python command lists the regeneration commands for all modules in this index. The index takes its bits from the types of the checked theorems. Repeating a proof adds no new bit.

## When the cut space contains listed graphs

A high-scoring orientation may already occur in the catalogue. In that case an exclusion test alone can leave the whole cut space open. [The fixed-space checker](../Levine/ChartWalshFixed.lean) lets the price search pass this case to the vertex search. A vertex star is the cut obtained by switching that vertex alone. It must belong to the given space. Conversely, the vertex stars generate all physical cuts. [The span test](../Levine/GraphSpanTarget.lean) checks equality on all chart addresses before asking for an orientation certificate.

The theorem `Levine.GraphCutSpan.Fixed.safe` proves this reduction for graphs with arbitrarily many unused hats. It still requires a checked search and proofs for the terminal layouts in each application. The reduction alone adds no charts to the index.

For chart 307 the two surviving single-normal spaces each yield 248 terminal layouts. These commands regenerate the layout lists and the proofs that the search reaches every physical graph in each space.

```sh
python3 -B handoff/fixed_space.py --write 4/307/137 4/307/143
python3 -B handoff/fixed_space.py 4/307/137 4/307/143
lake build Levine.FixedSpaces.Row4_307_137Valid Levine.FixedSpaces.Row4_307_143Valid
```

[FixedSpaceRoutes](../Levine/FixedSpaceRoutes.lean) checks a relabeling at every terminal before using its signed certificate. The generator uses the same signed tables as the earlier rank-four reconstruction. The layout proofs alone leave this orientation check open.
