# Central-band bridge at signed score 62839999/100000000

This independent check tests the closed band $17/20\le M\le173/200$, $1/2\le p\le1$, at signed-score premise and limit $t=62839999/100000000$. It keeps all 921 selected second-milestone leaves, their exact geometries and their candidate duals unchanged. The source packet was proved at $1571/2500$, which exceeds this test threshold by $10^{-8}$. The former upper bounds serve as provenance only.

Run from this directory with Python assertions enabled.

```sh
python3 -B verify.py --work /path/to/levine-wings-20261126 --fresh
```

The shared work directory must contain the pinned native experiments under `tree/research_checkpoints/levine_v2/affine_20261119/sources_by_packet/Levine_affine_upper_bound_v1/experiments/` and the verified numerical profile tuple `profiles.pkl`. The checker compares every source blob with the Git tree at `51b697fce5d26401c8dc0ab347434a75cc94a484`, checks the profile SHA-256 and the component manifest, and runs serially with single-threaded numerical libraries. It rebuilds each native and supplementary moment system using the new premise. For the 398 paid cells it computes the analytic bound directly. At every numerical cell it applies the pinned integer candidate multipliers to the entire closed rectangle, as in the portable milestone verifier. In this band $M\ge17/20>1/\sqrt 2$; under $S>t$ one has $J\ge S>5/8$, as required by the high-only bound. The crossed-plane and sparse estimates place the highs in a containing exterior with $p>1/2$, since $313/500<t$. The closed cover also contains $p=1/2$.

One numbered receipt per selected leaf records the donor upper, binding target identity, new rational upper, and pass status. The preliminary state is partial until `summary.json` records all 921 decisions. Use `--fresh` to reconstruct every matrix and reprice all leaves; without that option interrupted work resumes from validated receipts. The summary requires the closed union and every individual pass before calling the band complete. The selected five physical/row families and their hypotheses are proven in the second-milestone manuscript and cited checkpoint. A smaller residual under the new premise alone does not establish the correspondingly smaller game bound.

## Portable release

After a successful changed-premise run, `python3 -B build_portable.py` materializes `central_bands/`. It verifies the donor manifest, the completed changed-premise summary and the hash of all 921 ordered receipts. It copies the four supplementary row builders unmodified and reuses the sparse integer dual vectors byte-for-byte after JSON decoding. Only the signed target and leaf ceilings in the certificate are updated. The release exports `verify(experiments, profiles)`, where the five native profile arrays are rebuilt by the global launcher. Every dependency beyond the pinned experiments and supplied profiles is then local to `central_bands/`. The release is not written on a partial run.
