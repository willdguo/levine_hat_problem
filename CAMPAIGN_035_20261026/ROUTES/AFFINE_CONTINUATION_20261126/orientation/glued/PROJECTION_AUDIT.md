# Centered projections, their coarse complement, and stability

26 November 2026. This review is independent of the submitted proof of the new range inequality. It uses the established sharp scalar estimate \(K^2=32/45\) and, only for the compactness assertion below, its equality classification.

**Universal centered bound.** If \(v\) is a centered real triple, let \(D_v\) take its three pairwise absolute differences with equal probabilities, including multiplicities. For independent uniformly random permutations \(\pi,\sigma\) of two centered triples,
\[
 L(v,w):=\mathbb E\operatorname{range}(\pi v+\sigma w)
 =\tfrac32\mathbb E\max(D_v,D_w).
\]
Indeed range is half the sum of the three pairwise gaps. At any fixed pair of positions the two independently permuted signed differences have independent fair signs conditional on their magnitudes (a zero magnitude needs no sign); averaging their absolute sum gives the maximum of the two magnitudes. In particular \(L(v,w)=L(v,-w)\). For \(z\) with ordered gaps \(a=z_1-z_2\ge0,\ b=z_2-z_3\ge0\),
\[
 L(z,z)=\big(\min(a,b)+3\max(a,b)+5(a+b)\big)/6
 \ \ge\ (4a+2b)/3=2\max z .
\]
The coefficients \(1,3,5\) count maxima of two independent ordered three-point lists. Equality holds for \(b=0\). Relabel \(v,-w\) so their maxima have the same index. By interchange symmetry and joint convexity, \(L(v,w)\ge L((v-w)/2,(v-w)/2)\ge\max v-\min w\), with \(w\) denoting its relabeling here. When the extrema of several centered triples belong to different triples, apply this argument to that pair and average out the other independent centered permutations by Jensen. When they belong to a single triple, retain its range and use Jensen alone. Thus the merged range bounds the range over **all** coordinates. The constant is sharp even for different triples, as \(v=-w=(2,-1,-1)\) shows.

For the raw first-moment matrix \(F=\mathbb E[e_{f(Y)}Y^{\mathsf T}]\), every centered finite dual test \(Q=P_X Q P_Y\) satisfies \(2\langle Q,F\rangle\le\mathbb E\operatorname{range}_{\rm all}(QY)\) by antipodal symmetry. The argument just given bounds this by the merged three-row expectation. Its three row differences satisfy the scalar estimate; the squared norms of these differences sum to three times the merged matrix's squared norm. The independent permutations preserve the expected squared norm of the whole centered test. Hence \(\|P_XFP_Y\|_{\rm F}\le3K/4\), or squared norm at most \(2/5\). This holds with no restriction on the actual antipodal edge, including ties and countably many labels, by Hilbert–Schmidt approximation on full triples and boundedness of the raw matrix. The latter also follows by Bessel on each selector cell. A canonical disjoint-triangle scanner attains equality.

**Counterexample on removing output centering.** On three input triples, define a four-label selector by the least index maximizing \((WY)_i\), using the integer matrix
\[
 W=\begin{pmatrix}
 -6&3&3&0&1&-1&0&6&-6\\
 6&-3&-3&0&0&0&0&3&-3\\
 0&0&0&1&-1&0&9&-9&0\\
 0&0&0&-1&0&1&-9&0&9
 \end{pmatrix}.
\]
On the 512 inputs the four counts are \(144,96,136,136\), and
\[
 192F P_Y=\begin{pmatrix}
 -32&16&16&0&3&-3&0&30&-30\\
 32&-16&-16&0&0&0&0&18&-18\\
 0&0&0&3&-3&0&48&-48&0\\
 0&0&0&-3&0&3&-48&0&48
 \end{pmatrix}.
\]
For a reproducible integer check, initialize four zero rows \(N_i\); for each sign assignment \(y\), choose the prescribed first maximum and add the nine entries \(3y_j-\sum_{k\ {\rm in\ same\ triple}}y_k\) to that row. The displayed matrix is \(N/8\). Its squared norm divided by \(192^2\) is \(2465/6144>2/5\). This is a one-sided physical moment obstruction, without a claim on any opposing strategy's payoff.

### Retaining a quarter of the squared output-mean energy

