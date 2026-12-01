# Verified central coefficient comparison

For a finite noncolliding strategy pair, take a maximum physical anchor in either direction and write $M$ for its coefficient. Then
$$
 17/20\le M\le173/200\quad\Longrightarrow\quad
 S\le\frac{62839999}{100000000},
 \qquad
 P\le\frac{562839999}{1600000000}=0.351774999375 .
$$
Here $S=16P-5$. The result is directional; an unrestricted upper bound also requires the other coefficient ranges.

**Proof.** Put $t=62839999/100000000$ and suppose $S>t$. Exchange the independent stacks if needed so the indicated anchor is on the row side. The crossed-plane lemma applies since $J\ge S>5/8$. The strengthened sparse estimate $313/500<t$ gives a containing exterior of relative high density $p>1/2$. The high-only local bounds used by the native conditional moment system apply on this entire coefficient range, since $M\ge17/20>1/\sqrt2$. These are the corresponding results in the November 19 checkpoint at Git commit `51b697fce5d26401c8dc0ab347434a75cc94a484`.

Keep exactly the 921 closed leaves selected for the second-milestone central proof. The 398 paid leaves use $\max(5/8,17/16-(m+p_0)/4)$, where $m,p_0$ are their lower endpoints. On every remaining rectangle reconstruct the native moment system with premise $S>t$ and with the actual rectangle endpoints. Depending on the witness, the stored constraints are native only or additionally include the matched-subset rows, kernel and lexicographic count rows, and raw-rooted rows in the combination specified by that leaf. The 338 archived, 150 matched, 11 kernel and 24 raw-grid duals have their original integer multipliers. The integer and rational residual checker recomputes their bounds in the systems at the new premise.

All 921 bounds are at most $t$. Their coefficient–density rectangles cover $[17/20,173/200]\times[1/2,1]$, including the outer endpoints. The largest certified upper is
$$
 \frac{88439434385793}{140737488355328}
 =0.628399976575572\ldots
$$
on coefficient interval $[8500,8512]/10000$ and density interval $[51/64,205/256]$ (leaf 44). Its exact margin below $t$ is $738015715487/54975581388800000000$. This contradicts $S>t$ throughout the band. The bound on $P$ follows from the score identity. No stricter directional conclusion is inferred by substituting this conditional leaf maximum for the premise.

The exact results are in `summary.json` and the 921 indexed receipts. The portable component in `central_bands/` contains the frozen witness geometry, updated bounds, unchanged duals, the four row builders, and a fresh-replay entry point. No external search or optimizer is needed. [Reproduction](README.md) · [Further candidate from separate live evidence](NEXT_TARGET.md)
