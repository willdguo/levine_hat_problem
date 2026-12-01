# The matching class has exact value one third

Suppose both players' antipodal output graphs are matchings (coincident choices are allowed). Then the sharp win probability is \(1/3\). This improves both the direct bipartite estimate and the general triangle theorem in this subclass.

For a coefficient array balanced in pairs, its signed sum has the form \(T-T'\), for independent identically distributed \(T,T'\) with variance \(s^2\). The quantile function \(Q\) of \(T\) on \([0,1]\) gives
\[
 \mathbb E|T-T'|
   =2\int_{0\le v<u\le1}(Q(u)-Q(v))\,du\,dv
   =2\int_0^1(2u-1)(Q(u)-\mathbb E T)\,du
   \le 2s/\sqrt3.
\]
This includes discrete distributions and zero variance. The standard deviation of \(T-T'\) is \(\sqrt2 s\), so the sharp scalar ratio is at most \(\sqrt{2/3}\). Dyadic weights for a Rademacher series give a uniform distribution on an interval, attaining the limiting constant.

Repeat the row-permutation argument of REDUCTION.md, with two rows per output block and the paired zero-sum projection on the other stack. The merged rows are \(B_1,B_2\) with sum zero and \(\|B_1-B_2\|=\sqrt2\|B\|_{\rm F}\). Each of the two first-moment matrices therefore has Frobenius norm at most \(\sqrt{2/3}/\sqrt2=1/\sqrt3\), and \(u\le1/3\), hence \(P\le1/3\). A player attaining the bound skips equal pairs and chooses the index of the first positive sign in the first unequal observed pair. Both use corresponding pairs on their own stack. Conditional on both first pairs unequal, the two choices win in two of the four possible configurations. With precisely one equal pair there are two more expected wins among the eight equally weighted configurations. The four doubly equal configurations restart, giving \(16P=4+4P\), as asserted.

For arbitrary strategies fix any disjoint-pair partitions on the two stacks and let \(L_X,L_Y\) project onto their pair contrasts. As a further consequence, if \(F_0=\mathbb E[e_fY^\top]\) and \(G_0=\mathbb E[e_gX^\top]\) denote the original first moments, then \(\operatorname{tr}(L_XF_0L_YG_0)\le1/3\) for each finite partial projection, and hence in the limit. In fact \(L_X(e_i-e_j)\) is already a legal directed root if \(i,j\) share a pair, and for different pairs it is half the sum of a root in each pair (with the appropriate signs). A coalesced output gives zero. Thus the projected vector can be realized in expectation by a randomized directed matching edge or by a tie. Choose the realization on one antipodal half and enforce its reverse on the other, using independent seeds for the two players. Applying the matching bound and averaging the seeds proves the inequality. This projection statement alone does not control the remaining trace directions of unrestricted strategies.
