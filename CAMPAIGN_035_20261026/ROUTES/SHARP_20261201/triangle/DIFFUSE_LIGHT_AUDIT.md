# Independent audit of the repeated-triangle comparison at \(361/112\)

I verified `DIFFUSE_LIGHT.md` with SHA-256 `1da5698ed3c30206dba8979bbab56b880eff182822683c4df7824fa78a314c70`. It establishes \(\mathbb E B\le\ell\) under its common-triangle and local-price hypotheses for \(361/112\le\ell<13/4\). I had previously audited the one-sided repair and entropy hinge, and did not author this extension. I rederived the additional split and constants against those earlier hypotheses. I did not rerun the full raw catalogue or the other family comparisons.

**Scope and uniformity.** The common physical quarters \(D_a\) and disjoint old-frequency bins \(J_a\) may be fixed once the anchor and its nonempty upper family have been determined. They do not depend on the particular \(Y\) in the subsequent expectations. In particular, a physical label belongs to at most one bin and its good mixed mass is the single deterministic number \(w_j=\Pr_X(D_a,g(X)=j)\). The quantity \(R\), its heavy complement, and the subgroup in the concentrated case are fixed before averaging on output signs. The three target signs of an individual upper word may still depend on that word. The empty upper family immediately gives \(B\le\ell\).

At the left endpoint \(d=3/112\), \(e=9/448\), and \(k_*=39/3584\). Under the old/secondary triangle certificates the normal-exclusion and common-word gaps are \(8(1/2-2e)-13/4=3/7\) and \(1/8-2e=19/224\). The secondary full error \(p\le3(T-B)/4\) with \(T=155/48\) gives the projected price because \(13(13/4-T)/32-3(T-\ell)/4=43/10752>0\). For larger \(\ell\) the comparisons improve or those secondary charts cease to occur.

**Mass \(R\le 9/16\).** In the previously audited entropy hinge, \(mu+r\) is bounded by this deterministic total light mass. If a light atom is selected, the strict stopping inequality is \(r>5/64-\eta-u\). The available budget after inserting \(\log_2(65/64)<1/44\) has exact slack \(5/64-6k_*-9/(16\cdot44)=1/19712\). Hence the eight-target union and the independent heavy matches pay at most \((d/3)\Pr(A)\) off the agreement subgroup. This includes \(R=9/16\). If no light atom was selected, all upper words lie in the subgroup. In both cases the subgroup deficit is at least \(9/448\) per unit of mass, while \(d/3\le1/112\); the endpoint slack is \(5/448\).

**Mass \(R>9/16\).** Split the unconditional input integral defining each score into the monochrome event, mixed mistakes of total mass \(\eta\), and the good cells. On monochrome the three physical \(X\) coordinates are identical. Collapsing them to their one common fair sign yields a legitimate independent-product residual rule, with repeated identical rows contributing the same half-range. This bounds its mean contribution by \(U/4\). For each \(Y\) every wrong-class score is bounded in absolute value by \(\eta\), which bounds that part's half-range by \(\eta\).

For a good cell \(C_j=D_a\cap\{g(X)=j\}\) let \(v_j=\mathbb E[X1_{C_j}]\). It can depend on every input hat. For every finitely supported unit vector \(b\), Jensen within the cell gives
\[
 w_j\exp(t\langle b,v_j\rangle/w_j)
 \le\mathbb E[e^{t\langle b,X\rangle}1_{C_j}]
 \le e^{t^2/2}.
\]
The last expectation bound uses independence in the original, unconditional \(X\) law. Optimizing \(t\) and taking the supremum over \(b\) proves \(\|v_j\|_2^2\le2w_j^2\log(1/w_j)\). Empty cells contribute zero. Since the columns and bins are fixed, the good scores form the random vector \(\sum_jY_jv_j\) with independent fair coefficients. Its expected squared norm is \(\sum_j\|v_j\|_2^2\). Every directed half-difference has Euclidean operator norm \(1/\sqrt2\), so Jensen and score subadditivity give \(w\le U/4+\eta+\sqrt{\sum_j w_j^2\log(1/w_j)}\). This application uses no conditional independence on a good cell. Finite cylinder rules suffice, and the inequalities on finite coordinate projections also give the stated column bound for countable stacks.

For \(f(t)=t\log(1/t)\) we have \(f'(t)>3\) on \((0,k_*]\), using \(\exp(1)<3\), hence \(\exp(4)<81<1/k_*\). For light labels this gives \(f(w_j)\le f(k_*)-3\eta/4\) because \(w_j\le s\le k_*-\eta/4\). For heavy labels \(w_j\le H<3/16\), where \(H=3/4-\eta-R\); \(f\) is increasing on this interval. The degree-five Taylor sum of \(\exp(17/10)\) exceeds \(16/3\) by \(1161907/12000000\); the degree-eight sum of \(\exp(23/5)\) exceeds \(3584/39\) by \(90760592699/29250000000\). Therefore the constants \(c=(3/16)(17/10)>b=(23/5)k_*\) yield
\[
 \sum_jw_j^2\log(1/w_j)\le
 c(3/4-\eta-R)+(b-3\eta/4)R
 \le\frac{25209}{286720}-\frac{237}{320}\eta .
\]
The last expression lies below \((3/10-\eta)^2\), since its constant term is below \(9/100\) by \(2979/1433600\) and the subtracted linear coefficient exceeds \(3/5\) by \(9/64\). The right side has positive square root \(3/10-\eta\) as \(\eta<9/448\). With \(U\le13/32\) we obtain \(w\le257/640<(361/112)/8\), with gap \(3/2240\).
