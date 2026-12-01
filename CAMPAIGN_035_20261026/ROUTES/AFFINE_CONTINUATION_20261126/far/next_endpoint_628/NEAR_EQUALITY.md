# A kernel-plane stability estimate near the far-wing cutoff

Fix a finite noncolliding strategy, a maximum physical anchor $M\in[19/20,119/125]$ and a supposed signed score $S>t=157/250$. The sparse theorem at $313/500$ gives a containing exterior $C$ of relative high density $p_*>1/2$. Write $d=1-M/2$, $u=1/2+M/4$, $T_0=M-d$, $\mu_s=\mathbb E_C s$, and $K_*=\mathbb E_H s$. On a fixed inner kernel restriction $h$ write $K(h)$ for its three-position mean and $T'$ for the sampled four-position exterior mean. Let $R,L,A$ be the native signed deficits of the three kernel, low exterior and high exterior positions, respectively. Then $K(h)=d-R/3$ and $T'=d+kT_0/4-(L+A)/4$. Put
$$
 Y=d-K_*,\qquad \ell=\mathbb E L/4,\qquad \bar A=\mathbb E A.
$$
The four exterior points have uniform marginals conditional on $h$, so $\mathbb E[T'\mid h]=\mu_s$, $\mathbb E[L\mid h]=4\ell$, and $\mathbb E[A\mid h]=\bar A$.

The local signed quarter-refund comparison of `latex/r28-signed-farwing.tex` at main commit `51b697fce5d26401c8dc0ab347434a75cc94a484` holds for all $118/125\le M\le1$. It gives
$$
 K(h)+\tfrac12\min(T'-L/4,u)-d/2\le5/8.
$$
For fixed $h$, some translate realizes $T'-L/4\ge\mu_s-\ell$. Also $u\ge\mu_s+\ell$ by the high-only ceiling. Consequently
$$
 K(h)+\tfrac12(\mu_s-\ell)-d/2\le5/8. \tag{1}
$$
This is an assertion about every inner restriction and common exterior means. It does not assert the same unclipped inequality with the realized exterior score on each translate.

Set $c=2t-5/4$ and $\eta(M)=11/8-M/8-2t$. Under the assumed $S>t$,
$$
 c<Y+\ell<c+2\eta(M),\qquad K(h)-K_*<\eta(M),\qquad
 0\le \bar A/4-(p_*-1/2)T_0<2\eta(M).
$$
Indeed, averaging (1) gives $2S\le5/4+Y+\ell$. The high-only ceiling and $2S=d-Y+\mu_s$ give $Y+\ell<d+u-2t=c+2\eta(M)$. Adding half of $\mu_s+\ell\le u$ to (1) gives $K(h)+\mu_s\le5/8+(d+u)/2$, which bounds its excess over $2S=K_*+\mu_s$. Finally
$$
 \bar A/4-(p_*-1/2)T_0+Y+\ell-c
       =d+u+5/4-2S-2t<2\eta(M).
$$
The high-only ceiling gives $\bar A/4\ge(p_*-1/2)T_0$. Here $c=3/500$, and $\eta(M)$ decreases from $1/4000$ to zero. These restrictions are substantially narrower than the unconditioned deficit budget.

**Implementation.** On a coefficient slab with endpoints $m,n$, `mode19.augment` uses $\eta(m)$ and $U=3/2-m/4-2t$, and optionally a closed bin $v\le Y\le w$ inside $[0,U]$. The unconditioned version uses $v=0,w=U$. In every group, (1) is equivalent to $8d-5+4p_*T_0\le(8/3)\mathbb E[R\mid g]+\bar A+8\ell$. Replace $4p_*$ by the conditional mean count and minimize each mass coefficient over $m,n$. Since $R=3(d-K(h))$ on each sample, $R\ge3\max(0,v-\eta(m))$ also holds at each count. The preceding inequalities give $4\max(0,c-w)\le\mathbb E L\le4(U-v)$ and $0\le\bar A-4(p_*-1/2)T_0\le8\eta(m)$. The combined budget gives $\bar A+\mathbb E L-4(p_*-1/2)T_0\le4(U-v)$. Group-normalized rows are divided out only conceptually; the matrix uses their positive-mass multiples, hence covers zero-mass groups.

The checker also uses the earlier paid high-deficit floor, the paid signed upper, the sparse-thinning bound, and the paid quarter-refund upper $S\le27/32-(M+p_*)/8$ in their established domains. Thus $p_*\le127/250$ and $p_*\ge97/125$ are already excluded on the entire slab. The native construction is mode 19 (`r26_refined_dense.prepare(...,19)`), which explicitly checks the separate range $[19/20,239/250]$ in `r27_dense_highwing.py`. No mode-25/36 profile is extrapolated. At $M=119/125$ the published analytic coefficient tail gives $S\le157/250$ directly.

## Transfer of a different clipped local price

A related row applies on any interval of a separately verified native bound $(K(h)+\min(T'-\lambda L,u))/2\le c_0$ with $\lambda\ge0$. Conditional on each $h$, a translate attains at least $\mu_s-\lambda\mathbb E L$, and the high-only ceiling makes $u$ at least this same quantity. Hence
$$
 K(h)+\mu_s-\lambda\mathbb E L\le2c_0 .
$$
The equivalent unnormalized group row after endpoint relaxation has mass coefficient $\min_{x\in\{m,n\}}(8d_x-8c_0+k(3x/2-1))$ and charges $4R_{gk}/3+(1+4\lambda)L_{gk}+A_{gk}$ on its right. The table of original local prices in `latex/r27-highwing-price.tex` specifies the subintervals on which such premises are available. The final endpoint calculation uses the distinct quarter-refund row of the proof, not this alternative, and this observation alone does not certify any new interior interval.
