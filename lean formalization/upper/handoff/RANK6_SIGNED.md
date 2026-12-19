# Signed orientations in rank six

The theorem `Levine.RankSixSigned.listed` in
`Levine/RankSixSigned/PositiveLayouts.lean` covers all 1,288 archived
rank-six layouts. It takes a physical star pattern and an index
`q : Fin 1288`. Its key hypothesis says that every star in
`RawPhysical.source (1685 + q.val)` occurs in the pattern. The hats in
these stars can be numbered in any order. The selector can depend on
other hats.

This theorem settles the signed calculation once we have identified an
unsigned layout. Graph coverage requires a separate proof that a high
graph reaches a listed layout or is excluded by another bound. The
theorem alone does not establish the unrestricted upper bound.

## Why the calculation covers every orientation

1. `UnsignedOrbits.lean` verifies a change of coordinates and a
   relabeling of hats from each of the 1,288 lists of stars to one of
   34 canonical layouts. We normalize the orientation **after** this
   change, since relabeling can change the orientation.
2. `Cuts00.lean` through `Cuts13.lean` verify 896 profiles, each giving
   a bound at all 1,024 normalized orientations. Together with 128
   profiles from the earlier tables they form the bank of 1,024 cuts
   in `Bank.lean`.
3. `Paired.lean` proves that pairing a word with its complement gives
   the full sum in `Numeric.lean`. The checker verifies the cut labels
   and the pairing itself. The two words have the same crossing edges.
   The checker accounts for the reversal of signs.
4. `Terminal443.lean` through `Terminal476.lean` verify the resulting
   Boolean checks by kernel reduction. `Score.lean` converts each
   result to a bound on the sum of the ranges over the sixteen
   characters. For every orientation except the recorded one, this
   sum is at most six times the number of words.
5. `Terminal.lean` proves that the bound excludes a high selector at
   those orientations. In the remaining orientation it verifies the
   signature against the published list. `PositiveLayouts.lean`
   assembles the unsigned transports and these 34 proofs.

## Chart 251

`PageGeometry.lean` and `ChartPages.lean` show that a physical graph
in this chart contains five triangles sharing edge 2. Using one-based
labels, their triples are (2,4,6), (2,8,10), (2,9,11), (2,12,14) and
(2,13,15). Two triangles can have the same third vertex. Edges 1, 3,
5 and 7 are outside the triangles.

`HubSigns.lean`, `CoreSigns.lean` and `PageScore.lean` reduce the signs
on the eleven triangle edges to a choice of 64 keys for each value of
the central cut bit. The four other signs remain free. `PageTotals.lean`
bounds the resulting scores on the actual cut space. `Screen.lean`
handles a relative endpoint colour in each cut fibre. Either that
colour is determined by the cut or the two possible colours occur
equally often.

## Checking the four remaining cut spaces on chart 251

For each of the four masks, the `Keys` modules compare all 4,096 pairs
of keys. At most four survive. The `Ledger` modules transpose the
1,024 cut words, so one integer holds the value of one bit at every
cut. `LedgerPlanes.lean` proves that comparing these integers in binary
bounds the score at each cut separately.

The `Colour` modules then test the relative colour of an endpoint of
an off-page edge. In the linear case the total is a Walsh coefficient
plus a constant. If a high selector exists, the linear part must
vanish on cuts missing both that edge and the central edge. If the
two edges were disjoint, we could toggle the two endpoints of just
the chosen edge. This leaves both cut bits zero but changes the
relative colour. The independent-colour case is excluded by averaging
the two scores. `Endpoint.lean` proves this implication. A
`Contact` module combines the tests for all four edges of a mask.

Once every edge touches a hub, `HubPatterns.lean` recovers the other
vertex stars and gives 640 choices of first-hub star over the four
masks. For such a choice, the orientations for the two values of the
central cut differ by a fixed mask. The edges outside the first star
are precisely the ones whose signs change relative to the first hub.
`HubTurn.lean` proves this identity on active edges, where the signs
matter. `HubTotals.lean` adds the two tables of scores with the
corresponding translation. Each `HubList` proof checks every choice.
The generated lists use the score comparison for 620 choices and give
transports to the signed terminals for the other 20.

The generators are `rank6_pages.py`, `rank6_colours.py`,
`hub_patterns.py` and `hub_routes.py` in `handoff/`. The numerical
certificates have to be combined with the contact and cut-space
coverage proofs before they establish the chart theorem.

## Replay

Run from `lean formalization/upper` with the pinned Lean 4.24.0 toolchain.

```sh
lake build Levine.RankSixSigned.PositiveLayouts
printf '%s\n' 'import Levine.RankSixSigned.PositiveLayouts' \
  '#print axioms Levine.RankSixSigned.listed' | lake env lean --stdin
```

The local incremental replay checked all 34 layouts and the combined
theorem. The axiom report for `listed` contains only `propext`,
`Classical.choice` and `Quot.sound`.

`handoff/rank6_signed_data.py` regenerates the 14 cut blocks, the bank
and the 34 canonical inputs with `generate`. Its `verify` and `splits`
commands inspect the integer data independently. Lean builds from the
committed sources without running Python. The original records are
numbered 1685–2972 in `Levine/RawPhysical/Tables.lean`. Their source is
`catalogue_16_5/shards/r6-00240-00255/recovered.data` in
`certificates/census/raw-16-5.zip` inside the
[manuscript certificates](../../../paper/certificates.zip).
