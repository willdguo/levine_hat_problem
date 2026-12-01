# Far coefficients at signed target 1571/2500

The finite-game branch has maximum physical coefficient $M\ge114/125$. The target is $S\le1571/2500$, where $S=16\Pr(\mathrm{win})-5$. Every conditional comparison uses $1571/2500$ as its premise as well as its limit.

Suppose $S>1571/2500$. The sparse bound $313/500$ in the November 19 main-branch manuscript and the crossed-plane lemma give a containing exterior of relative high density $p>1/2$. On $M\ge591/625$ the signed far-wing estimate gives $S\le5/8+(1-M)/16\le1571/2500$. It is therefore enough to cover $[114/125,591/625]\times[1/2,1]$ by closed comparisons. The source estimates used here are `latex/r28-maximum-line.tex`, `latex/r28-signed-farwing.tex`, and `latex/r32-unrestricted.tex` of the pinned checkpoint.

For a slab with left coefficient endpoint $m$, the paid high-mass estimate gives $2S\le1-m/2+5/8+(1-p)/2$. This suffices for $p\ge17/4-m-4t$, where $t=1571/2500$. At the other end the one-sided thinning lemma recorded in the sibling wings directory gives $S\le313/500+(p-1/2)/4$, sufficient for $p\le637/1250$. In each archived rectangle only the closed intersection with $[637/1250,17/4-m-4t]$ requires native replay. An unclipped comparison can equally certify its clipped subrectangle.

The scan uses all 276 original far-wing rectangles, and copies only the candidate duals of rectangles meeting the old endpoint to form a new slab from 9440 to 9456 in units of $10^{-4}$. It rebuilds the moment system for the actual closed rectangle and the stated new premise before applying each dual. It verifies the complete original and extended rectangular covers. Native modes 25 and 36 are implemented by the checkpoint's original conditional construction. The source SHA-256 manifest is pinned in `far_model.py`. A profile cache, if provided, must match the digest of the independently reconstructed November 26 archive. Omit the cache argument to rebuild from scratch.

Run the baseline using

```sh
python3 -B scan.py /path/to/verified/profiles.pkl
```

The baseline scans all cells even if some fail and records each exact residual, failure of changed chart indices, or success. A residual above threshold from an old dual is a failure of that dual at this premise, and supplies neither a counterexample nor an upper bound at the requested target. Repairs will be tracked separately. The baseline status is in `progress.log` and `baseline.json` after completion.

## Run history

- November 26. The baseline checked the 288-cell cover. The paid bound resolved 193 entire rectangles. An archived dual, evaluated at the new premise and on the appropriate original or clipped density interval, passed on 82 more. Thirteen comparisons remained. Eight had an exact residual larger than the target, and five copies on the new right-hand slab had a different number of kernel bins.
- The native LP repair obtained a new rational certificate on all thirteen roots, bisecting three in density. `repair_summary.json` records an independent native replay of all sixteen accepted leaves. The largest upper among those sixteen was $88437933064467/140737488355328$. The original failed records survive in `baseline.json` and their linked receipts.
- To repeat the repair with numerical discovery and independently check stored solutions, run `python3 -B repair.py /path/to/verified/profiles.pkl`. Its `--replay` option uses only the stored exact certificates. Run `python3 -B verify_complete.py /path/to/verified/profiles.pkl` for one complete acceptance pass over the geometry, all baseline successes, all repair trees, and the analytic tail. Both scripts regenerate the profiles if the optional cache is omitted.
