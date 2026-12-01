# What the bow-tie changes in the moment matrix

26 November 2026. The sharp direct bow-tie theorem does not follow by transplanting the disjoint-triangle \(2/5\) Frobenius bound. Use the proven two-stage scanner in [Bow-tie](BOW_TIE.md) and center the physical input coordinates on their actual connected five-vertex component, so \(\Pi=I-\mathbf1\mathbf1^{\mathsf T}/5\).

In row/column coordinates on the first triple, its mixed transition contribution is \(C/4\), where \(C\) has a \(+1\) at each \((i,i)\), a \(-1\) at each \((i,i+1)\), and zeros elsewhere. Its squared norm is \(6/16\). Conditional on that triple being monochromatic, the common sign and the two new signs are independent; this second triple gives the same conditional first-moment pattern. Its contribution on the original coordinates is \(C^{\rm rep}/16\), with the shared-coordinate column copied onto the three first-triple hats and the output rows placed at the shared hat and the two new ones. Projecting away the common direction eliminates the double-mono fallback contribution, whose five columns are equal. The first layer is orthogonal to the projected second layer because their only common output row has first-layer coefficients summing to zero on the three replicated columns, and the first layer is already centered.

Before projection the replicated mask has squared norm \(6+2\cdot2=10\). Its row sums are twice the entries of \(C\)'s shared column, of squared norm \(2\). Projection subtracts \(8/5\) from the squared norm. Hence this actual selector satisfies
\[
 \|F\|_{\rm F}^2=\frac6{16}+\frac{10-8/5}{256}=\frac{261}{640}>\frac25.
\]
The same holds for its opposing selector by symmetry. Their actual trace is \(51/128\), so \(\|F-G^{\mathsf T}\|_{\rm F}^2=3/160\). Thus the two one-sided norms alone exceed the sharp target, even on the sharp finite example.

**An explicit one-sided neighborhood.** For unrestricted selectors, if one player's nonzero edge falls outside some union of two physical triangles of equality rank \(h\) on a set of probability at most \(\epsilon\), discard that player's half-difference there. The mask is antipodally even, and it is realizable by a tie on every discarded input. Against the unchanged opponent this loses at most \(\epsilon/2\), since conditional on each discarded word the fixed physical edge crosses the independent stack with probability \(1/2\). The one-sided theorem therefore gives
\[
 u\le(13-2^{2-h})/32+\epsilon/2 .
\]
In particular, any hypothetical \(u>2/5\) must have more than \(1/320\) edge mass outside **every** pair of triangles on either side. This radius is explicit, with no assumption at all on the other player's graph.

More generally for a fixed finite head \(I\), put \(\alpha=2^{1-|I|}\) and let \(p_I\) be the probability of a nonzero edge wholly within \(I\). On a monochromatic head every outside edge has conditional crossing probability \(1/2\) or vanishes; on the complement the opponent's conditional mean absolute half-difference is at most \(1/2\). Thus \(u\le(1-\alpha p_I)/2\). For example \(u>2/5\) forces mass \(<4/5\) on every physical triple and \(<2/5\) on each individual physical edge.