For \(C_X=I-P_X\) there is a dimension-free quantitative improvement:
\[
 \boxed{\ \|P_X F P_Y\|_{\rm F}^2+
              \tfrac14\|C_X F P_Y\|_{\rm F}^2\le \tfrac25.\ }
\]
The **linear coefficient is \(1/2\)** and the **squared energy coefficient is \(1/4\)**. This argument retains an output mean. Its scalar input tests remain fully centered in each input triple.

First construct an exchangeable random centered real triple \(T\) such that any of its ordered differences is uniform on \([-3,3]\). For \(V\) uniform on \([0,1/2]\), uniformly permute \((V,V+1/2,1-2V)\). The entries sum to \(3/2\) and each marginal is uniform on \([0,1]\): the first two original entries together have density two on the full interval, and the third has density one. Apply \(s\mapsto6s-3\) to each; the resulting three values sum to zero and are uniform on \([-3,3]\). Specify these as the cyclic differences of \(T\), choosing its row mean to be zero, and apply a fresh uniform row permutation. Reversing an ordered difference preserves its uniform law. The squared pair-distance identity gives \(\mathbb E\|T\|^2=3\).

Write each arbitrary real test triple as \(v_i+\mu_i\mathbf1\), with \(v_i\) centered. Independently permute the \(v_i\) and add an independent synthetic triple \(T_i\mu_i\) per mean, where the \(T_i\) have the preceding law. We show the expected range of the merged three-vector dominates the range of all entries of all \(v_i+\frac12\mu_i\mathbf1\). If maximum and minimum occur in the same block, retain its range by Jensen. Otherwise retain the two blocks \(i,j\) giving those extrema and their synthetic triples, averaging away the rest (all dropped blocks have mean zero). Write \(v=v_i,\ w=v_j\). The expected range is \(3/2\) times the expected absolute signed difference at a fixed ordered pair of row positions. The gaps from distinct permuted blocks are independent and symmetric. Thus one can negate \(w\), align its maximum with that of \(v\) by a relabeling, and use interchange symmetry and joint convexity in \(v,-w\) while retaining the independent synthetic blocks. This reduces the two fine blocks to identical copies of \(z=(v-w)/2\) with maximum \(m=(\max v-\min w)/2\). Average simultaneously over swapping the other two coordinates of these identical triples, again by relabeling symmetry and convexity. It suffices to bound the range with both fine blocks \((m,-m/2,-m/2)\).

For a fixed ordered index pair the signed difference \(S\) of the two permuted fine blocks has \(\Pr(S=0)\ge1/3\): for \(m>0\) it is the sum of two independent variables uniform on \(0,3m/2,-3m/2\), and at \(m=0\) the probability is one. Their expected merged range without synthetic terms is exactly \(2m\). The independent synthetic contribution to that signed difference is \(D=\mu_i U+\mu_j U'\) for independent uniforms \(U,U'\) on \([-3,3]\). By symmetry, convexity and interchange,
\[
 \mathbb E|D|\ge \frac{|\mu_i|+|\mu_j|}{2}\,\mathbb E|U+U'|
 =|\mu_i|+|\mu_j|.
\]
Here \(\mathbb E|U+U'|=\mathbb E|U-U'|=2\) by direct integration. Conditional on \(S=0\) the extra absolute value is \(\mathbb E|D|\); on \(S\ne0\) Jensen gives \(\mathbb E[|S+D|\mid S]\ge|S|\). Multiplying by \(3/2\), the augmented range is at least
\[
 2m+\tfrac12(|\mu_i|+|\mu_j|)
 \ge\max v-\min w+\tfrac12(\mu_i-\mu_j),
\]
as required.

Apply this result at \(Y\) to arbitrary finite test matrices \(Q=QP_Y\), writing \(Q_i=R_i+\mathbf1 m_i^{\mathsf T}\) by output triples. The random merged matrix is \(B=\sum_i(\pi_iR_i+T_i m_i^{\mathsf T})\). All its row differences remain input-block-centered. Independent centering and \(\mathbb E\|T_i\|^2=3\) give \(\mathbb E\|B\|_{\rm F}^2=\sum_i(\|R_i\|_{\rm F}^2+3\|m_i\|^2)=\|Q\|_{\rm F}^2\). By the scalar bound, \(\mathbb E\operatorname{range}(BY)\le(3K/2)\|Q\|_{\rm F}\). Hilbert–Schmidt duality and the orthogonality of \(P_X,C_X\) give the boxed inequality. Full-triple truncations give the countable case.

