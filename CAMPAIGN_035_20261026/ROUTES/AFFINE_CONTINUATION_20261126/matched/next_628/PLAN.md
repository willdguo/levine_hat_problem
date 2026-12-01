# Central coefficient band at 157/250

The target is \(S\le t=157/250\) for \(17/20\le M\le173/200\), or \(P\le1407/4000\) in this band. Under \(S>t>313/500\), the checkpoint's crossed and sparse alternatives leave a dense affine exterior with actual relative density \(p>1/2\). The full computational domain includes \(p=1/2\).

The 602 closed M05 leaves and all their integer multipliers are seeds. Every matrix and threshold-dependent comparison is rebuilt with \(t=157/250\), including paid, matched and kernel-interval comparisons. A proof receipt stores its exact rational upper computed on the new matrix, or the exact analytic value. An original nonpassing seed supplies no coverage at this stage.

For a closed density interval \([p,q]\) and coefficient lower endpoint \(m\), the thin and paid comparisons give
\[
S\le\max\{5/8,\min(313/500+(q-1/2)/4,17/16-(m+p)/4)\}.
\]
Thus the entire low-density strip \(q\le127/250\) and upper-density strips \(p\ge17/4-m-4t\) are certified analytically. The upper endpoints depend on the coefficient slab. The rest of the domain is checked by the native integer residual formula. The supplemental choices for difficult rectangles are described in STRONGER_ROWS.md.

From this directory, run the original-price scan and a numerical repair pass sequentially.

    python3 -B -u scan.py --work /private/tmp/levine-wings-20261126
    python3 -B -u repair.py --work /private/tmp/levine-wings-20261126 --method window --search full --plan first-plan.json

The two commands share one exclusive lock. The complete original M05 input, profile, source, and supplementary row digests are pinned in inputs.json. All numerical repairs write their separate exact duals under duals/. Success is reported for a coefficient interval only if its closed density fiber is covered. The unrestricted value additionally requires all other coefficient bands.
