# Rooted Fano rows without any affine containment premise

Let \(G\) be the full pair quotient and \(E\subset G\) its sum-free high
set of density \(w\). The Fano sampler is a uniform linear map
\(\mathbb F_2^3\to G\), evaluated at the seven nonzero formal points.
Let \(k\le4\) count the high images and \(P_j=\Pr(k=j)\). Coincident
images retain their multiplicities. Define
\[
 a_x=\Pr_b[b,b+x\in E],\qquad
 t_x=\Pr_{b,c}[b,c,b+c+x\in E].
\]
Fix the image \(x\) of one nonzero formal root. The other six positions
have images in the three \(x\)-pairs based at independent uniform
\(b,c\) and their sum \(b+c\). These three bases are pairwise independent.

If \(x\in E\), then \(a_x=0\). A four-high formal plane containing
this root has three other images with sum \(x\); each of the four possible
such planes is fully high with probability \(t_x\). These events are
disjoint because a sum-free subset of the formal punctured cube has
at most four points and a four-point sum-free set is an affine plane.
Thus \(\Pr(k=4\mid x)=4t_x\). For \(k=1\), all three other pairs
must miss \(E\). Their bases must lie in the set
\(G\setminus(E\cup(E+x))\) of density \(1-2w\). The cubic
initial-segment bound hence gives \(\Pr(k=1\mid x)\le H_3(1-2w)\).
Here \(H_3,H_4\) are the additive extremal probabilities proved
by simultaneous compression in the continuation's LEX_COUNTS.md.
It also gives \(t_x\le H_3(w)\) and \(P_4\le7H_4(w)\).

If \(x\notin E\), factorial counts of the six other positions give
\[
 \mathbb E\!\left[\binom{k}{2}\mid x\right]=12w^2+3a_x,\qquad
 \mathbb E\!\left[\binom{k}{3}\mid x\right]=12wa_x+4t_x,\qquad
 \Pr(k=4\mid x)=3a_x^2 .
\]
Among pairs there are twelve inter-pair choices and three intra-pair
choices. Of the twenty triples, twelve take both points of a pair and
one point of another. Of the eight remaining triples, four sum to zero
and cannot all be high; four sum to \(x\). Finally a four-high plane
must avoid the low root. There are three choices, each the union of
two complete \(x\)-pairs with independent bases. These arguments also
hold at \(x=0\).

Write \(\ell(x)=1_{x\notin E}(d-s_x)\), \(h(x)=1_{x\in E}(M-s_x)\).
Let \(L_j,H_j\) be the expected sums of these marks on the \(k=j\)
events over all seven roots. Thus \(X=7\mathbb E\ell a\),
\(Y=7\mathbb E\ell a^2\), \(Z=7\mathbb E\ell t\) are linear functions
of the \(L_j\) with polynomial coefficients in \(w\), by the three
identities above. Use \(0\le a_x\le w,\ 0\le t_x\le H_3(w)\) to give
\(Y\le wX,\ Y\ge2zX-z^2\sum L_j\). The total of \(t_x\) on low
points is \(w^3-P_4/7\), since the four-term additive energy is
\(P_4/7\). In particular \(Z\le (5-m/2)(7w^3-P_4)\) on \(M\ge m\).
These inequalities hold also for the complementary low mark
\((5-m/2)1_{E^c}-\ell\). The rooted high comparisons apply both to
\(h\) and to \((4+n)1_E-h\) when \(M\le n\).

For any two high points \(b,c\), their sum is low and
\(h(b)+h(c)+\ell(b+c)\ge A\) by definition of the maximum two-high
line. Repeated points are permitted by the pinned definition. Integrate
this inequality over high-high pairs with the three nonnegative weights
\(1,a_{b+c},w-a_{b+c}\); clearing the normalization gives
\[
\begin{aligned}
7Aw^2&\le2w\sum H_j+X,\\
A P_4&\le H_4/2+Y,\\
A(7w^3-P_4)&\le2w^2\sum H_j-H_4/2+wX-Y .
\end{aligned}
\]
The \(H_4\) on these lines is the *Fano deficit variable*, not the
initial-segment function. Indeed for a fixed high \(b\),
\(\mathbb E_c 1_E(c)a_{b+c}=t_b\), and the rooted four-high
probability equals \(4t_b\). These formulas need no relation between
the \(v,w\) of a supposed containing exterior; none is introduced.

The optional `rooted.py` rows weaken each left coefficient to its
minimum cubic Bernstein coefficient on a density interval, and raise
the right-hand scalar to its maximum Bernstein coefficient. This
preserves the inequalities because the native variables are nonnegative.
The separate Fano count masses \(P_j\) and fixed-line count masses have
their own pointwise cap counts. These rows alone do not give an
unrestricted numerical conclusion.
