# Independent audit of the two lower triangle cutoffs

Both comparisons are valid under their common repeated-triangle hypotheses. The argument at \(129/40\) pays the full off-subgroup positive excess. The two texts checked have SHA-256 digests

| Source | SHA-256 |
| --- | --- |
| `catalogue_16_5/ENTROPY_413.md` | `b61a6826a4ec44f281abd56cba78601f910d029961e0a9e894b29ca8c847e333` |
| `triangle/HINGE_ENTROPY.md` | `0a08883bfb21946dfaf6592118c888339ced15b6bdce97607ea6c39def9b3c92` |

I previously reviewed the common subgroup construction and the one-sided five-of-eight repair in `ENTROPY_REPAIR_AUDIT.md`. I did not derive these two lower-cutoff arguments. I rederived the exponential estimates, checked the boundary cases using exact fractions, and ran `entropy_413.py`. The separate rank and class census is an input to this audit. I did not regenerate all 121 raw classes, nor review new book or cycle conclusions here.

**Common data down to \(129/40\).** The old eleven triangles use their original two prices with ceiling \(M=13/4\). For the 48 secondary triangles the local full mismatch satisfies \(p\le(3/4)(T-B)\) with \(T=155/48\). Since \(q+\eta/4\le p=q+\eta\), the secondary bound also gives the projected price. Indeed, for \(B>\ell\) the full error is less than \(1/512\) or \(1/320\) at \(\ell=413/128\) or \(129/40\), respectively, both less than \(13(M-T)/32=13/1536\). If \(\ell\ge T\) there are no secondary upper charts. The excluded-normal gap \(8(1/2-2e)-M\) equals \(15/32\) or \(9/20\); the common-word gap \(1/8-2e\) equals \(23/256\) or \(7/80\). Thus high charts of these types share their three projected restrictions and cyclically directed quarter events. Both cutoffs exceed \(361/112\), by \(3/896\) or \(1/560\), respectively.

For both arguments the empty high set gives \(B\le\ell\). Otherwise strictness of the local bounds gives \(s>0\). Select every heavy weight \(>s\); while necessary, select largest remaining weights until their aggregate residual \(r\le5/64-\eta\). At least one label is selected in every class because its mass is at least \(1/4-\eta\). Exact ties in light weights are harmless. If at least one light was selected and \(u\) is the weight of the last one, then \(0<u\le s\), the \(m\) selected light weights are at least \(u\), all others are at most \(u\), and \(r+u>5/64-\eta\) by the previous stopping test. The three bins are disjoint. Their equality subgroup \(A\) has probability \(8\,2^{-N}\) and is preserved by the original anchor generators. On its ordinary physical quotient the true mixed-selector mismatch is at most \(\eta+r\le5/64\), so \(\mathbb E[B\mid A]\le3+13/64\) by the previously audited repair. If \(m=0\), high words already belong to \(A\), which proves both conclusions directly.

**Truncated probability bound at \(413/128\).** Here \(\kappa=39/4096\), \(e=9/512\), and \(D=5/64\). Fix all three target signs. Write \(Q\) for light mismatch only; the heavy bits are independent. For \(0<u\le2s/5\), the ordinary exponential estimate has numerator \(6s+(mu+r)\log_2(65/64)-r\). Using \(mu+r\le3/4\), \(u\le2s/5\), \(s\le\kappa-\eta/4\), and \(65^{44}<2\cdot64^{44}\), its negativity follows from \(D-(32/5)\kappa-3/176=1/7040>0\).

For \(2s/5<u\le s/2\) or \(s/2<u\le s\), the strict event \(Q<s\) allows at most \(j=2\) or \(j=1\) selected mismatches. At \(u=s/2\) counting two is conservative; at \(u=s\) counting one is conservative. Conditioning on the selected mismatch set of size \(n\), its probability is \(2^{-m}\), its mismatch mass is at least \(nu\), and the rest has exponential transform at most \(((1+1/K)/2)^{r/u}\) by the convex chord on \([0,u]\). Summing over \(n\le j\) bounds the binomial factor by \(P_j(m/K)\). With \((b,K)=(1/2,64),(1,32)\), respectively, \(u\le b\kappa\) and \(mu\le3/4\). The nonnegative concave functions \(\log P_j\) vanish at zero, so their perspectives \(u\log P_j(c/u)\) increase with \(u\). In both cases \(3/(4Kb\kappa)=32/13\). The powers \(33^{22}<2\cdot32^{22}\), \((1097/169)^4<2^{11}\) and \((45/13)^5<2^9\) verify the stated rational logarithm bounds. If \((q,a)\) denotes the resulting pair of bounds, direct substitution gives the two slacks
\[
 (D-b\kappa)(1-a)-\kappa\log_2 K-b\kappa q
  =\frac{133}{90112},\quad\frac{333}{450560}.
\]
Since \(\log_2K\ge4(1-a)\), the term from \(\eta\) is covered by \(s\le\kappa-\eta/4\). Combining all three ranges gives \(\Pr(Q<s)\le2^{-m}\). Multiplying by the \(2^{-(N-m)}\) exact heavy-match probability and summing over eight targets gives \(\Pr(G)\le\Pr(A)\). Here \(\ell-(3+13/64)=3/128=d\), so the signed deficit on \(A\) suffices, including this equality case.

**Direct hinge at \(129/40\).** On any high word with a particular correct target, the heavy signs all match. Its selected minimizing price gives \(B-\ell\le c(s-Q)\), with \(c=4/3\) or \(32/13\) and \(cs\le d\). In case of a tie either price works. Therefore \((B-\ell)_+\) on these words is at most \(d(1-Q/s)_+\). Multiplying this hinge by the exact heavy-match indicator and summing over all eight fixed targets bounds the off-\(A\) excess pointwise. This handles targets depending on the entire observation, and does not require \(\Pr(G)\le\Pr(A)\).

With \(\lambda u=6\log2\), the maximum of \((1-t/s)_+\exp(\lambda t)\) on \(t\ge0\) is \(\exp(\lambda s-1)/(\lambda s)\), since \(\lambda s\ge6\log2>1\). The same moment bounds on all selected and unselected light weights now give
\[
 2^m\mathbb E(1-Q/s)_+
 \le\frac{2^{[6s+(mu+r)\log_2(65/64)-r]/u}}{\exp(1)\lambda s}.
\]
Since \(6s+\eta\le6\kappa\), the bound \(D-6(13/1280)-3/176=1/7040>0\) and \(r+u>D-\eta\) make the exponent strictly less than one. Thus the right side is less than \(2/(6\exp(1)\log2)<1/3\); for the last strict inequality use \(\exp(1)>2\) and \(\log2>1/2\). Independence of the heavy bits and the eight-target sum give \(\mathbb E[(B-\ell)_+1_{A^c}]\le (d/3)\Pr(A)\). At the smallest cutoff \(d/3=1/120\) and \(\ell-3-13/64=7/320\), with slack \(13/960\). As \(\ell\) increases the deficit grows and \(d/3\) decreases. Hence \(\mathbb E B\le\ell\) on the entire claimed interval \([129/40,13/4)\) under the local hypotheses. The upper open endpoint would itself be immediate from the raw ceiling.
