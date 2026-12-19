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
