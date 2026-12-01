# Paying the entire upper triangle tail at 155/48

Fix an arbitrary finite cylinder rule and a maximizing three-generator anchor for its raw half-range. Suppose every extension with \(B>\ell=155/48\) is one of the repeated-triangle charts. Then \(\mathbb EB\le\ell\). No within-class tail observation or output support restriction is imposed. Together with a verified common-family catalogue, five-bin cycle estimate and two-book product comparison at this cutoff, this gives \(V_2\le (1+\ell/8)/4=539/1536\).

## Physical comparison on a sign-agreement subgroup

For physical triples on the two stacks, take reciprocal cyclic rules on their mixed heads. Each reference rule keeps the original continuation on monochrome. If one selector has unconditional mixed mismatch mass at most \(5/64\), then its best-response correlation is at most \(3/8+U/16\).

Here is the six-moment argument. Write \(f_0,g_0\) for the repaired selectors. For \(g\) let \(h,o\) be the unconditional probabilities on the mixed head of respectively choosing a wrong head or an outside hat; \(m=h+o\). Write \(m_f\) for the other mismatch probability. Against the reciprocal reference, each wrong head loses at least \(1/2\) and an outside choice loses at least \(1/4\); this follows from the directed quarter-cylinder scores \((1/2,0,-1/2)\) and the monochrome head-versus-outsider difference bound \(1/4\). The joint bilinear error of the two repairs is at most \(4m m_f\) by independence. It is also at most \(2h+5o/4\). For a fixed erroneous mixed input of \(g\), a wrong head changes sign with probability \(1/2\); the product of the two sign changes has magnitude at most four. For an outside choice the mixed second difference is positive only if both reference signs have positive product and both change. Exactly five of the eight opposite head patterns are mixed with positive reference product. Indeed on each of the two winning-head choices whose index is one of the fixed transition endpoints the reference product is positive on both patterns, and on the remaining winning-head choice it is positive on one pattern. The outside physical coordinate changes relative to the reference sign with conditional probability one half. This gives the claimed \(5/4\) price per unit outside error. If \(m\le1/16\), the bilinear term is at most \(m_f/4\). If \(1/16<m\le5/64\), maximizing \(\min(4m m_f,2h+5o/4)-m_f/4\) over \(m_f\ge0\) gives at most \((2h+5o/4)(1-1/(16m))\le h/2+o/4\). Both unilateral losses pay the joint error. The reciprocal calculation bounds \(W(f_0,g_0)\le3/8+U/16\), as required.

## Choosing which physical labels to identify

There is nothing to prove when \(G=\{B>\ell\}\) is empty. Otherwise let \(d=13/4-\ell=1/48\), \(e=3d/4=1/64\), \(k=13d/32=13/1536\). The pinned triangle certificates give common directed mixed quarters \(D_i\) of input measure \(1/4\), and within them disjoint classes \(J_i\) of output labels of common old frequency. Commonality uses \(2e<1/8\) on the six mixed words and \(8(1/2-2e)>13/4\), excluding a normal that would merge the prescribed projected frequencies. Give \(j\in J_i\) weight \(w_j=\Pr(D_i,g=j)\). Write \(\eta=\Pr(\bigcup_i\{D_i,g\notin J_i\})\). For each \(y\in G\) there are three target signs such that the total weight with wrong signs is
\[
 q_y< s:=\min(e-\eta, k-\eta/4).
\]
This is exactly the two published local price bounds \(q_y+\eta\le 3(13/4-B(y))/4\) and \(q_y+\eta/4\le13(13/4-B(y))/32\). Strictness follows from \(B(y)>\ell\), hence \(s>0\).

Select all positive weights exceeding \(s\). If necessary, select additional light labels in decreasing order of weight until their remaining total \(r\) satisfies \(r\le D:=5/64-\eta\). The budget \(D>0\) since \(\eta<e\). There is at least one selected label in every class, since its total weight is at least \(1/4-\eta>D\). Let \(N\) be the total selected and let \(A\) mean that all selected signs within each class agree. This subgroup has probability \(8\,2^{-N}\). Each generator of the anchor preserves \(A\) because the old label frequencies within each class coincide. Conditional on \(A\), all selected labels of a class are one physical representative and the resulting stacks are ordinary independent fair products. The mixed mismatch with the reciprocal rule is now at most \(\eta+r\le5/64\). Therefore
\[
   \E[B\mid A]=8\E[R_g\mid A]\le3+U/2\le3+13/64 ,
\]
where the last inequality uses the old unconditional hinge bound \(U\le13/32\).

## The probability comparison

We prove \(\Pr(G)\le\Pr(A)\). If no light label was selected this follows immediately since every high word requires each heavy label to have its class target sign. Otherwise write \(m\ge1\) for the number of selected light labels and \(u\in(0,s]\) for the smallest such weight. By the stopping rule \(r>D-u\). For each specified triple of target signs, its light error \(Q=\sum w_j Z_j\) is a sum over independent fair mismatch bits, independent also of all heavy signs. Choose \(\lambda>0\) by \(e^{-\lambda u}=1/64\). The function \(t\mapsto\log_2[(1+e^{-\lambda t})/2]\) is convex and zero at the origin. Each remaining light weight is at most \(u\), so its log factor is at most its relative weight times the factor at \(u\); each of the first \(m\) is at least \(u\). Exponential Markov consequently gives
\[
 \log_2\bigl(2^m\Pr(Q<s)\bigr)
 \le\frac{6s+(mu+r)\log_2(65/64)-r}{u}.
\]
If the probability is zero the conclusion already follows. The quantity \(mu+r\) is at most the total light mass, at most \(3/4\). The integer inequality \(65^{44}<2\,64^{44}\) gives \(\log_2(65/64)<1/44\). Also \(7s+\eta\le7k\). Thus
\[
 6s+(mu+r)\log_2(65/64)+u+\eta
 <7k+3/176 <5/64 .
\]
Consequently the displayed Markov exponent is nonpositive and \(\Pr(Q<s)\le2^{-m}\). All \(N-m\) heavy labels must match exactly. A union bound over the eight target triples now gives \(\Pr(G)\le 8\,2^{-N}=\Pr(A)\). This argument permits any target signs, so they may depend on the observed word.

Finally, \(B\le13/4\) on \(G\), \(B\le\ell\) off \(G\), and \(\ell-(3+13/64)>1/48\). Averaging on \(A\) and bounding the excess by \(d\) on \(A^c\cap G\) gives
\[
 \E B\le\ell+\Pr(A)(3+13/64-\ell)+d\Pr(G)\le\ell .
\]
The same reasoning works whenever the local catalogue gives the common triangle data, \(e<5/64\), \(7k+3/176\le5/64\) and \(d\le\ell-3-13/64\), with the same strict-high convention.
