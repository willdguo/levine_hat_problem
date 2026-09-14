# R-WALSH wave 19 exact one-plane catalog probe plan v1

## Domain and purpose

The run will rebuild the five template orbits and all 3,920 sharp local relations from the
authenticated constructive catalog, rebuild all 20,160 elements of `GL(4,2)`, fix normal `1`,
and compute the complete orbit quotient under the exact normal stabilizer together with affine
endpoint reversals.  For every resulting canonical local relation it will form the equality
closure and permanent-conflict graph on all thirty endpoint tokens, leaving all sixteen
off-plane tokens explicit.  It will also evaluate, by exhaustive integer enumeration of all
active class-bit states and all sixteen Walsh rows, the selected-plane partial-loss numerator.

This is a positive structural probe only.  It does not enumerate terminal global relations and
does not search for a counterexample.

## Exact work bounds

- Local catalog candidates: at most `5 * 128 * 168 = 107,520` oriented/labeled template images.
- Global linear maps: exactly 20,160 expected, constructed from at most `15^4 = 50,625` ordered
  nonzero column tuples with exact rank tests.
- Fixed-normal maps: at most 20,160; affine reversals per map: exactly 32 loop iterations.
- Catalog-orbit image constructions: at most `3,920 * 20,160 * 32`; orbit deletion makes the
  actual number much smaller, but this expression is the hard logical upper bound.
- Loss evaluation: at most 3,920 relations, at most 30 active colors, at most `2^30` states in the
  generic bound; the run hard-rejects any selected local relation using more than 8 blocks, so the
  operational bound is `3,920 * 2^8 * 16 * 7 = 112,394,240` edge-row contributions.
- Arithmetic: exact unsigned integers only; no floating point.

## Runtime, memory, disk, and I/O

- Internal timeout: 300 seconds; independent outer timeout: 330 seconds.
- Declared memory cap: 1 GiB; the catalog, maps, orbit sets, and fixed arrays are below 64 MiB.
- File-size cap for each generated text artifact: 16 MiB; binary cap: 64 MiB.
- Standard input is closed.  The executable reads no data files at runtime; its sole compile-time
  dependency is the authenticated same-route source chain rooted at
  `wave7_four_sharp_skeleton_v1.cpp`.
- Named outputs: `wave19_catalog_probe_v1.out`, `.log`, and `.cert`; build and transport records
  use new versioned basenames.  Any invariant failure exits nonzero before a complete certificate.

