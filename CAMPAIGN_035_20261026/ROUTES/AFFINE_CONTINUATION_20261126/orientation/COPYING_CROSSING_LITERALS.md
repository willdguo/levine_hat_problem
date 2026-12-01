# Pricing a missing crossing literal on a weight-two exterior

Work in a noncolliding finite chart at maximum anchor \((a,e)\), \(e=\{i,j\}\), coefficient \(M\), \(\delta=(1-M)/2\). Suppose the containing exterior \(C\) has weight-two physical normal and relative high density \(p>1/2\). All integrals below use normalized measure on the full exterior, or the equivalent normalized quotient measure for pair-indexed functions. Let
\[
 H(g)=\mathbb E_C 1_{\{\gamma(x)\cdot e=1\}}(q_x)_+ .
\]
The checkpoint's physical bipartite Bellman theorem says \(H(g)>5/8\) implies
\(S(f,g)\le \beta=1/2+U/4\), where \(U=4V_2-1\). One can use
\(\beta_0=1/2+(3257/8000)/4=19257/32000\) from the November 19 bound. The forest of hats defining the cut is the physical bipartition \(\{i,j\}\) against its complement. The result concerns all actual positive crossing literals on the exterior, without any numerical high restriction.

Let \(L_1\) be the exterior pairs with exactly one lift crossing this output bipartition. They are all low, because a high pair's two true edges alternate between \(i,j\) and a common third hat. For each such pair denote its crossing lift by \(z\), its raw score by \(q_z\) and its signed pair mean by \(s_{\bar z}\). Set \(\ell_1=\Pr_C(L_1)\), as a fraction of quotient pairs. If \(S(f,g)>t>\beta_0\), then
\[
 H(g)+\frac{\lambda}{2}\int_{L_1}(q_z-2\delta)_+\ \le\ 5/8,\qquad
 \lambda=\min\{1,\,2(t-\beta_0)/\ell_1\}
 \tag{1}
\]
when \(\ell_1>0\). If \(\ell_1=0\) the integral is zero and \(H(g)\le5/8\). The smaller multiplier using \(1-p\) in place of \(\ell_1\) is valid whenever \(p<1\).

**Proof.** At each noncrossing partner \(z+a\) in these pairs, change its assigned edge to \(\gamma(z)+e\), leaving the crossing lift untouched. The new edge is physical: it uses the untouched common third endpoint and the other endpoint of \(e\). Its raw score at \(z+a\) differs from \(q_z\) by at most \(2\delta\), since the two integrands agree on the anchor agreement set. The new normalized cut integral gains at least half the displayed positive part integrated over \(L_1\), since the changed literal previously contributed zero. Choose its orientation to give nonnegative \(\mathbb E_Y AB\) at that literal. Orientations can be chosen antipodally consistently since the best sign changes on reversing all first-stack hats. The masks are antipodally even; the containing exterior is invariant under antipodal reversal because its nonempty actual high set is invariant and contained in it.

For the changed strategy \(\widetilde g\), at each changed input the old conditional correlation \(\mathbb E_Y AB\le\mathbb E_Y|B|=1/2\). The conditional score loss in \(S=4\mathbb E AB-1\) is therefore at most 2 after integration. The changed inputs have global mass \(\ell_1/4\) (an exterior of mass \(1/2\), one of two lifts), whence \(S(f,\widetilde g)\ge S(f,g)-\ell_1/2\).

Implement a dyadic mixture of the two Bob strategies with probability \(v\) for the change, using fresh independent antipodally invariant bits of \(X\), for example disjoint two-sign products. Alice ignores these hats. The physical exterior and cut are unchanged; when evaluating any literal its raw score agrees with the selected old or new conditional score. Consequently the cut integral and the total signed score are affine in the mixture. For all dyadic \(v<\lambda\), the signed score stays above \(\beta_0\), so its cut integral is at most \(5/8\). Take \(v\uparrow\lambda\). This also handles \(\lambda=1\).

On each such pair \(q_z-2\delta\ge2s_{\bar z}-1\), since the other raw lift is at most \(M\) and \(M+2\delta=1\). Thus a low with small signed deficit \(d-s_{\bar z}\) pays an extra \(\lambda(\delta-(d-s_{\bar z}))_+\) in the budget per unit pair mass. The added charge concerns unassigned physical alternatives and does not assume a large reverse test. It becomes ineffective if the one-crossing class is absent. No new unrestricted numerical bound is claimed from (1).

## General edit budget

In fact let \(h_x=1_{\{\gamma(x)\cdot e=1\}}(q_x)_+\) and \(h_x^*\) be the maximum positive-part raw coefficient at \(x\) among all physical edges crossing the same bipartition. A finite noncolliding chart with \(S>t>\beta_0\) satisfies
\[
 H(g)+\sup_{\substack{0\le v_x\le1\\ \mathbb E_Cv_x\le t-\beta_0}}
              \mathbb E_C\,v_x(h_x^*-h_x)_+\ \le 5/8.
\]
Use an even mask \(v\); replacing any mask by its antipodal average preserves the two expectations. On the changed inputs choose a maximizing eligible edge and a nonnegative-correlation orientation, and make no change when the proposed gain vanishes. Use padding for the dyadic per-input randomization, as above. Its signed-score loss on the whole game is at most \(\mathbb E_C v_x\): each changed literal costs at most two in signed score and the exterior has probability one half. Approximate the finite family of \(v_x\) from below by dyadics. Thus \(S>\beta_0\) for each modified strategy and the bipartite Bellman bound applies. The argument applies verbatim to any physical output bipartition with a crossing edge and any weight-two exterior, whether or not this is the containing exterior at a maximizing anchor. Equation (1) is the version that exploits the partner's specific alternative. An unrestricted upper estimate from the general edit budget requires a quantitative lower bound on attainable gains.
