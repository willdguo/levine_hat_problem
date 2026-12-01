# The mode-19 endpoint at signed score $157/250$

**Directional statement.** Let a finite antipodally noncolliding strategy pair have a maximum physical coefficient $M\ge19/20$ on one side. Then $S=16P-5\le157/250$, so $P\le1407/4000$. This endpoint proof covers arbitrary opposing strategies in the finite-game reduction. The other coefficient ranges are separate.

Suppose $S>t=157/250$. The crossed-plane lemma and strengthened sparse comparison of main commit `51b697fce5d26401c8dc0ab347434a75cc94a484` apply since $J\ge S>5/8$ and $313/500<t$. They give a containing exterior of relative high density $p>1/2$. The signed far-wing theorem in `latex/r28-signed-farwing.tex` gives $S\le5/8+(1-M)/16$ on $M\ge118/125$. At $M\ge119/125$ this is at most $157/250$, including equality.

It remains to cover $m=19/20\le M\le n=119/125$. The ordinary published paid high-mass bound on this domain gives $S\le17/16-(m+p)/4$. It excludes $p\ge197/250$, with equality included. Below this cutoff use the original mode-19 conditional matrices with the same premise $S>157/250$. Their coefficient domain is independently established in `experiments/r27_dense_highwing.py` on $[19/20,239/250]$, containing the full present interval. This routine verifies ten signed physical marks and 902 four-high orbits, the latter at clipped cap $63/100$. The `refine==19` branch of `r26_refined_dense.prepare` builds the two-group kernel-bin system from exactly these data. Lower-range signed support banks are never extended.

**One additional row.** Use $d=1-M/2$, $u=1/2+M/4$, and $t_M=M-d$. For each fixed inner restriction $h$ the three-position signed kernel mean is $K(h)=d-R/3$. Write $T'$ for the exterior four-position mean. The sums of low and high signed deficits are $L,A$, so $T'=d+kt_M/4-(L+A)/4$. The common exterior mean is $\mu_s$. Conditional on $h$, each of the four formal exterior positions is uniform, counting repetitions. Therefore $\mathbb E_bT'=\mu_s$, and $\mathbb E_b L=\mathbb E L$, $\mathbb E_b A=\mathbb E A$, and $\mathbb E_b k=4p$.

The local quarter-refund support from `r28-signed-farwing.tex` states
$$
 K(h)+\tfrac12\min(T'-L/4,u)-d/2\le5/8
$$
for every extension in this coefficient range. Put $\ell=\mathbb E L/4$. The high-only ceiling gives $u\ge\mu_s+\ell$ because $J>5/8$ and $M>1/\sqrt2$. For this fixed $h$ at least one extension realizes $T'-L/4\ge\mu_s-\ell$, by its conditional expectation. Both arguments of the displayed minimum are then at least $\mu_s-\ell$. Consequently
$$
 K(h)+\tfrac12(\mu_s-\ell)-d/2\le5/8
$$
for every inner restriction.

For a native group $g$ determined by $h$, denote its unnormalized count masses by $P_{gk}$ and its count-wise sums by $R_{gk},L_{gk},A_{gk}$. Integrating the last inequality over the group, inserting the preceding expressions for $K(h)$ and $T'$, and using $4p\Pr(g)=\sum kP_{gk}$ gives the certified row
$$
 \sum_{k=0}^4 \min_{x\in\{m,n\}}
   \big[8(1-x/2)-5+k(3x/2-1)\big]P_{gk}
 \ \le\ \sum_{k=0}^4 \big[\tfrac83R_{gk}+2L_{gk}+A_{gk}\big].
$$
The coefficient before minimizing is affine in $M$. Multiplying its minimum by nonnegative mass weakens the inequality. Zero-mass groups have zero on both sides.

**Exact cover.** Append only this one row to each native group using the checkpoint's outward integer rounding. The nine numerical leaves all use the whole coefficient interval, share mode 19 and kernel-bin width $1/250$, and have the consecutive closed density endpoints
$$
 1/2,\ 127/250,\ 27/50,\ 29/50,\ 31/50,\ 33/50,\ 7/10,\ 37/50,\ 97/125,\ 197/250 .
$$
Each stored dual is evaluated against the newly reconstructed system at $t$ using `r26_conditional_verify.certify`, with unlimited precision integer fallback and exact physical-variable residual bounds. The largest of these nine conditional bounds is $88361417613199/140737488355328<157/250$. Together with the analytic density strip and coefficient tail this excludes $S>t$ on the entire claimed domain. No thinning or newly established matched-mask lemma is used, and no score upper from the preliminary native-only failures is assumed.

The two-file proof-only release is `endpoint_bands.zip`. Run `python3 -m zipfile -e endpoint_bands.zip unpacked`, then `python3 -B unpacked/endpoint_bands/verify.py --repo /path/to/levine_hat_problem`. It extracts the pinned main checkpoint, checks all 357 source files, regenerates the native physical profiles, replays the specific mode-19 support bounds, and checks the nine numerical leaves and both analytic comparisons. The same verifier exports `verify(experiments, profiles)` for a combined proof. `manifest.json` records the input identities and package hashes. `fresh.json` records the independent clean-source run on its successful completion.
