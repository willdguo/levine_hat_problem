# R-WALSH wave 19 target-uniform one-plane edge cover plan v1

## Exact domain

The run reconstructs the complete 3,920-member sharp catalog and the five canonical fixed-normal
orbits.  For each orbit representative it forms the one-plane skeleton with its `r` mutually
conflicting selected-plane blocks first (`r` is 4, 5, or 6), followed by the eight ordered
off-plane complement pairs.  It exhaustively traverses every proper restricted-growth coloring
of those eight pairs.  At a boundary with `u` existing colors, one pair has exactly

`u(u-1)` continuations using no new color, `2u` using one new color, and `1` using two new colors.

The run applies only the exact completion-monotone predicate
`16*L_u >= 9*2^u`.  A safe prefix is charged to every feasible final class count by the same
three-term recurrence.  A terminal failing the predicate is retained as a residual and classified
exactly by its complete sharp-normal set.  This is a positive finite cover, not an overarching
counterexample search.

## Arithmetic and hard work caps

- Five canonical skeletons; eight ordered off-plane edges each.
- Unrestricted logical branching is bounded by 484 children per edge and depth 8.  Operational
  hard caps are 20,000,000,000 edge-boundary nodes, 20,000,000,000,000 complement-pair lookups,
  and 20,000,000,000,000 pattern copy/update operations.  A cap hit exits nonzero and proves
  nothing.
- Geometry table: exactly `3^15 = 14,348,907` ternary words and 16 rows each, hence exactly
  229,582,512 row checks.
- Active colors are at most 22; complement representatives are at most `2^21`.
- Relation counts use unsigned 128-bit integers; loss and threshold comparisons use exact
  64-bit integers.  No floating point and no sampling occur.

## Runtime, memory, disk, and I/O

- Internal timeout: 900 seconds; independent outer timeout: 990 seconds.
- Declared memory cap: 2 GiB.  The two geometry byte arrays use under 32 MiB, the largest pattern
  array uses under 16 MiB, and all remaining structures are lower order.
- File-size cap: 256 MiB per generated artifact.  Expected text output is under 1 MiB.
- Standard input is closed.  Runtime reads no data files; the catalog is constructively rebuilt
  from the authenticated source chain rooted at `wave7_four_sharp_skeleton_v1.cpp`.
- All source, build, run, output, log, certificate, and residual-witness basenames are versioned.
  Exact EOF is vacuous for the constructive catalog and is recorded as such.

