# Rank-six signed orientations at the pause

## What Lean has checked

All paths below are relative to `lean formalization/upper`. The source modules are in `Levine/RankSixSigned/`.

- `PageGeometry.lean` and `ChartPages.lean` establish `Levine.RankSixSigned.chart_pages`. Every physical graph on archived rank-six quotient 251 contains five triangular pages sharing edge 2. Their formal triples are ((2,4,6),(2,8,10),(2,9,11),(2,12,14),(2,13,15)), with one-based formal labels. Distinct pages may share their third vertex. The four edges at labels 1, 3, 5 and 7 are outside these triangles. There is no signed-score premise in this theorem.
- `Cuts00.lean` through `Cuts13.lean` contain 14 independently checked groups of 64 rank-six character bounds. The 896 new cut profiles and 128 existing profiles give a common bank of 1,024 cuts for the 34 normalized layouts. `Bank.lean` checked successfully. Each profile supplies an upper bound at all 1,024 normalized orientations.
- `Numeric.lean` proves the semantics of the integer sums. `Score.lean` proves `Certificate.distance_total`. For a certificate whose input passes its Boolean test, the sum of the sixteen-character ranges over all local words is at most six times the word count at every orientation other than the recorded exception.
- `Segments.lean` proves `checked_of_steps`. A sequence of checked consecutive intervals verifies the full word sum. Each layout uses `eval%` to suggest prefix tables. The checker verifies all transitions and the final upper bound in the kernel. This module passed a direct local Lean replay.
- `Glue.lean` proves `sum_glue` in a normal Lake build. If a partition of the vertices has no crossing edges, identifying a vertex from one side with a vertex from the other expresses the original scalar score as the mean of two glued scores. The second reverses every arrow in one side. The lemma applies to any integer observable of the crossing mask and signed mask.

## Candidate instances and exact verification boundary

- `Terminal443.lean` through `Terminal476.lean` contain the 34 complete proposed layout certificates. No full one of these 34 modules was confirmed by this lane before the pause. A diagnostic for `Terminal469` successfully checked all 512 cut tags and the first four of its 64 eight-word intervals. The diagnostic was temporary and adds no hypothesis or dependency to the source.
- `Terminal.lean` contains the physical interpretation of a completed certificate. `UnsignedOrbits.lean` checks that an archived unsigned layout transports to the corresponding normalized shape. `PositiveLayouts.lean` assembles the 34 instances and the 1,288 unsigned transports into `Levine.RankSixSigned.listed`. These three modules await Lean validation.
- The intended theorem accepts a star pattern and an index `q : Fin 1288`. It requires the masks of `RawPhysical.source (1685 + q.val)` to occur in the pattern. It allows every normalized orientation, arbitrary ordering of the actual vertices, and arbitrary dependence of the selector on other hats. This membership premise is substantive. Even a successful build of `PositiveLayouts` leaves the exhaustive physical cover of quotient 251 and the other ranks open.

## Integer evidence and its source

The archived sources of row 251 are the 1,288 records numbered 1685–2972 in `Levine/RawPhysical/Tables.lean`. Their release file is `catalogue_16_5/shards/r6-00240-00255/recovered.data` inside `certificates/census/raw-16-5.zip` in the [manuscript certificates](../../../paper/certificates.zip). The raw records have distinct unsigned star lists. Their checked signed relabelings target exactly published indices 443–476. Independent integer calculations recovered a single orientation with uniform total greater than six per word on each of those 34 canonical layouts. An independent mask check accepted all 1,288 unsigned transports.

The 1,288 positive layouts are connected. On each canonical layout, the two highest normalized scores together lie strictly below twelve times the number of words. The smallest integer margin was 66. Every nontrivial articulation split of each canonical shape induces a nonzero orientation shift modulo the affine gauge. These last numeric facts were checked by Python. A complete Lean argument excluding disconnected graphs would still need to certify the two-score bounds, articulation masks, normalize the shifted orientations, and apply the gluing identity.

`handoff/rank6_signed_data.py` preserves the data-generation and independent audit code. Run it from any directory using Python 3. The `verify` and `splits` options inspect exact integer values. The `generate` option rewrites the 14 cut blocks, bank, and 34 candidate certificate sources. Normal builds only need the committed Lean sources.

## Resume

Use the pinned Lean 4.24.0 toolchain. Run the following commands from `lean formalization/upper`, or give the named modules to the existing build queue. On the 16 GiB development Mac, concurrent cold builds produced serious swap pressure. Resume under the existing coordinated resource limit.

```sh
lake build Levine.RankSixSigned.Terminal469
lake build Levine.RankSixSigned.UnsignedOrbits
lake build Levine.RankSixSigned.PositiveLayouts
```

For a serial replay of individual arithmetic instances, run the eight 512-word layouts (469–476), the 23 1,024-word layouts (446–468), then the three 2,048-word layouts (443–445).

```sh
for i in $(seq 469 476) $(seq 446 468) $(seq 443 445)
do
  lake build "Levine.RankSixSigned.Terminal$i" || exit 1
done
```

After all dependencies build, inspect `#print axioms Levine.RankSixSigned.listed` after importing `Levine.RankSixSigned.PositiveLayouts`. For atlas coverage, a word-search leaf with an actual `LowStarChart.Pattern i j s` can cite the theorem using the raw index and the containment proof. The release's rank-six physical replay reaches 537 spaces after its gradient and additional price filters, of which 169 have a positive physical record, all in row 251. The filters and exhaustive leaves still require a sound coverage argument in Lean.
