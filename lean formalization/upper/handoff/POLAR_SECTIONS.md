# Choosing the physical words in a parity argument

The [endpoint identity](ENDPOINTS.md) applies to any two words. When
we add equations involving many words, the choice of those words
matters. In particular, the decoder can see hats that do not occur in
any of the fifteen edges. Simply fixing all such hats in advance could
decrease its score.

## Three ways to sample the words

Write $F$ for the map sending a binary hat word to its fifteen cut bits.
It is linear over $\mathbf F_2$. Let $S=\operatorname{im}F$ and
$K=\ker F$. Write $P(X)$ for the score of $X$ plus the score of its
global sign reversal. The decoder is evaluated separately on the two
words.

* [Independent representatives](../Levine/LocalDoublePolarLift.lean).
  Each fiber has exactly $|K|$ words. Taking a word with the largest
  paired score in each fiber can only increase the average. Endpoint
  equations apply to these representatives, even when the choices
  made in different fibers have no relation.
* [Linear sections](../Levine/LocalDoublePolarSection.lean).
  Choose a linear section $B$ with $F(Bc)=c$ for $c\in S$. Such a map
  exists by lifting a basis of $S$. For a uniformly chosen linear map
  $R:\mathbf F_2^{15}\to K$, the word $Bc+Rc$ is uniform in the fiber
  of every nonzero $c$. To see this, choose an edge $v$ with $c_v=1$.
  For any $h\in K$, adding the map $z\mapsto z_v h$ permutes the choices
  of $R$ and translates $Rc$ by $h$. When $c=0$ the two endpoints of
  every edge have the same hat, so every paired score in that fiber is
  zero. Averaging over all $R$ therefore preserves the original mean.
  Some linear section achieves at least this mean. Every binary
  relation on its cuts holds on the corresponding words.
* [Affine sections](../Levine/LocalDoublePolarAffine.lean).
  Suppose a particular nonzero cut $s$ is the star of a vertex $a$.
  We can choose a linear section $B$ with $Bs$ equal to the word
  supported on $a$ alone. Indeed, one can include $s$ in a basis for
  the lifting construction. Keep this $B$ fixed and add a uniformly
  chosen common $h\in K$ to $Bc$ for all $c$. Each representative is
  now uniform in its fiber, including the zero fiber. Some translate
  again achieves at least the original mean. In the parity calculation
  we may include the special word $Bs$ as an auxiliary row. All other
  rows use $Bc+h$. Each checked relation must include an even number of
  these translated rows to cancel $h$.

Selecting one common section makes the representatives dependent.
The proof uses linearity of finite sums and needs only the stated
distribution for each individual cut. In particular, the assertions
concern all decoders on the full word.

## What the parity calculation costs

For a fixed pair of decoded characters, the unsigned bound counts the
active edges where the two characters differ. On such an edge both
terms in the paired score contribute the same sign. A wrong sign
there loses four points from the paired bound. Give the edge weight
$w_e$ and the corresponding loss is $4w_e$.

A target $D$ is a set of edges on which every character has even
parity. The checker verifies two numerical facts for a requested loss
$L$ in the average of the two scores.

1. Each character either falls short of the proposed maximum by at
   least $L$ or meets the cut on all of $D$.
2. Every edge in $D$ has $2w_e\ge L$.

If the first endpoints have odd parity on $D$, they must disagree with
the first decoded character somewhere in $D$. Thus either the first
test already pays the loss or the second test pays it at a wrong sign.
Within a group, the endpoint equations and the section relations force
at least one target to have odd parity. The [group
checker](../Levine/LocalDoublePolarLinear.lean) adds losses only when
the candidate cuts are disjoint between groups. Auxiliary rows with
zero target may be shared.

## Reproducing the rank-four certificates

Run these commands from the upper project with Python 3.11 or later.

```sh
python3 -B handoff/polar_rows.py
python3 -B handoff/polar_star.py
lake build Levine.LocalDoublePolarData.Selection Levine.LocalDoublePolarData.Star4406
```