The half coefficient is optimal for this particular merger with an independent, identically distributed, exchangeable synthetic triple per mean, independently of the fine permutations and with the same second-moment budget. Use two opposite fine triples \(v=-w=(m,-m/2,-m/2)\), and two infinitesimal opposite means \(a,-a\). At \(a=0\) the merged expected range equals the required fine range. At a fixed ordered row pair the existing signed difference is zero with probability \(1/3\). The derivative at \(a=0^+\) is contributed only by this atom, by independence and mean zero elsewhere; dominated convergence follows from finite second moments. If \(D,D'\) are the iid signed synthetic ordered differences, the range derivative is \((3/2)(1/3)\mathbb E|D-D'|\). Exchangeability and the budget imply \(\mathbb ED^2\le3\). The Gini inequality \(\mathbb E|D-D'|\le2\sqrt{\operatorname{Var}(D)/3}\le2\) follows by writing the first expectation as \(2\int_0^1(2t-1)F_D^{-1}(t)\,dt\) and applying Cauchy–Schwarz after centering the quantile. A linear coarse coefficient \(\lambda\) needs derivative \(2\lambda\), so \(\lambda\le1/2\). Uniform ordered differences attain this limit. The argument does not establish that \(1/4\) is the largest valid game-level coefficient among all proof methods. For a quantitative upper obstruction in the four-label example, place labels \(1,3,4\) together and pad label \(2\) with two unused labels. Since the four rows sum to zero, its coarse energy is twice the squared norm of row \(2\) divided by three, equal to \(91/2304\). The example rules out any universal squared coefficient larger than \(1-(2465/6144-2/5)/(91/2304)=3529/3640\).

For a strategy pair, let \(A_f=\|C_XFP_Y\|_{\rm F}, B_f=\|P_XFC_Y\|_{\rm F}\), and \(D_f=\|C_XFC_Y\|_{\rm F}\), with exchanged definitions for \(g\). The centered trace is at most \(2/5-(A_f^2+A_g^2)/8\) by the new squared bound and arithmetic–geometric mean. Decomposing the other three trace terms and using Cauchy–Schwarz gives
\[
 u\le\tfrac25-(A_f^2+A_g^2)/8+A_fB_g+B_fA_g+D_fD_g
 \le \tfrac25+2(B_f^2+B_g^2)+D_fD_g .
\]
The last inequality completes the two squares. This bounds the possible violation using only terms involving input means; it does not assert that these terms are small for every strategy pair.

**Optimality for general pointwise linear mergers.** In fact the linear factor \(1/2\) is optimal over all dimension-uniform random linear mergers \(A:(\mathbb R^3)^b\to\mathbb R^3_0\) which have \(\mathbb E\|Az\|^2\le\|z\|^2\) and pointwise dominate the range with the proposed coefficient \(\lambda\) on all block means. This permits arbitrary dependencies between source blocks and between mean and fine actions. For each centered root \(r=e_s-e_t\) inside one source block the target range is two. Every inequality in
\[
 2\le \mathbb E\operatorname{range}(Ar)\le
 \sqrt2\,\mathbb E\|Ar\|\le \sqrt{2\mathbb E\|Ar\|^2}\le 2
\]
is therefore exact. Its image is an output root almost surely. The three roots around an oriented source triangle sum to zero, so their three images must also form an oriented triangle of roots. It follows that on each source centered plane the map is a permutation or a negative permutation, almost surely. All these assertions are simultaneous for the finite set of roots being used.

Precompose \(A\) by independent uniform permutations within the original blocks and postcompose by one uniform output permutation. This symmetrization preserves both hypotheses since the target range is unchanged. For \(T_i=A(\mathbf1\text{ in block }i)\), we have \(\mathbb E\|T_i\|^2\le3\). With the common random output relabeling, let \(D_i\) be a fixed ordered output difference of this relabeled \(T_i\); then \(\mathbb E D_i^2=\mathbb E\|T_i\|^2\le3\). On any two distinct blocks take opposite centered fine triples \(\pm(m,-m/2,-m/2)\), \(m>0\), and opposite small means \(a,-a\). Conditional on the original map and the output relabeling, the independently symmetrized fine signed gap is a sum of two independent uniform variables on \(0,\pm3m/2\). This law is symmetric and independent of \(D_i-D_j\), even though those two mean contributions may depend on one another. At zero means the expected range is the fine target \(2m\); its right derivative is \(\tfrac12\mathbb E|D_i-D_j|\) by the zero-gap calculation above. The target derivative is \(2\lambda\).

Conditional on the realized \(D_1,\dots,D_b\), apply the Gini estimate to two independent samples from their empirical law. Sampling two distinct indices instead multiplies their expected absolute difference by \(b/(b-1)\). Averaging and using Jensen for the square root gives
\[
 \frac1{b(b-1)}\sum_{i\ne j}\mathbb E|D_i-D_j|
 \le\frac{b}{b-1}\frac2{\sqrt3}
 \sqrt{\frac1b\sum_i\mathbb E D_i^2}
 \le\frac{2b}{b-1}.
\]
Since the derivative requirement holds at each pair, \(\lambda\le b/[2(b-1)]\). A common coefficient for all \(b\) must satisfy \(\lambda\le1/2\). This is optimality in the stated method class, not an upper obstruction on other matrix-level proofs.

An extension paying \(\gamma^2\|P_X F C_Y\|^2\) for **input** means requires a different argument. On one input triple use the cyclic transition at mixed inputs and choose labels 1 and 2 of the same output triple on \(+++\) and \(---\), respectively. The fine and input-mean energies are \(3/8\) and \(3/32\), the latter from two opposite mean rows \(\pm(1,1,1)/8\). Consequently any such universal squared coefficient at upper target \(2/5\) is at most \(4/15\). At the scalar level even an arbitrarily small positive weighting of input means cannot preserve the sharp \(K\): at the geometric extremal coefficient array with first triple \((1,1,-2)\), the directional derivative of the absolute mean in its constant head direction is \(-1/4\). Two of the six mixed assignments contribute \(+1\) each, four give \(-1\), and the monochrome assignments have independent centered tail sign. There is almost surely no atom at total zero by first nonzero dominance. Reversing the perturbation increases the mean linearly while the orthogonal norm cost is quadratic. This scalar obstruction alone does not rule out a positive matrix-level input weight.

**An explicit test against a fixed sharp matrix.** Let \(Q_*\) have one block per level \(k\ge0\) on distinct input and distinct output triples, a cyclic root mask with scale \(4^{-k}/4\). Allow arbitrary reordering and reflection consistent with that mask. Let \(h\) choose the global maximum coordinate of \(Q_*Y\). Almost surely the first mixed input triple, at some level \(k\), has row values \((1/2,0,-1/2)4^{-k}\) in its output triple in some order. Earlier levels are zero. All other row values are at most \(4^{-k}/8\), except possibly the displayed maximum itself. The maximizer is therefore unique, with gap at least \(3\cdot4^{-k}/8\). Its raw moment matrix is \(Q_*\): on a mixed input it is the corresponding cyclic transition, earlier monochromatic heads carry no first moments, and every unread sign is independent of the stopping decision.

For any actual \(f\), put \(\delta=2/5-\langle F,Q_*\rangle\). This equals \(\mathbb E[\max_i(Q_*Y)_i-(Q_*Y)_{f(Y)}]\), since the expectation of the maximum is \((3/8)\sum_{k\ge0}16^{-k}=2/5\). In particular, for every positive integer \(m\),
\[
 \Pr(f\ne h)\le4^{-m}+\tfrac23\,4^m\delta,\qquad
 \|F-Q_*\|_{\rm F}^2\le2\Pr(f\ne h).
\]
The first estimate discards the event of no mixed control in the first \(m\) levels and uses the pointwise gap on its complement. The second applies Bessel to each coordinate of \(e_{f(Y)}-e_{h(Y)}\) and sums. For the level-zero triple alone its unconditional mixed-head mismatch is at most \(8\delta/3\). If \(\delta\le3/128\), this is at most \(1/16\). Against **any** opponent the two-sided edit inequality of [Three-hat stability](../../renewal/THREE_HAT_STABILITY.md) then gives the true local bound \(T\le3/8+T'/16\): its positive term is \(4m_fm_g\le m_g/4\le w_g\). This corollary uses the **one-sided mixed mismatch** criterion; a small escape for \(f\) alone would not imply the hypothesis in the separate small-escape theorem.

**Linear squared-distance estimate for this fixed test.** Write \(q_j=4^{-j}\) for the chance of reaching level \(j\), and let \(\theta_j\) be the probability of both a current mixed head and a mismatch, conditional only on having reached \(j\). The gap gives \(\delta\ge(3/8)\sum_j q_j^2\theta_j\). Under this reach-only conditional law all earlier monochrome triples collapse to independent common signs, and the other hats remain independent. On the level's mixed mismatch set the \(i\)-th coordinate of \(e_f-e_h\), set to zero outside this event, is a signed \(\{0,\pm1\}\)-variable of incidence mass \(p_i\le\theta_j\), with \(\sum_i p_i=2\theta_j\). A conditional exponential-moment bound as in the reduction review gives row norm at most \(p_i\sqrt{2\log(2/p_i)}\le2p_i^{3/4}\), also for \(p_i=0\). For the last inequality the maximum of \(p^{1/2}\log(2/p)\) on \([0,1]\) is \(2\sqrt2/e<2\). Summing squares gives at most \(8\theta_j^{3/2}\), and lifting the collapsed input coordinates to their three physical copies multiplies squared norm by at most three. The level's unnormalized matrix therefore has Frobenius norm at most \(\sqrt{24}\,q_j\theta_j^{3/4}\).

Let \(t^2=\sum_j q_j^2\theta_j\). If \(t=0\), the mismatch event is null. Otherwise on \(q_j\ge t\) we have \(q_j\theta_j^{3/4}\le t^{3/2}q_j^{-1/2}\), whose sum is at most \(2t\) by the geometric progression. On \(q_j<t\) the sum is at most \(4t/3\). Thus the full absolutely convergent matrix series satisfies
\[
 \|F-Q_*\|_{\rm F}^2\le 24(10/3)^2t^2\le(6400/9)\delta.
\]
All constants here apply to a **fixed** canonical test with disjoint input and disjoint output levels. A single-selector fine extremal can reuse the same output block for several input levels. The matching in the following compactness argument uses saturation of the transposed bound as well.

**Coarse terms at a sharp centered trace.** Consider any pairs and any triple partitions on both sides for which \(\langle P_XF_nP_Y,(P_YG_nP_X)^{\mathsf T}\rangle\to2/5\). The following assertions do not assume triangle edit distance is small. Sort output triples by \(\Pr(f_n\in I)\) on \(X\), analogously using \(g_n\) on \(Y\), omitting zero-mass components from the output sort or placing them in a separate reserved subsequence. The rows before centering satisfy the cell estimate \(\|F_{i\cdot}\|\le p_i\sqrt{2\log(1/p_i)}\) for \(p_i=\Pr(f_n=i)>0\), by conditional exponential moments. Thus whole-block squared tails are \(O(\log k/k)\) beyond the \(k\)-th positive-mass component, uniformly. Both projections are contractions on the retained/tail blocks, so centered matrices also have uniformly small row tails. Equality stability in Hilbert–Schmidt Cauchy–Schwarz yields \(\|P_XF_nP_Y-(P_YG_nP_X)^{\mathsf T}\|_{\rm F}\to0\), giving column tightness from the opposite row tail. In taking finite-square subsequences one may interleave the positive-mass and zero-mass lists in fixed odd and even slots, the latter having identically zero outgoing rows.

Every resulting strong Hilbert–Schmidt subsequential limit \(F_*\) has norm \(3K/4\), and the opposite limit is its transpose. The invariant support inequality survives on every finite centered dual test and hence on all centered Hilbert–Schmidt tests. The matching argument in [Reduction review](../scalar/REDUCTION_REVIEW.md) applies verbatim: the merged row differences all saturate the scalar inequality, giving the common geometric layers; independent output permutations give at most one nonzero outgoing block at any input block and transposition gives the converse. No actual within-triple edge restriction was used by this part of the argument, since the range majorant proved above now handles different source blocks. Thus \(F_*=Q_*\) of the fixed sharp form. Then \(\langle F_n,Q_*\rangle=\langle P_XF_nP_Y,Q_*\rangle\to2/5\), and likewise for the other player with \(Q_*^{\mathsf T}\). Applying the explicit mismatch and Bessel bounds gives full raw matrix convergence to \(Q_*,Q_*^{\mathsf T}\). In particular every term in the game trace involving an output or input triple mean tends to zero, and both actual selectors agree in probability with opposing canonical scanners after the relabeling. This subsequence argument establishes a dimension-uniform qualitative implication near a sharp centered trace. It neither controls arbitrary coarse traces when the centered part is far from sharp nor asserts an unrestricted game upper bound of \(7/20\).
