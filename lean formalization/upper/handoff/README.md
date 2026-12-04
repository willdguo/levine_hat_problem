# Paused Lean formalization of the Levine hat game

Paused by request on December 3, 2026, at roughly 4:05 p.m. Pacific. The target is the unrestricted two-player value $V_2=7/20$ for measurable rules on independent fair stacks. **The unconditional equality is still open in Lean.**

## Starting point

This work started from GitHub main at `ff6695017a1df72fe1ed3e7b68f41ea97cc57b5d` and includes the verified public checkpoints through `664c11592193ed5f3b8612fb3010adea2bdeac70`. This branch also contains candidate source and data that have never passed an end-to-end build. A source audit at pause found a local source file for every `import Levine.…` in the upper project's proof modules.

The measurable game value is the real supremum of `attainableWinProbabilities`. Lean 4.24.0 checked `Levine.target_le_gameValue` unconditionally and `Levine.gameValue_eq_of_unrestrictedUpperBound` from the stated upper bound. We audited both with `#print axioms` and obtained `propext`, `Classical.choice` and `Quot.sound`. The last seating proof on the starting branch already supplied `BookPair.Verified.all_current_seats`. The working copy of `UpperProgress.lean` connects this to the public theorem and leaves explicit hypotheses for physical graphs and diagram prices. That edited wrapper still requires a build. [Game value](../Levine/GameValue.lean) · [Seating proof](../Levine/BookPairProgress/CurrentSeatingProof.lean) · [Combined theorem](../Levine/UpperProgress.lean)

## Remaining proof

| Obligation | Verified starting bound | Progress in this snapshot |
| --- | ---: | --- |
| Book diagram prices | 86 diagrams | Ledgers available for all 86. Individual arithmetic and endpoint checks passed. The combined price theorem and all of its dependencies still need kernel replay. |
| Rank 3 physical graphs | 1,218 representatives | Native discovery covers all 562 high-mass and 656 low-mass representatives. The low-mass classification identifies 193 surviving signed records. Kernel verification of the complete enumeration and pricing remains open. |
| Rank 4 physical graphs | At most 4,609 | Native search reproduced the 273 surviving signed records. Source includes the terminal reduction and a concrete branch on representative 1028. Exhaustive coverage and the bulk receipts remain open. |
| Rank 5 physical graphs | At most 2,523 | Native replay reproduced all 219 signed outputs. Sources address the 1,574 layouts surviving the uniform price. A verified exhaustive search still has to reach those layouts or certify every discarded branch. |
| Rank 6 physical graphs | At most 315 | For representative 251, Lean proved the five triangles share a common edge. Checked profile and score lemmas support the orientation reduction. The complete physical enumeration for all remaining representatives is open. |
| Rank 7 physical graphs | 6 | Lean checked the restricted core patterns for the six remaining representatives. Row 15 has a numerical closure and a candidate compact certificate. Its full kernel replay is pending. |

The graph methods can cover the same representative several times. The figures for native searches cannot be subtracted from the starting bounds without a Lean theorem connecting the corresponding row indices and hypotheses.

## Resume order

1. Read [build setup and diagnostics](BUILD.md). Use the pinned upper project in `lean formalization/upper`. Reuse the existing Lake cache on the same host. A fresh checkout needs Lean 4.24.0, the pinned package revisions and the mathlib cache.
2. Restore the first failing integration modules. The last `ChartWalshBranch` attempt reported a parser error at the binder named `matches`. The import refactors and the physical cut coordinate checker also need the targeted replay described in the build handoff. [Walsh branch](../Levine/ChartWalshBranch.lean) · [Cut coordinates](../Levine/PhysicalCutMaskCoordinates.lean)
3. Resume independent certificate work from the lane records below. Each gives a next build target and distinguishes successful Lean checks from generator output. At pause the global limit on the 16 GiB Mac was three concurrent Lean processes, including the serial book worker. Loading many independent instances of mathlib had driven swap usage above 29 GiB. No scheduling or remote runners are active as part of this handoff.
4. Assemble a proof of `PhysicalRemainder.Required` and the diagram disposition theorem for every member of `BookPair.Verified.currentDiagrams`. Apply the combined theorem to these two proofs. Export an unconditional theorem of type `gameValue = 7 / 20` from the library. Run the pinned build and inspect the exported theorem's full type and `#print axioms`. The current verified lower bound alone does not establish equality.

## Lane records

- [Books and rank five](BOOKS_AND_RANK5.md)
- [Rank-three prices and orientations](RANK3.md)
- [Rank-three exhaustive graph replay](GRAPH_REPLAY.md)
- [Rank-four signed graphs](RANK4.md)
- [Rank-four through rank-six cut and graph-minor tests](MIDDLE_RANKS.md)
- [Rank-six signed graphs and component gluing](RANK6_SIGNED.md)
- [Rank-seven graph reductions](RANK7.md)

## Walsh pricing

`ChartWalsh`, `ChartWalshOffers`, `ChartWalshTree` and `ChartWalshCache` passed the pinned build. The numeric rank-four, row-3498 pilot passed a separate axiom audit. Its physical graph theorem, the general mask adapter, and the bank assembly are pending. The prefix argument uses the fact that each tail coordinate on the annihilator is a linear function of its four simplex coordinates. A verified table of lower bounds makes a single coefficient lookup sufficient for each restriction at a search leaf.

The discovery archive includes the exact search inputs, 435 integer price vectors, portable C++ source, row lists, and the separate Lean pilot. The refined run identified 254 rank-four, 346 rank-five and 38 rank-six candidate rows beyond the discovery script's frozen exclusion set. These three counts overlap other lanes. Start by building `Levine.ChartWalshBranch`, `Levine.ChartEdgeColumns`, `Levine.ChartWalshPrice`, `Levine.ChartWalshBank`, and `Levine.ChartWalshData.Row4_3498` in dependency order. Recheck row 3498 before emitting bulk receipts. [Discovery archive](walsh-discovery.zip)

## Time estimates at pause

At pause, 175 of the upper theorem's 1,940 local dependencies had Lake traces and compiled files at least as new as their own sources. Among 148 timed modules, the median took 7.1 seconds, the 90th percentile 42.7 seconds, and the slowest 439 seconds. The preliminary baseline replay estimate was 8–24 hours. The 43 regenerated book ledgers alone contain 1,024,129 numerical tickets, with a preliminary estimate of six serial hours. These estimates exclude unfinished proof engineering and depend on available memory. The full graph classification remains the largest uncertainty.
