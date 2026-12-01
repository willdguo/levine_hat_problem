# Applying the physical high-mass estimate inside the quarter-refund proof

Fix a finite noncolliding pair, a physical maximum anchor of coefficient \(M\), and a containing exterior of relative high density \(p>1/2\). Write \(d=1-M/2\), \(u=1/2+M/4\). On the two closed coefficient ranges
\[
 I=[114/125,139/150]\ \cup\ [118/125,1]
\]
the published local quarter-refund comparison applies. If \(S>5/8\), its refinement using the physical high mass gives
\[
 S\le\min\left\{
     \frac58+\frac{1-M}{16},\quad
     \frac{27}{32}-\frac{M+p}{8}
     \right\}.                                                     \tag{1}
\]

To see this, let \(\mu\) be the true exterior signed mean and let \(\ell=\int_{C\setminus E}(d-s)\) on normalized exterior measure. The high-only lemma gives \(\mu+\ell\le u\). The paid high-mass inequality of r32-unrestricted.tex gives the second bound \(\mu+\ell\le5/8+(1-p)/2\): replace all lows by \(d\), observe that the signed high integral is at most the raw one, and use \(d-\delta=1/2\). Denote the smaller right side by \(u'\).

For a fixed pair of kernel generators let \(K\) be its three-point signed kernel mean. Choose a kernel pair maximizing \(K\), so \(K\) dominates the actual mean kernel score. In a uniform exterior translate, \(T\) is the four-point exterior mean and \(L\) is the sum of its low deficits. Conditional on this fixed kernel pair, \(\mathbb E(T-L/4)=\mu-\ell\). Hence some translate has \(T-L/4\ge\mu-\ell\). Also \(u\ge\mu+\ell\ge\mu-\ell\), so the local comparison in r27-highwing-price.tex or r28-signed-farwing.tex gives
\[
 K+\tfrac12(\mu-\ell)-d/2\le5/8.
\]
Adding half of \(\mu+\ell\le u'\) yields \(2S\le K+\mu\le5/8+(d+u')/2\). Substitution gives (1). Repeated formal generator images are covered by the same conditional expectation.

At \(M\in I\) the condition \(M+p\ge173/100\) suffices for \(S\le251/400\); the unrestricted paid high-mass inequality alone uses \(M+p\ge174/100\). For \(M+p\ge7/4\) the same argument gives \(S\le5/8\). Sparse alternatives on either range still have the separate bound \(313/500\). The gap between the two components of \(I\) uses different archived local prices, and (1) does not assert a quarter-refund inequality on that gap.

With the proved arbitrary-matched-subset version in the sibling matched note, (1) can be sharpened in terms of the actual matched low scores. Let \(D\) be the matched exterior pairs and \(z=\int_{D\setminus E}(s-\delta)_+\). Choosing \(F=E\cup\{x\in D\setminus E:s_x>\delta\}\) and applying its physical bound \(\int_FQ+(1-|F|)\delta\le5/8\) gives \(\mu+\ell\le5/8+(1-p)/2-z\). Thus the density condition becomes \(M+p+2z\ge173/100\). The preceding statement with \(z=0\) depends only on the pinned November 19 checkpoint. None of these estimates forces a uniform lower bound on \(z\) or a uniform lower bound on \(p\) within the whole dense alternative.
