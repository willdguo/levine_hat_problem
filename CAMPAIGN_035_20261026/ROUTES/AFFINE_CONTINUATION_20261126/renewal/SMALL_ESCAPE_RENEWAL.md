# A positive escape threshold with the exact renewal bound

26 November 2026. Candidate analytical theorem. Use the game, triples, payoff \(T\) and residual payoff \(T'\) in [Three-hat stability](THREE_HAT_STABILITY.md). In this note only the sets of three coordinates are prescribed. Their cyclic orders and the correspondence between their elements may be chosen in the proof.

**Theorem.** For arbitrary measurable selectors, put
\[
 e_f=\Pr(M_Y^c,\ f(Y)\notin I),\qquad
 e_g=\Pr(M_X^c,\ g(X)\notin J).
\]
If \(e_f+e_g\le1/16\), then
\[
 T(f,g)\le\frac38+\frac{T'}{16}. \tag{1}
\]
The two players may choose different labels, inspect arbitrary tails and return into their heads on monochromatic branches.

**Head game.** First suppose that the selectors \(F,G\) only choose head labels on mixed heads. Let \(u_i\) denote the three-sign pattern having its only positive at \(i\). Number the three labels on each side arbitrarily. For each mixed pattern \(y\), write \(p(y)\) for the conditional probability vector of \(F\)'s head output. Define \(P_{\cdot i}=p(u_i)-p(-u_i)\). Similarly define \(Q_{\cdot i}\) using \(G\). Each column sums to zero, and its positive and negative parts have total mass at most one each. The positive and negative probabilities themselves, including their common part, still specify the actual selector.

With \(D_0=2\operatorname{Id}-\mathbf1\mathbf1^{\mathsf T}\), the mixed-head matrix with entries \(\mathbb E[1_{M_Y^c}1_{\{F=k\}}Y_j]\) is \(PD_0/8\), because \(u_i\) is column \(i\) of \(D_0\). All the selected labels on a mixed head belong to the corresponding head, and the two arrays are independent. The mixed–mixed contribution is therefore \(\operatorname{tr}(PD_0QD_0)/64=\operatorname{tr}(PQ)/16\). Here \(D_0P=2P\) and \(D_0Q=2Q\) follow from zero column sums. With just one head monochromatic, the other player's selection of a head label sees a common sign. The remaining sign has zero integral on its own mixed event by antipodal symmetry, after conditioning on the opposite array. Consequently
\[
 T(F,G)=\frac{\operatorname{tr}(PQ)+T(F,G\mid M_X\times M_Y)}{16}. \tag{2}
\]

**Recovery from a head score.** Put \(\rho_j=\max_i P_{ji}-\min_i P_{ji}\), \(D=6-\sum_j\rho_j\), and \(d=6-\operatorname{tr}(PQ)\). The bounds \(\rho_j\le2\) and \(P_{j\cdot}Q_{\cdot j}\le \rho_j\) imply \(0\le D\le d\). We show that if \(d<1\), there are opposing cyclic rules with which \(F,G\) disagree on the mixed heads with unconditional probabilities smaller than \(1/8\) each.

In each row of \(P\), mark a column achieving its maximum and a column achieving its minimum. Each row has range greater than one, since \(D<1\), so the two marks have opposite signs. The sum of the three deficiencies \(1-\max_i P_{ji}\) and the three deficiencies \(1+\min_i P_{ji}\) is \(D\). Two positive marks in the same column would already have total deficiency at least one, by the positive mass bound in that column. Negative marks obey the same restriction. The positive and negative marks therefore form two disjoint permutations. A third entry tying a positive mark would also tie or exceed the positive mass available after the marked entry in that third column. More quantitatively, if the third entry \(t\) of a row is positive, then \(t\le1-P_{j'k}\), where \((j',k)\) is the positive mark in its column. The difference between the row maximum and \(t\) is at least \(1-D\) since the two positive deficiencies occur at distinct marks. If \(t\le0\), the same bound follows from the deficiency of the row maximum alone. Reversing signs proves the analogous lower gap. Thus both choices are unique, and every wrong choice relative to a row maximum or minimum costs at least \(1-D\).

Let \(P_0\) replace the positive marks by \(1\), the negative marks by \(-1\) and its other entries by zero. This is the mixed-pattern table of a cyclic rule. To check this, let \(\pi(i),\tau(i)\) be the marked positive and negative outputs in column \(i\). The permutation \(\tau^{-1}\pi\) has no fixed point and hence is a three-cycle. Order the input indices by this cycle, and prescribe, for each index \(i\), the output \(\pi(i)\) on the transition from positive at \(i\) to negative at its successor. This gives exactly \(P_0\). The opposing rule has table \(P_0^{\mathsf T}\): its singleton positive input chooses the position of the positive mark in the corresponding row of \(P_0\), and its singleton negative input chooses the position of the negative mark.

Each deficiency \(1-P_{ji}\) at a positive mark bounds the actual probability that \(F\) chooses the wrong output conditional on \(u_i\), since \(p_j(u_i)\ge P_{ji}\). Negative marks give the same conclusion on \(-u_i\). Thus \(F\)'s mixed mismatch mass is at most \(D/8\). For \(G\), conditioning on its positive and negative singleton patterns in each column gives
\[
 8(1-D)\Pr(G\text{ disagrees with the opposing rule on }M_X^c)
 \le \sum_j\rho_j-\operatorname{tr}(PQ)=d-D.
\]
Since \(d<1\), its mismatch mass is strictly smaller than \(1/8\), as is \(F\)'s.

**Proof of (1).** Write \(\varepsilon=e_f+e_g\). Replace each selector's escaped output on a mixed head by one fixed label in its head, resulting in \(F,G\). They have the same residual \(T'\). Changing an output from label \(i\) to \(k\) at input \(y\) changes the conditional payoff by at most \(\mathbb E_X|X_i-X_k|\le1\), for any fixed opposing selector. The same estimate holds with the players exchanged. Therefore \(T(F,G)\ge T(f,g)-\varepsilon\).

Suppose \(T(f,g)>3/8+T'/16\). By (2), \(0\le d<16\varepsilon\le1\). Choose the cyclic rules from the recovery argument. The actual mixed mismatch probabilities obey \(m_f<1/8+e_f\) and \(m_g<1/8+e_g\). Their wrong head masses are \(m_f-e_f,m_g-e_g\). We claim
\[
 4m_fm_g\le\frac{m_f+m_g}{2}-\frac{\varepsilon}{4}. \tag{3}
\]
If both mismatch probabilities are at most \(1/8\), then \(4m_fm_g\le(m_f+m_g)/4\), which implies (3) since \(\varepsilon\le m_f+m_g\). Otherwise (3) is equivalent to
\[
 (m_f-1/8)(m_g-1/8)\le (1-4\varepsilon)/64.
\]
If one factor is nonpositive, this holds because \(\varepsilon\le1/16\). If both are positive, their product is at most \(e_fe_g\le\varepsilon^2/4\le1/1024\); the right side is at least \(3/256\). This proves (3). Its right side is \(w_f+w_g\) in the stability lemma. Substitution in that lemma contradicts the assumed strict inequality and proves (1), including the endpoint \(\varepsilon=1/16\).

**Scope.** The restricted supremum over pairs with some triples satisfying the theorem is exactly \(21/64+V_2/16\) in win probability. Indeed zero-escape cyclic triples embed every admissible residual pair. Thus any pair with value exceeding \(179257/512000\), using the November 19 checkpoint, must have \(e_f+e_g>1/16\) for every pair of head triples. If \(V_2>7/20\), the same escape obstruction holds for any extremizing pair. The missing global step is to rule out pairs with high value and no such pair of triples, or to bound them by another argument. The published numerical upper bound has not been improved by this restricted theorem.

**Equality inside the open neighborhood.** If \(\varepsilon<1/16\), equality in (1) is equivalent to the two actual selectors following opposing cyclic rules on their respective mixed heads almost surely, for some ordering of the prescribed triples. Indeed, equality gives \(d\le16\varepsilon<1\), so the same recovery step applies. If at least one mismatch exceeds \(1/8\), the centered-product proof of (3) gives a strict inequality. With both mismatches at most \(1/8\), the inequality \(4m_fm_g\le(m_f+m_g)/4\) is strict unless both vanish or both are \(1/8\). If both are \(1/8\), then \(\varepsilon<m_f+m_g\), making (3) strict. Thus equality forces \(m_f=m_g=0\). Conversely, the exact cyclic identity gives equality for any such pair, with arbitrary residual choices.

**A boundary on extensions.** For an example with a specified pair of triples that violates (1), use the two nested cycles \((1,2,3)\), then \((1,4,5)\), with fallback label \(1\). On the first nonmonochromatic triple \(h\), choose \(h_s\) where its sign is positive and the sign at \(h_{s+1}\) is negative for \(f\), or the sign at \(h_{s-1}\) is negative for \(g\). The exact cyclic identity applied twice gives \(T=51/128\). Now inspect the different triples \(I=(1,2,3),J=(1,2,4)\). Counting the mixed words for these observed triples gives \(2\) escapes for \(f\) and \(8\) for \(g\), out of \(32\) inputs each. For the residual calculation order the eight \(x\) words with \(x_1=x_2=x_3\) lexicographically using \(-1<+1\). The sums of the eight selected-sign products over \(y_1=y_2=y_4\), in this \(x\) order, are \(0,2,2,0,0,2,2,0\). Thus \(e_f+e_g=5/16\), \(T'=1/8\) and \(T-3/8-T'/16=1/64\). This is a finite example below the conjectured optimum. The two natural nested triples do satisfy the renewal equality.
