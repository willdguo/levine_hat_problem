# Individual crossing lifts and the lower score threshold

Retain the finite maximum-anchor setup of `PROOF.md`, including \(M\ge3/4\) and \(p\ge1/2\). Use normalized measure on the full lift of \(C\) for integrals over individual inputs. Put \(V=\sup\mathbb E AB\), where \(A,B\) are the signed half differences in the checkpoint. Thus \(W=\mathbb E AB=(1+S)/4\). Write
\[
   q_x^G=\mathbb E_y1_G(-1)^{x\cdot g(y)+y\cdot\gamma(x)},\qquad
   T=\{x:|\gamma(x)\cap e|=1\}.
\]
Take \(|n|=2\) or a mixed weight-four normal. Given the checkpoint's previously established correlation bound \(V\le163/400\), suppose
\[
                    S>\max\{(d+5/8)/2,\ 1/2+V/4\}.                 \tag{1}
\]
Then for any antipodally invariant set \(F\subseteq T\) of relative mass \(f\ge1/2\),
\[
                    \int_F q_x^G+(1-f)\delta\le5/8 .              \tag{2}
\]
Here antipodal invariance refers to negating the *entire stack*. The set need not be invariant under the anchor shift \(a\). Even under (1), numerical highs are assumed as in the setup to lie in a single containing exterior; (1) alone does not prove that prerequisite.

**Proof.** In the orbit comparison for \(y,y+e\), rejection now contributes zero *by definition of* \(q_x^G\). For two agreeing rows the two target signs are negatives for every \(x\in F\), because its actual edge crosses \(e\). The ordinary paid bound and the weight-two hinge bound in `PROOF.md` therefore hold with the literal mask \(1_F\). The normalized relative input signs parametrize one representative per antipodal pair, so the mask is a function of these signs. The mixed-four proof with the literal mask is justified as in the individual-lift paragraph of `r31-mixed-four-hats.tex`: on each pair of minority classes related by the anchor, average the masses in the two classes for the even-endpoint array; for the odd-endpoint array include the chosen endpoint sign and the sign distinguishing the two minority classes. The inequalities on these arrays, and the bound by an affine response in each phase, are unchanged. In particular the paid generic orbit cap uses only crossing on the retained lifts. If the paid integral exceeds \(5/8\), the paid mixed-four argument forces some conditioning with sum of best overlaps greater than three and the two chosen third hats covering mass greater than \(3/4\). The product test gives affine prescriptions for the two bits of the true column on more than \(3/4\) of the entire exterior. As in the individual-lift paragraph, the trial need not have a prescribed transformation under \(a\). In the weight-two case the filled hinge above \(1/8\) instead gives one of the six genuine physical affine prescriptions with that agreement.

Let \(\eta\le1/4\) be the actual exterior disagreement with this trial. Let \(F_{\rm row}\) be the unconditional mass of active output types for which the actual row fails to agree with the trial cut on all of \(C\). This is the row error in the respective physical comparison, unrelated to the literal mask \(F\). For all six weight-two prescriptions, the two displayed estimates of the star-kernel lemma (with the two table extensions in the unanchored-star theorem) give
\[
     \mathbb E_Cs\le3/4-F_{\rm row}+(4F_{\rm row}-1/2)\eta .
\]
For mixed four hats this inequality holds for every affine cross-edge trial, by the general affine reciprocity corollary. If \(F_{\rm row}\ge1/8\), substitute \(\eta\le1/4\) to obtain \(\mathbb E_Cs\le5/8\). Then \(K_*\le d\) contradicts the first inequality in (1).

If \(F_{\rm row}<1/8\), consider first the mixed-four case. A trial slope lacking two physical representatives would contribute at least \(1/8\) wrong active outputs: the two trial signs on the corresponding nonzero output parity type have equal mass. Thus every active slope has two representatives modulo the nonphysical normal. By the general reciprocity corollary the three slopes are the three nonzero partitions of the four normal hats, and the trial is a genuine four-hat correspondence. The one-sided bound after the four-hat Bellman lemma yields \(W\le3/8+V/16+(F_{\rm row}-1/8)\eta/2\le3/8+V/16\).

For the weight-two case use the six-case comparison *after affine recovery* in the proof of `thm:r32-bipartite-bellman`. The constant-third and independent-singleton prescriptions give the same one-sided bound. Exchanging the two endpoint parts preserves the physical problem. For the remaining distinct-coordinate and coincident-coordinate forms, the 48 archived exact signed certificates require \(\eta\in[0,1/4]\), \(F_{\rm row}\le1/8\), noncolliding physical assignments and \(V\le163/400\). These hypotheses hold for the actual trial. They give \(W<2/5\le3/8+V/16\), where the last step uses the known lower witness \(V\ge2/5\). No lower bound on the *unpaid* filled score is needed after \(F_{\rm row}\) and \(\eta\) are established. In both normal cases, \(W\le3/8+V/16\) implies \(S\le1/2+V/4\), contrary to (1). This proves (2).

