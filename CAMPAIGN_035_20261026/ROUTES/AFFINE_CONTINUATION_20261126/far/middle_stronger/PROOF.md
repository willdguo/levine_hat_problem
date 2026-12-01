# Exact comparison at signed score 1571/2500

The 182 closed rectangles in the original `r29_signed_middle_wing.json.gz` partition \([89/100,114/125]\times[1/2,1]\). The runner checks the original geometric cover, Git source tree, certificate digest and physical-profile digest. Every subsequent calculation assumes \(S>t=1571/2500>5/8\). The unrestricted sparse estimate rules out both a sparse high set and a high set without a containing exterior. On a containing exterior of relative high density \(p\), the analytic thinning inequality is \(S\le313/500+(p-1/2)/4\), justified in the sibling wings/SPARSE_TRANSFER.md. The paid high-mass inequality in the pinned affine manuscript gives \(S\le17/16-(M+p)/4\) under this premise. Thus for a rectangle \([m,n]\times[p_0,q_0]\) the two uniform estimates are evaluated at \(q_0\) and \((m,p_0)\), respectively.

On all remaining leaves, form the original native matrix at the **new** premise and on the recorded closed endpoints. Price it first with its original integer multipliers. A split at the midpoint in density covers the full parent including the common endpoint. The roots and all unaccepted leaves, including unsuccessful comparisons, are persisted in receipts.jsonl. Only a receipt whose exact bound is at most the tested premise counts as a proof for its leaf.

An optional stronger LP adds one local row to every group. Write \(A_k\) for the integrated signed high deficit and \(P_k\) the probability of \(k\) high positions in the four exterior points of a translate. For each fixed kernel restriction, the four points individually have the uniform exterior law. Thus the conditional expected high deficit is four times its normalized exterior mean. Since the signed high integral is at most its raw integral \(B\), the paid high inequality \(B+(1-p)(1-M)/2\le5/8\) gives the valid local comparison
\[
 \sum_{k=0}^4 [kM+(4-k)(1-M)/2-5/2]P_k\le\sum_{k=0}^4 A_k.
\]
Minimizing each coefficient at the endpoints of the coefficient interval and rounding it down on the native grid preserves the inequality. Discovery uses a floating-point LP, while a new dual is accepted only by the same exact rational verifier. No LP output whose exact dual fails the bound counts as a proof.

For narrower coefficient slabs the verifier rebuilds the original physical profiles at the new integer-grid endpoints, including bin boundaries and structural data. It appends the valid global inequality
\[
 S-\sum_{k=0}^4 kP_k/16\le 501/1000.
\]
Here \(P_k\) are the global count masses and \(\sum kP_k=4p\); this is exactly the thinning inequality stated above. Multipliers discovered from fixed or optimized linking prices are always re-evaluated on the full resulting matrix. Public code to discover multipliers is auxiliary: the stored integer multipliers plus the exact verifier determine validity.

Some fine leaves also use the matched inequalities in `../../matched/CONDITIONAL_CUTS.md` and `../../matched/matched_rows.py` (paths from this directory). The receipt tag `matched-optimized` identifies precisely these leaves; all remaining leaves use only the paid high and thinning rows above or the archived native system. The corresponding model adds constraints for the density of actually matched exterior pairs, structural counts on four-point exterior translates, and the paid budget on the matched low surplus, as derived in that note.
