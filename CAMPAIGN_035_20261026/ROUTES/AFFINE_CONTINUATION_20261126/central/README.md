# Central affine comparison at signed score 62849999/100000000

The claim in this directory concerns the dense exterior comparison at physical maximum \(17/20\le M\le 173/200\), relative high density \(1/2<p\le1\), and signed target \(t=62849999/100000000\). It uses the finite-game reduction and the physical paid high-mass inequality of main commit `51b697fce5d26401c8dc0ab347434a75cc94a484`. The case \(M=17/20\) is also covered by the lower-wing proposition. The rest of the game space requires the separate reductions in the parent run.

From the repository root, run

```sh
python3 -B CAMPAIGN_035_20261026/ROUTES/AFFINE_CONTINUATION_20261126/central/verify.py
```

The exact native checker uses the same candidate duals with `premise=limit=t`. The driver extracts a fresh copy of the pinned checkpoint, verifies its SHA-256 manifest, checks the signed-archive digest, and checks the union of closed rectangles. Of the 854 rectangles intersecting the interval with nonempty interior, exactly 399 have
\[
\frac{1-m/2+5/8+(1-p_0)/2}{2}\le t,
\]
where \(m,p_0\) are the lower endpoints. Under \(S>t>5/8\), the published paid high-mass estimate and the nonnegativity of the kernel deficit give this upper bound throughout each such rectangle. The other 455 original rectangles are replayed over their full closed domains. They have 22 distinct pairs of coefficient endpoints, which determine the worker assignments. The driver covers density \(p=1/2\) in its geometry as well.

Each completed slab gets an atomic JSON receipt naming every rectangle, both updated score parameters, the maximum exact native bound, and SHA-256 digests for the archive, generator and source manifest. A restart checks each receipt against the current driver, source, expected keys, and target. The receipt stores a completed native run. Checking a receipt on restart does not repeat that run. A fresh run can be made from another copy of this directory containing only the driver. A successful terminal run writes `summary.json` after rereading all 22 receipts. Until that file appears, the directory records a partial computation.

## Run history

- 2026-11-26. The previous session handle was gone. Its preserved log records 52 passed rectangles in nine slabs. The original log and inherited pickle do not carry durable source and input-list identities. The new run accepts zero prior receipts, rebuilds all numerical profiles from the pinned source, and preserves the old log as a cross-check.
- 2026-11-26. The first launch failed before computation because Git interpreted the archive path relative to the nested evidence directory. The driver now resolves the repository root before extracting. The second launch began the full checks. Progress and completion have timestamped records in `progress.log`.
- 2026-11-26 20:30:11 UTC. All 455 native rectangles in 22 slabs passed. The largest numerical upper was $2764171521417/4398046511104$ on the slab with endpoints 8562 and 8575 in units of $10^{-4}$. Its signed margin below the target is $260481015191/1717986918400000000$. The 399 analytic rectangles have an upper bound of at most the target. The complete result applies on the closed central coefficient interval under the dense exterior hypotheses stated above.
- An additional check recomputed each receipt SHA-256, verified the disjointness of the native and paid key lists, and checked the rational maximum. All nine prior, informally logged slab counts and maxima, covering 52 cells, agree exactly with their new native replays. The SHA-256 of the completed summary is `559811c23855b6aaa8db44f65c45bca8ec2d247a971f3465361eb6755c3638e5`.