**Consequences.** All lifts of numerical highs are crossing, so \(\Pr_C(T)\ge p\ge1/2\), and \(T\) is antipodally invariant. Taking \(F=T\) prices the entire set. A genuinely matched pair has no contribution from \(G^c\) after its two lifts are averaged. Partition the *unmatched* exterior pairs according to the number of crossing lifts, with relative masses \(\ell_0,\ell_1,\ell'_2\) for zero, one and two, respectively. Thus \(\ell_0+\ell_1+\ell'_2=1-r\) and \(1-\Pr_C(T)=\ell_0+\ell_1/2\). On a pair with zero crossing lifts the whole raw pair score is at most \(d\), since an unmatched pair cannot be high. With one crossing lift, after the included \(q_x^G/2\), the remaining raw pair contribution is at most \((M+\delta)/2\), using the maximum coefficient on the other lift and the absolute \(G^c\) contribution \(\delta\) on the crossing lift. Two unmatched crossing lifts have remaining pair contribution at most \(\delta\). Since the signed score is no larger than the raw score, (2) gives
\[
\begin{aligned}
 2S
 &\le K_*+5/8-(\ell_0+\ell_1/2)\delta
        +d\ell_0+(M+\delta)\ell_1/2+\delta\ell'_2\\
 &=K_*+5/8+(1-r)/2-\delta\ell_1-(M/2)\ell'_2 .               \tag{3}
\end{aligned}
\]
In particular (2) of `PROOF.md` remains valid for these normals under the weaker threshold (1). For a genuinely matched pair the two agreement-restricted lift scores equal its raw pair score. Taking \(F\) as the lifts of the matched points of score greater than \(\delta\) therefore also preserves the positive-part bound used in the deficit-weighted rooted comparison. More generally \(\int_T(q_x^G-\delta)_+\le5/8-\delta\), since the crossing literals with \(q_x^G>\delta\) contain the full lift of the high set.

At \(M\ge17/20\), the first term of the threshold in (1) is at most \(3/5\). From the main checkpoint, \(V\le3257/8000\), so the second is at most \(19257/32000=0.60178125\). Alternatively, if \(V>2/5\), then \(4V-1>1/2+V/4\). Every finite sequence with \(W\to V\), \(M\ge17/20\) and the other chart hypotheses therefore eventually satisfies (2) and (3). This use of the supremum does not require its attainment. For homogeneous four-hat normals and nonexceptional normals, the corresponding matched-pair payoffs and density bounds in `PROOF.md` already hold without a lower bound on \(S\); (3) is only asserted here for weight two and mixed four-hat normals.

**Main-branch premises.** In addition to the paid and recovery arguments listed in `PROOF.md`, this proof uses the stated one-sided correlation bound following `lem:r31-four-hat-bellman` in `r31-mixed-four-hats.tex`, and the six cases and exact-dual hypotheses in the proof of `thm:r32-bipartite-bellman` in `r32-weight-two-cubes.tex`. The comparison for individual crossing lifts is set out in the final part of `r31-mixed-four-hats.tex`.

