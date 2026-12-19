# Using symmetries in the Walsh check

A chart fixes a binary linear space of edge cuts modulo four simplex
coordinates. A change of those four coordinates permutes the fifteen
edges. When the permutation preserves the chart, a proof for the
relabeled graph also covers the original one. The generator proposes
such changes and Lean verifies them.

Three options in [star_walsh.py](star_walsh.py) use this fact at
different points in the calculation. Each can save work even when the
price tables themselves have no symmetry.

## Transport of individual cut spaces

With `--orbit`, the generator groups the residual cut masks under
permutations that preserve the chart. Each lookup includes a proposed
change of coordinates and the address of the destination. The
[transport proof](../Levine/ChartWalshSymmetry.lean) checks a proposed
linear change on a basis and proves that each step permutes the bits of
the mask as required. The destination guard must accept the resulting
mask. A wrong pointer cannot silently discard a case.

## Descent on the syndrome image

With `--image-orbits`, Lean can dispose of an entire image at once.
The image is a subspace of the four character coordinates. Its nonzero
members determine a fifteen-bit integer. The
[image calculation](../Levine/ChartWalshImageTransport.lean) shows that
a chart symmetry permutes the bits of this integer by the same
permutation it applies to the edges. It uses the fact that a functional
belongs to the image exactly when it vanishes on every simplex vector
in the cut space, by the double annihilator identity.

For each of the 67 possible images the generator supplies an ordinary
proof or a change that strictly decreases this integer. The
[descent theorem](../Levine/ChartWalshImageCases.lean) uses induction
on the integer and composes the change of coordinates with the final
graph relabeling. The computation need not establish a group order or
the completeness of a list of representatives.

## Many lifts of the full image

In rank four, an address of the full image gives four choices of four
bits each. Hence a mask of 65,536 bits can describe a set of lifts.
With `--lift-orbits`, the checker can cover such a set by starting
from a small set of individually certified addresses.

A chart symmetry acts linearly on cuts. The dual action sends each
cut equation to the corresponding equation after the change. For a
fixed combination of the four basis equations, the coefficients of
the equation are affine functions of the address. The
[affine check](../Levine/ChartWalshAffine.lean) compares these
functions at zero and at every unit address. This proves the equations
agree everywhere, in both directions.

Starting with the addresses that passed individual checks, Lean
repeatedly adds the preimage of the current set under a verified
affine action. The [closure proof](../Levine/ChartWalshOrbitClosure.lean)
shows every address added this way is safe. The last check requires
the resulting set to contain every address left by the price and graph
tests. There is no assumption that the set of unpaid addresses is
invariant under the group.

Use `python3 -B handoff/index_charts.py --commands` to see the exact
options used for each registered chart. Python proposes the data. The
proofs of the chart theorems run in the Lean kernel.

## Example with grouped graph searches

[Chart 2119](../Levine/ChartWalshData/SignedPivot4_2119.lean) uses
nine of the 67 images directly. Its full-image table has 2,814 lifts
left after numerical tests. Lean checks 30 of them individually, then
uses nine steps of affine transport. Six cut spaces have detailed graph
searches, grouped into one module. To compare those searches with the
checked-in sources, regenerate the main certificate, and run Lean,
execute these commands from the upper project.

```sh
python3 -B handoff/fixed_signed.py 2119 --grouped
python3 -B handoff/star_walsh.py --frames --priced-packets --fixed --stacked-occupancy --share --orbit --image-orbits --lift-orbits 4/2119
lake build Levine.ChartWalshData.SignedPivot4_2119
```
