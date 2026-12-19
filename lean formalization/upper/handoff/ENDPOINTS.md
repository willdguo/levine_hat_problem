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

## Reproduction

The following examples run from the upper project. The Python generators use NumPy and propose witnesses. Each Lean module contains all the data needed to verify its theorem with the pinned toolchain.

```sh
python3 -B handoff/polar_walsh.py 5/2941
python3 -B handoff/polar_walsh.py --signed 4/2930
python3 -B handoff/compact_walsh.py 4/2676
python3 -B handoff/index_charts.py --commands
lake build Levine.ChartWalshData.PivotSelection
```

The last Python command lists the regeneration commands for all modules in this index. The index takes its bits from the types of the checked theorems. Repeating a proof adds no new bit.
