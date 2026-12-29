# The unrestricted upper bound in Lean

[Game and statement](../README.md) · [Mathematical proof](../../paper/README.md) · [Rebuild instructions](handoff/REBUILD.md)

The proof concludes in [`GraphJoin/CIJoin.lean`](GraphJoin/CIJoin.lean#L126-L146). The theorem `graphs` proves the graph classification required by the upper bound. The next two theorems apply it.

```lean
theorem upper : UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_physicalRemainder (graphs)

theorem value : gameValue = 7 / 20 :=
  gameValue_eq_of_unrestrictedUpperBound (upper)
```

The [upper-bound reduction](Levine/UpperGraphCases.lean) takes the classification as a hypothesis. The final theorem `Levine.CI.upper` supplies that proof, so each player’s rule only has to satisfy the measurability condition in [`Game.lean`](Levine/Game.lean#L28-L45).

## Reading the proof

### 1. Reduce infinite stacks to finite games

Fix $n$ and count only wins in which both chosen positions lie among the first $n$ hats. Fix the two tails. Replacing out-of-range choices by a valid position gives a finite game and preserves every win we counted. A uniform finite bound therefore applies after averaging over the tails.

Each rule returns a natural number, so every win is eventually counted. Taking the increasing union gives the bound on infinite stacks. [Finite-to-infinite argument](Levine/Game.lean#L188-L244)

### 2. Express the payoff as a correlation

Encode the colors by $+1$ and $-1$. Both chosen signs have mean zero, so a correlation bound of $2/5$ gives a win probability of at most $(1+2/5)/4=7/20$.

Fix Bob’s rule. Given the stack Alice sees, the score of a position is the expected product of the two chosen signs if she picks that position. By symmetry, her expected best score is half the expected difference between the highest and lowest scores. This lets us study one rule at a time. [Scoring identity and best response](Levine/Finite.lean)

### 3. Classify the graphs

The [averaging argument](../../paper/README.md#how-the-upper-bound-works) fixes seven ordered pairs of hats that realize score differences. Each extension gives eight more pairs. Draw a directed edge for each pair. Using the same vertex whenever the same hat occurs keeps track of which comparisons depend on one another. [Graph construction](Levine/Catalogue.lean) · [Quotient spaces](Levine/Quotient/Archive/Complete.lean) · [Physical graphs](Levine/ArchivePhysical.lean)

The classification leaves four families above the threshold. The links below give the main Lean arguments for each.

| Family | Key step |
| --- | --- |
| [Repeated triangles](Levine/TrianglePhysicalFamily.lean) | Condition on agreement of signs and bound the excess by a fraction of the excess in the original game. |
| [Five hats](Levine/FiveHatThreeGraphs.lean) | Average over groups of sign changes that work for the same rule. |
| [Two hubs](Levine/BookPairCoverage.lean) | Check how two graphs can overlap, then compare their scores with the score at their product. |
| [Seven hats](Levine/SevenProductComplete.lean) | Reduce pairs of exceptional graphs by symmetry and verify the product inequalities. |

The [final averaging argument](Levine/Sharp.lean) bounds the correlation by $2/5$. The [cyclic lower bound](Levine/LowerBridge.lean) is used separately to establish [equality for the game value](Levine/GameValue.lean).

## How Lean checks coverage

After the general reductions, the graph classification requires 3,882 individual cases in dimensions three through six. The [counting theorem](GraphJoin/CIBridge.lean#L23-L24) gives their total.

| Dimension | Cases | Coverage proof |
| ---: | ---: | --- |
| 3 | 419 | [Direct classification](Levine/RankThreeConditionalJoin.lean) |
| 4 | 1,722 | [`Plan.exact4`](GraphJoin/CIPartition.lean#L24) |
| 5 | 1,478 | [`Plan.exact5`](GraphJoin/CIPartition.lean#L71) |
| 6 | 263 | [`Plan.exact6`](GraphJoin/CIPartition.lean#L112) |
| **Total** | **3,882** | [`Levine.CI.graphs`](GraphJoin/CIJoin.lean#L126-L130) |

In dimensions four through six, each case has a fixed position in a bit mask. A [verified index](Levine/OrderedGraphIndex.lean) attaches a proof to each position it marks. Listing the same case twice sets the same bit, so a duplicate cannot make up for a missing case.

Lean checks that the [groups of positions](GraphJoin/CIIndex.lean) are disjoint and that their union equals the [required mask](Levine/GraphOpenMasks.lean). The [bridge theorem](GraphJoin/CIBridge.lean#L13-L21) converts these equalities and the dimension-three proof into `PhysicalRemainder.Required`.

## Rebuild the proof

Use Lean 4.24.0 and the mathlib revision pinned in [`lake-manifest.json`](lake-manifest.json). From this directory, with Elan, Python 3.11 or 3.12 and NumPy 1.26.2 installed, run

```sh
python3 -B handoff/rebuild.py dependencies
python3 -B handoff/rebuild.py build
```

A full build checks 77,455 project modules and can take days on one machine. The [rebuild guide](handoff/REBUILD.md) covers memory, disk space, smaller checks and resuming a build.

The final axiom reports are in `.proof-rebuild/conclusion.log`. The [published verification](https://github.com/willdguo/levine_hat_problem/actions/runs/52407055866) used only `propext`, `Classical.choice` and `Quot.sound` for both final theorems.