The first two commands compare the generated source byte for byte.
Use `--write` to regenerate it. Only the Lean build checks the proofs.
The selection covers 88 rank-four charts of mass 54 using ordinary
endpoint conflicts, exterior prices and forbidden minors. The
separate star certificate handles one physical mask in chart 4406 of
mass 52. It is combined with the other masks in the Walsh search.

## Checking several vertex certificates together

Run the following command from the upper project to generate one Lean
module for four rank-four charts.

```sh
python3 -B handoff/batch_polar.py --vertex 4/2143,5241,4729,1885
```

The output `SignedPivotBatch4_2143.lean` shares one import header.
Each chart retains its own namespace, kernel checks and theorem
`checked` for its original archive index. The generator requires the
same imports throughout a group. To compare the result with an existing
file, pass `--out` followed by a separate directory. The index generator
reads every theorem from the grouped source. Compile the module before
registering its results.

With `--vertex --planes`, Lean checks the full table of losses from a
vertex certificate in parallel. Each field has 32 bits. The checker
first verifies that the high 28 bits vanish in every field, then gathers
the remaining four bits into separate planes. The theorem
`Table.test_of_planes` in
[ChartWalshVertexPlanes](../Levine/ChartWalshVertexPlanes.lean)
recovers the original pointwise score test. For example, regenerate
the four charts in `SignedPivotBatch4_4515.lean` with

```sh
python3 -B handoff/batch_polar.py --vertex --planes 4/4515,5943,1594,4966
```

## Pricing all lifts with one vertex inequality

The option `--vertex --vertex-prices` includes the four-plane check and
lets one vertex inequality cover many lifts in a sparse Walsh table.
For a space of dimension $d$, write $h$ for the threshold, $E$ for the
sum of the edge weights and $L(x)$ for the loss at cut $x$. The new price
assigns the profit

$$
5\bigl(h(d+1)-2E-1-2^d L(x)\bigr).
$$

The space has $2^d$ elements. A nonnegative total profit would imply
$2E + \sum_x L(x) \le h(d+1)-1$, contradicting the weighted star
budget. The theorem `Pivot.Vertex.checked_of_tests` in
[ChartWalshVertexPrices](../Levine/ChartWalshVertexPrices.lean)
proves that the dimension used by the price equals the actual cut rank.
It checks this separately on each syndrome image that uses the new
table, without assuming that all images have the same dimension.
`Pivot.Vertex.confirm` checks the packed integers against all the cut
losses. Original exterior prices retain their own validity checks. Any
lift missed by the combined price table goes through the original
individual test. Images without a sparse table use the original tree.

To regenerate the first group checked this way, run

```sh
python3 -B handoff/batch_polar.py --vertex --vertex-prices 4/5200,5216,950,750
```

For charts with a three-dimensional syndrome table, `--vertex-split`
also builds a table for two-dimensional images. The two tables require
different cut ranks. The theorem `Pivot.Vertex.checked_of_choices`
allows separate certificates at every image and checks the relevant
rank each time. `Pivot.Vertex.checked_of_split` applies this result to
the two tables. If an image has no table, its original proof by cases
is still required. The generator can reconstruct the individual
fallback pointers by following the original tree for the uncovered lifts.

```sh
python3 -B handoff/batch_polar.py --vertex --vertex-split 4/725
```

## Checking contractions and signed losses together

A single rank-four chart can have thousands of lifts. The generator
first proposes exterior or vertex prices to cover entire sets of
lifts. To check the remaining lifts it uses a property of the graph
whose edges are the fifteen pairs of chosen hats. In coordinates on
its cut space, the edges have column labels. Contracting independent
edges gives another graph. When the quotient has dimension four,
the surviving labels must fit one of the
[verified sets of labels](../Levine/LocalDoubleFullRoster.lean).
An edge parallel to a contracted edge can acquire label zero. The
original edges have distinct endpoints.

