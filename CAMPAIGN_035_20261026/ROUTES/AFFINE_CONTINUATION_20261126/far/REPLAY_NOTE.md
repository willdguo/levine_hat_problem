# Far-wing certificate replay

For a noncolliding finite pair let \(S=16\Pr(\mathrm{win})-5\). Let \(M\) be the maximum physical coefficient for the chosen stack, and put \(t=62849999/100000000\). The November 23 run verified \(S\le t\) throughout \(114/125\le M\le1\). This is a directional claim conditional on the definitions and local support theorems in the pinned affine manuscript. No other coefficient range follows from this run.

## Proof

If \(S>t\), the sparse theorem at signed score \(313/500<t\) supplies an exterior affine hyperplane containing all the highs, with relative density \(p>1/2\). This includes the reduction to a sum-free high set, as \(S>5/8\). Use the exact native conditional comparison, with both its score premise and limit set to \(t\).

On \([0.912,0.944]\times[1/2,1]\) the original 276 closed rectangles pass, including their geometric cover. Their greatest certified rational upper score is \(44226702803401/70368744177664<t\). On \([0.942,0.9441]\times [1/2,13/16]\) reuse the five certificate records originally covering \([0.942,0.944]\) with consecutive density endpoints \(1/2,9/16,5/8,11/16,3/4,13/16\). The replay rebuilds each inequality system on the extended closed interval; the largest dual upper bound is \(88402828088525/140737488355328<t\).

For \(M\ge0.942\) and \(p\ge13/16\), the physical high-mass inequality gives \(2S\le(2-p)(1-M/2)+5/8\le 20051/16000\), a contradiction. The replay checks a slightly stronger estimate from the paid high-mass inequality using the nonnegativity of the minimum kernel deficit. For \(M\ge0.9441\), the far-wing inequality gives \(S\le 5/8+(1-M)/16\le100559/160000<t\). These four cases cover the claimed interval including every endpoint. The native residuals alone do not improve an unrestricted bound without coverage in the other coefficient ranges.

## Source and replay

Use Git commit `51b697fce5d26401c8dc0ab347434a75cc94a484`, checkpoint `research_checkpoints/levine_v2/affine_20261119`, Git subtree object `f3bc1b5097c05e349e95dde771cf9cb6273a4910`. The full transitive source and certificate pins are the checkpoint's 357-entry `SHA256SUMS.json`; all 357 entries were verified on November 26. From this directory use `python3 far_replay.py /path/to/checkpoint/sources_by_packet/Levine_affine_upper_bound_v1/experiments 8`. The two copied November 23 files are byte-identical to the original completed run and their SHA-256 hashes appear in `SHA256SUMS`. The recorded command exited zero. The preserved Python script checks the changed premise, all duals, and the two analytic comparisons. It uses the checkpoint's integer/rational verification code with NumPy and Python assertions enabled.

Relevant sources within the pinned packet:

| Object | SHA-256 |
|---|---|
| experiments/r28_signed_dense_wing.json.gz | 41a68f130c13673ac488775e3afd2867871bbdea47b3f72309facddcce576386 |
| latex/r32-unrestricted.tex | 9c79cab3686956b288f50c86e771414a1f84c65daf518727a1a5cd423a077d49 |
| latex/r28-signed-farwing.tex | 2d88ccb7b5f83a46115aca022ec76024c8701c62d90eb4e9ff0101e6e1e3468f |
| latex/r28-maximum-line.tex | 534c6c7b77b4dbcd186403de19d8165633ad66069c9f4a4007f3eb28c3f5c2f5 |
