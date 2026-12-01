# Common exterior marks and the mean kernel deficit

Fix the finite noncolliding dense-exterior sampler and let $t\ge5/8$ with $S>t$. Put $d=1-M/2$, $u=1/2+M/4$, and $Y=d-K_*$, where $K_*$ is the signed kernel mean. The high-only ceiling gives
$$
 0\le Y\le d+u-2t\le U:=3/2-m/4-2t
$$
on a closed coefficient slab $m\le M\le n$. Write $p_*$ for the actual exterior high density and $p\le p_*\le q$ for its certified interval. For a fixed kernel sample $h=(v,w)$ let $K(h)$ be its three-position mean and $y_h=d-K(h)$. Repetitions count with multiplicity. Then $\mathbb E y_h=Y$. Each translate by $0,v,w,v+w$ permutes the exterior. Conditional on any $h$, the conditional means of the count $k$ and of the samples $L,A,L+A$ equal their unconditional means. Here $A,L$ are the total signed high and low deficits. This is the identity in the main manuscript's Section “Uniform affine estimates and fixed kernel restrictions” (`latex/r26-unrestricted.tex`, lines 35–64).

**Conditional kernel-loss cuts.** On a branch $v_0\le Y\le v_1$, the global masses satisfy $3v_0\le\sum_k R_k\le3v_1$. Since the signed exterior mean is $2S-d+Y>2t-d+v_0$, every kernel group $g$ satisfies
$$
 \sum_k(L_{gk}+A_{gk})\le
 \sum_k P_{gk}\max_{x\in\{m,n\}}[8(1-x/2-t)+k(3x/2-1)-4v_0].
$$
This follows by expanding four times the exterior mean conditional on the group and using $\sum_k k P_{gk}=4p_*\sum_kP_{gk}$. Without conditioning on $Y$, the formula uses $v_0=0$. The paid high-mass bound likewise gives $p_*<17/4-m-4t-2v_0$. The root value $v_0=0$ and any positive branch value are distinct premises.

**Cross-group covariance cuts.** These do not require a numerical partition of $Y$. Take any nonnegative exterior sample $X\in\{k,L,A,L+A\}$ and certified constants $a\le\bar X:=\mathbb E X\le b$. Let $X_g=\mathbb E[1_{h\in g}X]$. For each original kernel group select constants $c_g,e_g$ bounding $y_h$ throughout it. If its kernel-score bin is $[s_g,t_g]$, one can use $c_g=\max(0,1-n/2-t_g)$ and $e_g=1-m/2-s_g$. Since $y_h$ depends only on $h$ and $\mathbb E[X\mid h]=\bar X$, one has
$$
 \sum_g c_g X_g\le Y\bar X\le\sum_g e_g X_g .
$$
On the rectangle $0\le Y\le U$, $a\le\bar X\le b$, the two upper affine bounds on $Y\bar X$ are $bY$ and $aY+U\bar X-aU$; the two lower bounds are $aY$ and $bY+U\bar X-bU$. For example, the second upper bound follows by expanding $(U-Y)(\bar X-a)\ge0$. Comparing each upper with the left side and each lower with the right side gives four linear inequalities in the existing masses, since $Y=\sum R_k/3$ and $\bar X=\sum_gX_g$. All group masses and mark totals here are unconditional.

For $X=L+A$, put $H=\max_{x\in\{m,n\}}4[2(1-x/2)+q(3x/2-1)-2t]$. The same conditional-score identity gives $\bar X+4Y\le H$. Hence for every real $z$,
$$
 \sum_g c_g (L_g+A_g)\le Y(H-4Y)\le(H-8z)Y+4z^2,
$$
where $L_g,A_g$ are unnormalized group totals. The last inequality is $4(Y-z)^2\ge0$. These inequalities are candidate additions to the optimizer. They do not supply a numerical upper unless accepted duals are replayed with them in the stated domain.

For the count mark one may use $[a,b]=[4p,4q]$. For $L$, the high-only ceiling implies $0\le\bar L\le4U$. For $A$ and $L+A$, use $b=H$ and as $a$ take the largest of zero, $\min_{x\in\{m,n\}}4[d_x+p(x-d_x)-u_x]$, and $\min_{x\in\{m,n\}}4[px+(1-p)(1-x)/2-5/8]$, where $d_x=1-x/2$, $u_x=1/2+x/4$. The last two lower bounds follow from the high-only ceiling and the paid high-mass comparison. Increasing $b$ to $a$ if the two bounds already exclude the cell is harmless.

The code also records four local inequalities per bin. For each of the nonnegative bin weights $w_h=y_h-c_g$ and $w_h=e_g-y_h$, one has $\mathbb E[(k-4q)w_h\mid g]\le0$ and $\mathbb E[(4p-k)w_h\mid g]\le0$, since $\mathbb E[k\mid h]=4p_*$. Expanding $y_h=R/3$ gives linear rows on group count and kernel-deficit masses. The optional `kernel_covariance.py` implements the four local rows, the sixteen cross-group product bounds, nine tangent rows, and the separate fixed-$Y$ branch operation. It requires the original kernel-bin list in the original group order. It has not been used in any completed numerical upper as of its creation.