For each of the sixteen possible labels, one integer records which
lifts contain that label. A lift fits a proposed set exactly when none
of its forbidden labels occurs. The option `--sparse-occupancy` uses
[the lists of forbidden labels](../Levine/LocalDoubleRosterSparse.lean).
Lean checks those lists against the full roster. With
`--stacked-occupancy`, [a common computation](../Levine/LocalDoubleStacked.lean)
can handle several contractions by giving each one a separate block
of bits. The theorem `joint_at` proves that reading one block returns
the result for that contraction alone. If a choice of pivots is
dependent on a particular lift, it cannot exclude that lift.

For a lift still requiring a sign argument, `--priced-packets` groups
several parity proofs with a common price and common list of losses.
[The section checker](../Levine/PolarSectionBatch.lean) allows
different cuts and equations in each position. Lean verifies the
[loss tables](../Levine/PolarSectionRates.lean), the
[parity implications](../Levine/PolarSectionFast.lean), and the
[final inequality in every position](../Levine/PolarSectionScores.lean).
A reference to a packet must reproduce the actual mask of the lift.
Consequently the grouping and the choice of prices can be made by
Python without trusting the search.

The option `--small-sections` first looks for a proof using three
auxiliary cuts. Every target in that proof is a binary sum of these
cuts. A linear section on the full cut space preserves all those sums,
so the three cuts need only span the targets used in the argument.
The cycles in the endpoint equations must still meet every cut of the
full space evenly. Lean checks that condition against the full mask
and uses that same mask for the score total. If
[the three-cut search](small_sections.py) finds no such proof, the
generator tries the original search on the full space.

To reproduce three examples from the upper project, run

```sh
python3 -B handoff/star_walsh.py --frames --stacked-occupancy 4/2 4/3
python3 -B handoff/star_walsh.py --frames --priced-packets --sparse-occupancy 4/26
lake build Levine.ChartWalshData.SignedPivot4_2 Levine.ChartWalshData.SignedPivot4_3 Levine.ChartWalshData.SignedPivot4_26
```

The Python commands rewrite the corresponding Lean files. Each
module ends with a theorem named `checked` for its chart. The build
checks these theorems independently of any unfinished charts.

## Additional contractions at rank five

Run the following from the upper project to regenerate the certificate for chart 5/38.

```sh
python3 -B handoff/star_walsh.py --five-frames --stacked-occupancy --share --orbit --priced-packets --small-sections 5/38
lake build Levine.ChartWalshData.SignedPivot5_38
```

For a syndrome image of dimension $d=1$ or $2$, the cut space has
dimension $5+q$, where $q=4-d$. First set $q$ proposed edges to zero.
The [frame checker](../Levine/LocalDoubleFiveFrame.lean) verifies
that every cut satisfying these equations can be read from the proposed
five-coordinate columns. It then selects one additional edge. On each
lift where the selected coordinate of its column is one, adding that
column clears this coordinate in every other column. The operation
preserves all cuts that also vanish on the additional edge.

The resulting four-coordinate columns must satisfy the
[graphic contraction theorem](../Levine/LocalDoubleContraction.lean).
The dimension calculation in that theorem allows arbitrary proposed
edges. A zero pivot bit leaves the lift in the search. Any lift that
survives the contractions must still pass a price or its own guard
before the chart is certified.

## Splitting large rank-six price tables

A three-dimensional syndrome image at rank six has $2^{18}$ possible
lifts. The option `--partial-prices` assigns each successful lift to one
of the prices that pays for it. The [checker](../Levine/ChartWalshPartialPrices.lean)
verifies groups of up to three prices using packed arithmetic. For a
price with only a few assigned lifts, it reads the Walsh coefficients
at those lifts directly. Both tests prove the same nonnegative bound
on the physical sum.

The masks proposed for the groups can overlap. Lean takes their union
and runs the guard on its entire complement, so omitting an address
from a price mask leaves that address to be proved another way.
The following example uses both kinds of price test.

```sh
python3 -B handoff/star_walsh.py --partial-prices --image-orbits --orbit 6/440
lake build Levine.ChartWalshData.SignedPivot6_440
```
