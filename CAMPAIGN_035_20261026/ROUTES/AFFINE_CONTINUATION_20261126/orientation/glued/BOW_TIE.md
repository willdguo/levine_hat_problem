# The exact two-triangle upper bound survives gluing at one hat

26 November 2026. Direct analytical proof. For arbitrary measurable, possibly different selectors write \(u=4P-1=\mathbb E[A_fB_g]\), where
\[
 A_f=\tfrac12(X_{f(Y)}-X_{f(-Y)}),\qquad B_g=\tfrac12(Y_{g(X)}-Y_{g(-X)}).
\]
For a nonzero oriented physical edge the absolute half-difference is its cut indicator. Antipodal ties give zero. As usual the identity for \(u\) follows by complementing one full input array in each term of the expansion.

**Theorem.** Suppose all positive-mass nonzero edges of \(f\) lie in the union of two fixed physical triangles on \(X\), disjoint or sharing exactly one articulation hat. Put \(\beta=\Pr_Y(Y\text{ cuts no edge in the support of }g)\). Then
\[
 u\le\frac{13}{32}-\frac{\beta}{8}. \tag{1}
\]
The other observations and the two selectors' ranges need not be finite. In particular, if the \(Y\)-graph is a bow-tie, or even an arbitrary graph on at most five vertices, then \(u\le51/128\) and \(P\le179/512\). For bow-ties on both sides these two bounds are attained. With entirely unrestricted \(g\), (1) gives \(P\le45/128\).

Declare a triangle mixed if its signs are not all equal. The two \(X\)-triangles have independent mixed indicators and are each mixed with probability \(3/4\). For shared hats this follows by conditioning on the articulation sign: the two pairs of leaf signs are independent, and each monochromatic probability equals \(1/4\) under either conditioning value. More precisely, for **each fixed edge** in one triangle, the event that it is cut and the other triangle is monochromatic has probability \(1/8\). Its conditional cut probability given the shared sign is \(1/2\) for both a spoke and a leaf–leaf edge. A cut forces its own triangle to be mixed. Disjoint triangles give the same probabilities directly.

On exactly one mixed \(X\)-triangle, fix \(Y\). By the last calculation \(\mathbb E_X[1_{\{\text{one mixed}\}}|A_f|\mid Y]\le1/8\). Further \(B_g=0\) on the edge-silent event of probability \(\beta\), up to a null set. Thus this branch contributes at most \((1-\beta)/8\). On both \(X\)-triangles mixed, fix \(X\). The conditional mean \(\mathbb E_Y|B_g|\) is at most \(1/2\), since \(g\) has a fixed edge or a tie there and \(Y\) has fair independent hats. This adds at most \((3/4)^2/2=9/32\). At two monochromatic \(X\)-triangles \(A_f=0\). Summing proves (1). It is enough to consider positive-mass edges since the output edge alphabet is countable.

If \(G_g\) occupies at most five hats, their all-equal event has probability at least \(1/16\) (and the empty graph gives \(\beta=1\)). More generally \(\beta=2^{-h}\) at finite binary edge-incidence rank \(h\), so \(h\le4\) suffices. On either a disjoint pair of triangles or a bow-tie with both full triangles used, \(\beta=1/16\).

**Attainment.** Use ordered triples \((0,1,2)\) and \((0,3,4)\) on both stacks; the notation \(0\) denotes the shared physical hat. Each player uses the first mixed triple they see. On it \(f\) picks the index with positive sign followed cyclically by a negative, and \(g\) picks the index with positive sign preceded by a negative. If neither is mixed, pick one of two fixed labels in the first triple according to the shared hat sign. Opposite inputs stop at the same triple and pick endpoints in that triangle. When both first triples are mixed, the unnormalized correlation is \(3/8\): at \(x\) mixed and chosen position \(j\), the three \(Y\) transition cells contribute \((x_j-x_{j-1})/4=1/2\). The mixed–mono terms vanish pointwise for \(A_fB_g\). Given both first triples monochromatic, the shared signs remain fair and independent of the fresh two leaf signs on each side. The second triple therefore gives the conditional correlation \(3/8\) by the same computation; its non-mixed terms vanish because all five corresponding physical hats are then equal. This proves \(u=3/8+(3/8)/16=51/128\). Numerical indices of the two physical stacks may be chosen independently.
