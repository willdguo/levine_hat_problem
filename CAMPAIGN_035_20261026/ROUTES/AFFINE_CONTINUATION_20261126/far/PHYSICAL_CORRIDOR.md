# The signed score on an exterior of physical weight two

The following results concern a restricted class of finite strategies. All scores, sets and normalizations are those of the November 19 checkpoint pinned in REPLAY_NOTE.md. The spectral refinement in RECIPROCAL_SPECTRUM.md, when present, is additional to the proof below.

Let the finite strategies be noncolliding. Fix the physical maximum \(M\ge 89/100\) in one direction, its position \(a\) and edge \(e\). Assume there is a containing exterior with relative high density \(p>1/2\) and physical normal \(n\) of weight two. Denote its full lift by \(C=\{x:x\cdot n=1\}\), use normalized measure on \(C\), and write \(d=1-M/2\). The signed score \(s_x\) at a literal satisfies \(s_x\le q_x\) for its raw coefficient at the actual edge \(\gamma(x)\). Write \(K\) for the mean signed kernel score; by the pairwise low bound, \(K\le d\) and \(2S=K+\mathbb E_Cs_x\). A *reverse test* at \((b,n)\) has coefficient \(m=\mathbb E_x(-1)^{b\cdot\gamma(x)+n\cdot x}\). This \(m\) need not be the other direction's maximum.

## A reverse coefficient at any direction

Suppose \(m>1/2\). The direction \(b\) is arbitrary. For \(5/8\le t\le S\) with \(S>5/8\), write \(c_t(m)=(1+(3-4t)/(2m-1))/2\). Then
\[
 2S\le 1-M/2+5/8+(1-m)c_t(m).
\]
Indeed a failure of the reverse test on \(C\) means \(b\cdot\gamma(x)=0\). Its conditional probability is at most \(1-m\) since \(C\) has mass one half. At each such literal the forward test \((x,\gamma(x))\) is incompatible with \((b,n)\), so the opposing-anchor inequality gives \(q_x\le c_t(m)\) when \(q_x\ge1/2\); the same bound holds for smaller \(q_x\) since \(S\le J\le3/4\). The latter general chart bound is in the uniform-chart chapter. On the complement, the assigned edge \(\gamma(x)\) crosses the bipartition of the output hats defined by \(b\). The physical bipartite-cut theorem (thm:r32-bipartite-physical-cut in r32-weight-two-cubes.tex), applied to the physical pair \(n\) and this bipartition, gives \(\mathbb E_C1_{b\cdot\gamma=1}(q_x)_+\le5/8\). Adding the two contributions and \(K\le d\) proves the inequality.

At \(M,m\ge901/1000\), an assumption \(S>251/400\) gives \(2S\le1005903/802000<251/200\). At \(M,m\ge19/21\), the assumption \(S>5/8\) gives \(2S\le3569/2856<5/4\). Both numerical bounds use monotonicity in \(M,m\) at these thresholds. Complementing \(b\) leaves \(b\cdot\gamma\) unchanged because physical edges have even weight.

## Reciprocal physical tests

Assume further that \(b=e\), or that \(b\) is its complement. Put \(B=\mathbb E_C1_E Q\) for the raw mass of the high quotient pairs at the forward anchor. For a uniform \(y\) define \(\theta\) as the probability that \(y,y+e\) both agree with the forward anchor and \(r(y)+r(y+e)=n\). The orbit-spectrum lemma of r29-small-exterior-normal.tex gives
\[
 2B\le p+\max(\theta,M/4+\theta/2).
\]
If \(S>t\ge5/8\), the lows on the exterior and all kernel pairs have signed score at most \(d\), and the highs have signed score at most their raw score. Thus \(B>2t-(2-p)d\). Consequently, with \(L=4t-4+2M+p(1-M)\),
\[
 \theta>\min(L,2L-M/2).
\]
On a literal \(x\in C\) failing the reverse test, \(e\cdot\gamma(x)=0\). On every orbit counted by \(\theta\) the two signs in the expectation for \(q_x\) are opposite: their product is \((-1)^{x\cdot n+e\cdot\gamma(x)}=-1\). Since these orbits form a translation-invariant union, \(q_x\le1-\theta\). The earlier decomposition therefore gives
\[
 2S\le d+5/8+(1-m)\min\{c_t(m),1-\theta\}.
\]

In particular, suppose \(M,m\ge9/10\) and \(S>5/8\). At \(t=5/8\), \(p\ge1/2\) gives \(L\ge-1+3M/2\ge7/20\) and \(2L-M/2\ge-2+5M/2\ge1/4\). Then \(2S\le11/20+5/8+(1/10)(3/4)=5/4\), a contradiction. Thus \(S\le5/8\). At \(M,m\ge112/125\) and \(t=251/400\), the analogous estimates give \(L\ge177/500\), \(2L-M/2\ge13/50\) and \(2S\le69/125+5/8+(13/125)(37/50)=31349/25000<251/200\). These conclusions apply at every relative density strictly above one half.

The weight-two condition is needed for the sharp crossing integral. A large reverse maximum at an unrelated test does not supply the required \(m\). The sparse estimate on its separate branch is \(313/500\), which is below \(251/400\) and above \(5/8\). For arbitrary measurable strategies one would need a uniform reduction covering all finite approximants before asserting a global value bound.

## A reverse test at the same direction and a different output edge

Let a reverse test at direction \(e\) use a physical edge \(n'\ne n\) and have coefficient \(m'\). The following argument also applies when the nonzero normal \(n\) has weight four. The character \(x\mapsto(-1)^{x\cdot n'}\) is balanced on the full affine exterior \(C\), because its frequency is neither zero nor the normal. All full lifts of forward high pairs have \(e\cdot\gamma(x)=1\). At least a fraction \(p-1/2\) of the exterior is therefore both high and has \(x\cdot n'=0\). This is a rejection of the reverse test. As \(C\) has mass one half and the unconditional rejection probability is \((1-m')/2\), it follows that \(p\le3/2-m'\). If \(a\cdot n'=1\), the two lifts of each high pair have opposite \(x\cdot n'\) and exactly one of them rejects the test, yielding \(m'\le1-p/2<3/4\). Thus a reverse coefficient of at least \(89/100\) at the specified physical direction and a different output edge entails \(p\le61/100\). This last density restriction alone does not meet the sparse theorem's affine alternative \(p\le1/2\).
