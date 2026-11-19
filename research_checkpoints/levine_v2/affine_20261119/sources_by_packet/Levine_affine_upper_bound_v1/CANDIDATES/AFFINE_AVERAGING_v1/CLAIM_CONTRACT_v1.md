# AFFINE_AVERAGING v1 claim contract

**Status — self-audited.** Frozen for the 19 November 2026 research checkpoint.

Let $X$ and $Y$ be independent iid sequences of fair bits. For every pair of measurable maps $f,g:\{0,1\}^{\mathbb N}\to\mathbb N$, let

$$
P(f,g)=\Pr[X_{f(Y)}=1,\ Y_{g(X)}=1],
\qquad V_2=\sup_{f,g} P(f,g).
$$

The claim is $P(f,g)\le11257/32000$ for every such pair. Equivalently the normalized score $S=16P(f,g)-5$ satisfies $S\le1257/2000$. Both players may inspect their entire observed stack, use different rules, and select from unbounded sets of positions. Conditioning on any private or shared randomness independent of the stacks gives the same upper bound for randomized rules.

The known lower bound is $V_2\ge7/20$. Whether equality holds remains open in this packet.

The upper-bound proof uses the finite-dimensional reductions and signed comparisons in the accompanying manuscript, the certificate data for those comparisons, and finite-cylinder approximation. The older checkpoint's UB007 series and main-branch rank-four equality are separate results. This submission requests review of the numerical upper bound on $V_2$.
