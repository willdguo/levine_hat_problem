# The directional upper-bound calculation at $201/320$

Consider the finite, antipodally noncolliding game. Let $S=16\Pr(\mathrm{win})-5$ and let $M$ be the maximum physical coefficient in one fixed direction. Assume $M\ge114/125$ and $S>201/320$. As $201/320>313/500>5/8$, the crossed-plane and sparse theorems from the November 19 main-branch checkpoint place all high pairs in a containing exterior of relative density $p_*>1/2$. The signed far-wing theorem applies for $M\ge118/125$ and implies
$$
 M\ge19/20\quad\Longrightarrow\quad S\le\frac58+\frac{1-M}{16}\le\frac{201}{320}.
$$
It remains to exclude the hypothesis in $114/125\le M\le19/20$.

The original far-wing archive covers $[0.912,0.944]\times[1/2,1]$ by 276 closed cells. Reuse the twelve density intervals at its right endpoint on each of three successive slabs ending at $0.9456,0.9478,0.95$. The resulting union of 312 cells is checked by sorting all coefficient endpoints and covering the full closed density interval between each consecutive pair.

Let $m$ denote a cell's lower coefficient endpoint and $t=201/320$. The one-sided thinning lemma in `../../wings/SPARSE_TRANSFER.md` bounds $S$ by $313/500+(p_*-1/2)/4$. Thus $p_*\le1017/2000$ is excluded. The paid physical high-mass theorem bounds $2S$ by $1-m/2+5/8+(1-p_*)/2$, excluding $p_*\ge17/4-m-4t$. On a slab wholly contained in either $[114/125,139/150]$ or $[118/125,1]$ we also use $S\le27/32-(m+p_*)/8$, as proved in `../PAID_REFUND.md`. This follows by inserting the paid upper on the exterior mean into the local quarter-refund inequality of main. It excludes $p_*\ge27/4-m-8t$. All exclusions are weak at their boundary. Every cell is therefore either settled analytically or left with one closed density subinterval.

For each surviving rectangle, rebuild the native conditional moment system at its actual endpoints and with signed-score premise $t$. Modes 25 and 36 and their physical support checks are the ones archived by main commit `51b697fce5d26401c8dc0ab347434a75cc94a484`. All geometry remains inside their parameter domains. Each candidate dual is evaluated against this newly built system. This applies equally to vectors inherited from main, from the $1571/2500$ proof, and from a parent rectangle.

Where an original native comparison fails, the augmented system adds the paid high-deficit and marked-component inequalities described in `PLAN.md` and `../../matched/CONDITIONAL_CUTS.md` in their specified modes. Ten additional global rows constrain the probabilities of all-high and all-low affine squares, and the associated marked deficit moments. The compression argument and exact recursions for these probabilities are in `../../dual_search/LEX_COUNTS.md`; they apply to the global sampler. No additive-count inequality here is imposed conditionally within a kernel bin.

If a parent is bisected, its children are closed and their union equals the entire parent. On each accepted leaf, discovery supplies nonnegative inequality multipliers and unrestricted linking multipliers. The unmodified exact checker computes an upper after charging all dual residuals against the original variable bounds. Acceptance requires that rational upper to be at most $201/320$. Solver objectives and failed comparisons give no payoff conclusion. The terminal checker rebuilds every accepted leaf, checks the entire split tree and the complements of the clipped density intervals, and rechecks the high-coefficient analytic endpoint. The complete finite-direction statement follows only upon a successful terminal replay in `verified.json`.

## Coefficient domains for a subsequent target

The present numerical cover stops exactly at $M=19/20=0.95$. In particular, the wide signed support data used by the native modes 25 and 36 inherit the endpoint $19/20$ from `experiments/r26_signed_anchor_four.py`. A future proof with a smaller signed target cannot enlarge those modes beyond that endpoint without new support inequalities and checks.

For a future target $t=0.628=157/250$, the signed far-wing theorem alone begins at $1-16(t-5/8)=0.952$. The intervening interval $[0.95,0.952]$ is contained in a different domain: `experiments/r27_dense_highwing.py` validates the physical input used by mode 19 from $19/20$ to $239/250=0.956$. The branch `refine==19` in `r26_refined_dense.prepare` builds that separate conditional system, and `latex/r27-highwing-price.tex` states the associated original physical comparison. Computing new duals at $0.628$ with that mode is a candidate route only. No bound at $0.628$ is claimed here. At the still lower target $251/400$, the simple analytic tail begins at $0.96$; the mode-19 interval alone does not reach this endpoint.

## Completed replay

At $t=201/320$, the exhaustive one-worker verification exited successfully. Of the 312 roots, 212 were covered analytically, 46 used previously stored dual vectors freshly evaluated at the target, and the remaining 54 roots were covered by 74 exact numerical leaves. The largest of all 120 numerical bounds was $44200360290221/70368744177664<201/320$. Thus a finite noncolliding pair with a maximum physical coefficient at least $114/125$ in either direction has $S\le201/320$. Reproduce with `python3 -B replay.py /path/to/verified/profiles.pkl --fresh`.
