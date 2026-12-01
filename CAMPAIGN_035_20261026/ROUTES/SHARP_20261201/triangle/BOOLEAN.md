# One arbitrary outside statistic on a mixed triangle

**Theorem.** Fix three distinct input hats and any measurable Boolean statistic \(\phi\in\{\pm1\}\) of all the other input hats. On a mixed head word \(s\) let \(g\) choose an arbitrary physical output \(j(s,\phi)\). On monochrome \(g\) may inspect the entire stack. For every opposing selector,
\[
                 W(f,g)\le w\le3/8+U/16.
\]
The law of \(\phi\) can be biased or degenerate. In particular this proves the sharp Bellman comparison for every pair with the indicated one-sided observation structure, independently of its raw anchor scores, number of hats or output classes. It does not require the unrestricted inequality \(U\le2/5\).

Put \(a=\mathbb E\phi\), \(b_i=\mathbb E[X_i\phi]\) on outside coordinates. With \(y_{s,t}=y_{j(s,t)}\), the mixed input contributions to the head and outside scores are, respectively,
\[
 \frac1{16}\sum_{s,t}s_k(1+at)y_{s,t},\qquad
 \frac{b_i}{16}\sum_{s,t}t y_{s,t}.
\]
Here \(s\) ranges over the six mixed words and \(t=\pm1\). The head is independent of the outside statistic. Keeping the actual monochrome continuation, the expected half-range of this score vector is convex in the formal parameters \((a,b)\).

The magnitudes of any two distinct entries of \((a,b_1,b_2,\ldots)\) sum to at most one. Indeed \(\mathbb E|\varepsilon X_i+\delta X_j|=1\) for distinct fair independent coordinates, and the same holds replacing one of the signs by the constant one. Apply the triangle inequality after multiplying by \(\phi\) and choosing \(\varepsilon,\delta\) to align the two correlations. If an entry has magnitude \(d>1/2\), it is unique. For \(d<1\), represent the parameter vector as a convex combination with weight \(2d-1\) on its signed unit coordinate, and weight \(2-2d\) on the remainder. The exceptional coordinate has remainder magnitude \(1/2\), and all others do too or are smaller by the pair inequality. At \(d=1\) only the unit coordinate is needed. The signed unit coordinate in the mean slot represents a constant physical template, and in a genuine coordinate slot represents \(\phi=\pm X_i\). ARBITRARY.md proves the required bound for all of these, keeping the same monochrome continuation. It remains to treat every formal profile with \(|a|,\sup_i|b_i|\le1/2\); such profiles need not all be physically realizable.

Let \(n\) be the number of the twelve mixed labels up to equality. If \(n\le3\), on their all-equal event the mixed score vector is identically zero and its remaining expectation is at most \(U/4\) by physical compression of the monochrome. On the complement, even the formal half-range is at most \(1/2\). For two heads this follows from the true independent head signs and a two-point mixing law of mean \(a\). For a head and outside hat \(i\) the same bound holds because the joint law assigned formally to \((X_i,\phi)=(v,t)\) has probabilities \((1+at+b_i v t)/4\ge0\), so the mixed absolute difference is at most \(\mathbb E[1_{M_X^c}|X_i-X_k|]=3/4\). The true monochrome absolute difference bound is \(1/4\). For two outside hats use \(|b_i-b_j|\le1\) and the twelve mixed terms of magnitude one, giving mixed difference at most \(3/4\), again with a true monochrome bound of \(1/4\). The bound \((1-r)/2+r U/4\) with \(r=2^{1-n}\) now yields \(w\le3/8+U/16\).

For \(n\ge4\), convexity in \(a\) permits just \(a=\pm1/2\); reversing the two feature words on each head exchanges the cases up to sign changes in all \(b_i\). At \(a=1/2\) put
\[
 G_i=\sum_{s,t}(2+t)s_i y_{s,t},\quad D=\sum_{s,t}t y_{s,t},\quad
 H=\max_{i<3}G_i,\quad L=\min_{i<3}G_i .
\]
In units of \(1/32\), the mixed head scores are \(G_i\) and the outside mixed scores are \(2b_i D\). The monochrome contribution is equal on all heads. Its unadjusted difference for a head and an outside hat, or two outside hats, has magnitude at most \(1/4\). Comparing these three types of pairs gives
\[
 64 w\le \mathbb E_y\max\{H-L,\,8+\max(H,-L)+|D|,\,8+2|D|\}.
\]
The expectation is over the \(2^n\) independent physical output sign words.

The exact standard-library checker boolean.cpp enumerates the twelve-label equality partitions by restricted-growth strings as in ARBITRARY.md. For each assignment it sums these integer values using a binary reflected Gray-code traversal of the signs. At step \(z\to z+1\) flip the bit at the number of trailing zeroes of \(z+1\). Since the original sum of each mixed column statistic is zero when all signs are negative, every updated value is obtained by adding or subtracting twice the column corresponding to that bit. The largest sums by \(n\), with denominator \(64\cdot2^n\), are
\[
\begin{array}{c|rrrrrrrrr}
 n&4&5&6&7&8&9&10&11&12\\\hline
 \text{maximum}&408&800&1576&3104&6144&12064&23016&44688&86192 .
\end{array}
\]
Every weak-profile bound in this range is at most \(51/128<2/5\). This completes the convex decomposition proof. Direct replay requires approximately 274 million small integer Gray-code terms in the full twelve-word enumeration and uses constant working memory for this fixed catalogue.

For a quantitative consequence when \(n\ge4\), write \(d=\max(|a|,\sup |b_i|)\). The weak component has mass \(\min(1,2-2d)\). The correlation is thus at most
\[
        3/8+U/16-\frac{\min(1,2-2d)}{640}
\]
because \(2/5-51/128=1/640\). Any actual selector differing from this template on a mixed-input set of probability at most this displayed gap still satisfies the sharp Bellman comparison. The full one-bit class excludes an unrestricted maximizing sequence above \(2/5\) whenever its mixed score vector can be represented by mixtures of the stated profiles with the actual monochrome continuation. Such a representation is currently unproved for unrestricted selectors.

In fact the supremum in this one-sided class equals \(3/8+U/16\). Embed any residual pair behind a reciprocal pair of mixed-head cyclic rules, identifying the common head on the monochrome branch as one residual coordinate. Exactly one monochrome gives zero by sign reversal, both mixed give \(3/8\) unconditionally, and both monochrome give \(1/16\) times the original residual correlation. The first side's mixed output ignores the Boolean statistic, so this construction lies in the class. Taking residual pairs approaching \(U\) proves the lower inequality.
