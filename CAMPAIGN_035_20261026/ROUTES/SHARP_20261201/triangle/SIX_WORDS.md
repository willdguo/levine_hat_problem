# Arbitrary outputs on six mixed triangle words

Fix any three physical input hats. On mixed input suppose \(g\) depends only on their word. Its six output labels are arbitrary, and its behavior on monochrome is unrestricted. Then \(w\le3/8+U/16\). If the mixed rule is not one of the cyclic rules on three distinct output labels, \(w\le3/8\).

For a fixed output word \(y\), let \(m(y)=\mathbb E[1_{M_X}X_0 y_{g(X)}]\). Subtract it from every score. The three adjusted head scores are \(\tfrac18\sum_{x\,\mathrm{mixed}}x_i y_{g(x)}\). Every outside mixed score is zero, and its adjusted monochrome score is at most \(\mathbb E[1_{M_X}|X_i-X_0|]=1/4\). The common shift integrates to zero. The best response is therefore bounded by
\[
 \frac1{8\,2^n}\sum_{y\in\{\pm1\}^n}
 \max\left(2,\max_{i\in\{0,1,2\}}\sum_{x\,\mathrm{mixed}} x_i y_{g(x)}\right)
\]
for the \(n\) distinct mixed output labels. List the six mixed words in lexicographic sign order, with minus before plus. Restricted-growth lists of length six enumerate the 203 possible equality partitions of their labels. The self-contained exact comparison six_words.py finds the following maxima after removing the two cases 010221 and 011202.
\[
\begin{array}{c|rrrrrr}
 n&1&2&3&4&5&6\\\hline
 \#\text{ partitions before removing two cases}&1&31&90&65&15&1\\
 \text{upper}&1/4&3/8&3/8&3/8&23/64&11/32
\end{array}
\]
The omitted partitions are precisely the two cyclic rules, up to renaming outputs and fixing an orientation of the input triple. They obey the physical triangle repair with zero mixed error. The reference rule is retained on monochrome, so arbitrary outside reasoning on this branch is permitted.

The assertion extends to every rule whose aggregate outside first moments on mixed inputs vanish, meaning \(\mathbb E[1_{M_X^c} X_i1_{g(X)=j}]=0\) for every outside input \(i\) and every output \(j\). For each of the six mixed head words draw a physical label from its conditional law, independently of the input and output stacks, and keep the true monochrome rule. The true score vector is the average of the resulting deterministic-template score vectors. The head entries agree by conditioning on the head, and the outside entries agree by the assumed vanishing. The maximum of scores is convex, giving the stated Bellman upper for the true rule. More precisely, for any joint coupling of the six marginals with cyclic probability \(c\), the upper is \(3/8+cU/16\). Thus even-in-the-tail mixed rules have the sharp comparison without *any* class assumption or error tolerance. Nonzero mixed outside moments with expected maximal positive score \(D\) give the quantitative upper \(3/8+cU/16+D\), by the same score comparison.