**When the opposite direction is the physical edge \(e\).** Suppose the opposite maximum is realized at direction \(b=e\) and physical coefficient \(f_*\), with \(\delta'=(1-M')/2\). Then the event \(\{\gamma(x)\cdot e\ne x\cdot f_*\}\) has unconditional probability \(\delta'\). An edge has \(\gamma(x)\cdot e=1\) exactly on \(T\). If \(f_*\ne n\), the restriction of \(x\cdot f_*\) to \(C\) is fair (it is a nonzero linear form on the parallel kernel). Thus \(p\le\Pr_C(T)\le1/2+2\delta'\). In particular, for \(M'\ge17/20\), this case requires \(p\le13/20\).

If \(f_*=n\), the normal is physical and \(1-\Pr_C(T)\le h=2\delta'\). Let \(b_0=1-r\). Writing \(x_0=\ell_0\), \(x_1=\ell_1\), \(x_2=\ell'_2\), the available exterior increment in (3) is
\[
 \tfrac12x_0+\tfrac M2x_1+\delta x_2,
 \qquad x_0+x_1+x_2=b_0,\quad x_0+x_1/2\le h.
\]
For \(M\ge3/4\), its maximum under these constraints is
\[
 \min\big\{b_0/2,\ (M-1/2)b_0+2\delta h,\ \delta b_0+(2M-1)h\big\}.
\]
To verify the formula, allocate the missed crossing-lift budget in order. Replacing a type-two pair by a type-one pair consumes \(1/2\) unit per pair and earns \(2M-1\) per unit of budget. Replacing type one by type zero then earns \(2\delta\) per unit. Since \(2M-1\ge2\delta\), the three regimes have thresholds \(b_0/2\) and \(b_0\) and yield the displayed minimum, including their endpoints. The new bound applies only when that physical-direction maximizer is available.

**The remaining normals at literal level.** For \(|n|\notin\{2,4\}\), the initial orbit argument proves (2) with constant \(1/2\) for every such literal mask, without any lower bound on \(S\). For a homogeneous four-hat normal, the paid bound with \(\min\{9/16,3/8+f/4\}\) also holds for the literal mask. To check this extension, on the equal-endpoint half the target on \(F\) is the third-hat sign times the common endpoint sign. Use the four class mass arrays of this literal mask, with the third-hat labels of its individual literals. The three balanced-pattern coefficients and the constant-pattern coefficient \(Z_0\) are exactly those in the homogeneous proof. In particular, when \(|Z_0|>1/2\), *every* physical row has absolute masked response at most \(1-|Z_0|\): its character \(\chi\) is balanced on \(C\) because \(|n|=4\), and the masked target \(u\) satisfies \(|u|\le1\), so \(|\mathbb Eu|+|\mathbb E\chi u|\le1\). The payment \(1-f\) is also at most \(1-|Z_0|\). All hinge subtractions and the pure-class bound therefore still apply. On the odd-endpoint half, any exceptional pair of row edges partitions the support of \(n\). Each of its two edges has zero dot product with the homogeneous anchor, so neither row can agree with the odd endpoint parity. All paid orbit means on that half are at most \(1/2\). This verifies the homogeneous literal estimate without any numerical-high or anchor-shift assumption on the literal mask. Repeating the accounting for (3) replaces its constant \(5/8\) by \(1/2\) for nonexceptional normals and by \(\min\{9/16,3/8+\Pr_C(T)/4\}\) for homogeneous four-hat normals.

**All cuts for a physical normal.** Let \(|n|=2\). Keep the same physical anchor and hence the same event \(G\), and choose any bipartition \(P,P^c\) of the output hats. For each output edge \(g\) assign the nonnegative weight
\[
            w_g=\int_{C\cap\{\gamma(x)=g\}}(q_x^G-\delta)_+
\]
with normalized exterior measure. Under (1),
\[
                   \sum_{g:\,|g\cap P|=1}w_g\le5/8-\delta .
\]
To prove this, keep the crossing literals of \(q_x^G>\delta\) and let \(f\) be their relative mass. If \(f\le1/2\), even the paid mean of this mask is at most \(f(1-\delta)+(1-f)\delta\le1/2\). Otherwise, pair \(y\) with the input obtained by flipping all signs in \(P\). The masked target reverses on each retained literal, while the zero-on-rejection definition of \(q_x^G\) applies individually regardless of whether the translation preserves \(G\). The generic orbit caps and physical singleton hinge bound used above therefore still hold. Fill omitted inputs with bipartite edges on fresh labels as in `thm:r32-bipartite-physical-cut`. Its affine-recovery proof for targets \(Y_{K(x)}Y_{L(x)}\) depends on the hinge exceeding \(1/8\), and covers derivative atoms of weights two and four. Its six resultant forms have exactly the same active-row and agreement comparisons used in (1), up to interchanging the two output parts. Thus a paid mean above \(5/8\) contradicts (1). Subtracting \(\delta\) yields the asserted cut budget. This comparison needs no assumption that \(P\) is the anchor edge or that every numerical high crosses the cut.

For example, writing \(e=\{i,j\}\), let \(W_1\) be the total weight of edges meeting \(e\) in one hat, \(W_0\) the total on edges disjoint from \(e\), and \(W_e=w_e\). The all-cut bound implies
\[
 tW_1+2t(1-t)W_0\le5/8-\delta\quad(0\le t\le1),\qquad
 W_e+(W_1+W_0)/2\le5/8-\delta .
\]
For the first inequality put the anchor endpoints together and place every other hat independently on the opposite side with probability \(t\). For the second separate the two anchor endpoints and assign every remaining hat to a uniformly random side. These are valid prices on three classes of physical literals. A specific alternative cut may produce a larger weighted sum; the calculation above does not assert that the displayed averages exhaust the cut constraints.

**A region with the sharp recurrence.** Suppose \(M\ge17/20\) and put
\[
   r_{\rm eff}=r+2\delta\ell_1+M\ell'_2,\qquad y=d-K_*\ge0.
\]
If \(M+r_{\rm eff}+2y\ge37/20\), then
\[
       W=\mathbb E AB\le 3/8+V/16.
\]
Indeed \((d+5/8)/2\le3/5\) on this coefficient range. A strategy violating the displayed recurrence would have \(S=4W-1>1/2+V/4\ge3/5\) by the known \(V\ge2/5\). Consequently (1) holds in the mixed and physical cases. The remaining normals already have an unconditional crossing bound at least this strong. In all cases (3) gives
\[
 S\le17/16-(M+r_{\rm eff}+2y)/4\le 3/5,
\]
a contradiction. The pinned bound \(V\le3257/8000\) yields the actual-strategy estimate \(\Pr(\mathrm{win})\le179257/512000\) in this region. If an extremizing sequence belongs to the region, taking its limit gives \(V\le3/8+V/16\), hence \(V=2/5\), or equivalently \(V_2=7/20\). No assumption of attainment is needed and no universal coverage assertion follows.
