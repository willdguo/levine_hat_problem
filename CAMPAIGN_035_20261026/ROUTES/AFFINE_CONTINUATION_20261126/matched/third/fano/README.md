# Optional Fano branch comparisons for central levels 40 and 41

This adapter is for a single actual subrectangle of an archived central box. No branch bank, dual, or numerical bound has been produced by this implementation task.

From this directory use the same key, parameter bounds, target and subdivision arguments on all three commands:

```sh
python3 -B central_fano.py bank   --work /private/tmp/levine-wings-20261126 --key KEY
python3 -B central_fano.py solve  --work /private/tmp/levine-wings-20261126 --key KEY
python3 -B central_fano.py replay --work /private/tmp/levine-wings-20261126 --key KEY --require-cover
```

The optional `--m-bounds L R` uses the native \(10^{-4}\) coefficient grid; `--p-bounds P Q` uses exact rational densities. The selected box must lie inside the specified key and \([.85,.865]\times[1/2,1]\). The actual regime is a containing exterior with numerical high density strictly greater than one half; the geometry may include one half as a closed endpoint for the separate dense/sparse assembly. The default signed target is \(201/320\). Higher or lower targets in the supported range \([5/8,1]\) have independent bank identities. The archive key's original mode and kernel bin width are used without substitution. The native system contains the matched, deficit-kernel including complement, lexicographic and raw-rooted rows of `../../third/check.py`.

## Physical column checks

The frozen constructor maps **both** levels 40 and 41 through mode 36 to intrinsic charged pair graph 30. Their superhigh thresholds differ. The pair graph stores its shape masses, ten tagged/unsigned totals and one failed-square coordinate before the later five component and eleven superhigh coordinates. The adapter checks all three mode metadata and computes the graph layout on the intrinsic prefix \(w-16\). In every full-width group, and for each \(k=2,3,4\), it checks both signs of \(\sum_{h}P_{k,h}=P_k\), the row \(2X^{\rm stored}_k\le A_k\), and the missing-edge load row charging the tagged totals with factors 60 and 30. The shape feature check also verifies that present and absent pairs sum to \(\binom{k}{2}\). Every check requires zeros in all sixteen trailing columns. Only the 27 conditioned pair inequalities from the pinned graph builder are right-padded and appended. All original full-width rows, all auxiliary columns, cross-group rows, tags and link equations are retained. The temporary prefix used to obtain the 27 additional rows never enters a certificate.

## Branch scope and replay

Under the premise \(S>t\ge5/8\), the checkpoint's unique-line lemma gives a maximal two-high signed line with marked type 17. The central band satisfies \(M\ge3/4\), \(2M^2\ge1\), and the high-only premise. The marked-hyperplanes lemma bounds its deficit \(\mathcal A\) by the minimum of \(2+M-4t\) and \(3M-2+(2-M-2t)/(p/2)\). The checked `maximum_deficit` formula rounds the upper bound up after enclosing the physical rectangle on its own coefficient and density grids. The mark sampler density on the entire group is \(p/2\). The decoder is rebuilt as `r29_flat_fixed_difference.Profiles(source=r27_sparse_marked_line.Profiles())`. The same type-17 price tables, high-deficit lower bound, rooted Fano comparisons and one-same-line overlap elimination are used as in the pinned pilot; no external fixed-profile pickle is accepted.

Each closed interval \([a,b]\) for \(D\mathcal A\) contains a cover of all possible \(DU\), from its rounded-down lower limit to \(b\). If the lower limit exceeds \(b\), that entire \(\mathcal A\)-interval is excluded by the marked-line inequalities. Repeated subdivision endpoints are collapsed and a possible singleton is retained. A negative total upper bound excludes the whole branch before LP pricing. The fixed-line bounds are minimized separately over each actual \((\mathcal A,U)\) box. Projected rows from different branches are never combined. The global projection and its formal-multiplicity proof are in the pinned `dual_search/fano/PROJECTION.md`.

The bank stores exact rational global inequalities for each branch. Optional `bank --weights FILE` takes a map from branch label to Farkas witnesses in the pilot oracle's nonnegative integer weight format. To construct weights for a later bank, use the pinned `oracle.inputs/separate` interface on the corresponding branch. The bank builder reconstructs `oracle.exact` before admitting any such cut. All local graph rows are reconstructed directly for the correct lower bound \(a/D\). The three stages check Git experiment identities and helper hashes; proof replay regenerates every fixed-line cut and subdivision and compares the complete bank before calling the original `r26_conditional_verify.certify` on each saved integer dual. \(S\le t\) on this rectangle follows only when **every** nonexcluded branch passes. A finite miss supplies at most the weaker bound \(S\le\max(t,\max_{\text{branches}}u)\).

Small fixtures checked both native levels, exact equality of the padded additions with the intrinsic builder, rejection of a normalization contaminated in a trailing column, and the closed subdivision endpoints. A stub price was used for the graph indexing test. No production profile build, graph optimization or solve was run.
