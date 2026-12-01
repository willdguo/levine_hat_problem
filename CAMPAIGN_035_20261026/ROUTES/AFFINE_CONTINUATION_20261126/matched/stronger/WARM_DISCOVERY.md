# Reusing simplex bases for neighboring native full solves

The optional driver wraps the immutable raw-grid search. For example, use a cache in the temporary work area:

```sh
python3 -B -u warm_discovery.py search --work /private/tmp/levine-wings-20261126 --full-lp --warm-cache /private/tmp/levine-mode40-bases.json.gz --key KEY
```

All regular raw-grid search flags are forwarded. The default uses full local blocks. Add `--warm-prune` for exact local pruning. Keep the same cache object or file for a series of neighboring boxes. The existing search still decides whether a full solve is needed. Only this discovery step changes.

The archive constructs its original inequality and equality arrays and packs the returned row multipliers exactly as before. The LP is solved by the far team's pinned `far/upper_delegated/warm_lp.py` using the HiGHS 1.8.0 binding shipped with SciPy 1.15.2. Primary and elastic bases are cached independently. Row statuses refer to the original global, group-local, coupled and equality indices. New rows start with basic slacks. All previous nonbasic slacks must be matched, the variable family and HiGHS version must agree, and the ordered signed support of their donor basic-column submatrix must match. HiGHS validates the trial basis on the new coefficients. A layout mismatch triggers a cold solve. The native SciPy frontend remains available when the private backend cannot solve the proposed LP. Different numerical proposals can produce different integer residual bounds.

For direct use, create `cache=WarmDiscovery()` and call `cache.discover(system,chart=stable_family_id)`, or use `with cache.installed(base,chart=stable_family_id)`. The returned integer certificate is always priced on the original unpruned system. With optional pruning, donor-active local rows are retained and all original row indices restored before the final check. The output reports warm/cold status, simplex iterations, row counts and the exact upper bound.

Tiny tests on the actual installed runtime verified primary and elastic bases, an adjacent box with an added local row, cold rejection of an unrelated chart, and a persisted cache round trip. The exact bounds agreed with the ordinary native checker. This wrapper has not been benchmarked on a production rectangle.
