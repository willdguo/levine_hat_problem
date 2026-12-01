# The rare-high comparison above \(M=3/4\)

Let \(M\ge3/4\) and \(w\le1/36\) in the sparse alternative. Suppose
\(S>5/8\), so \(w>0\), and use its maximal two-high line of deficit
\(A=U+\lambda\). Choose the one of its two highs \(b\) with the
smaller individual deficit \(D_b=M-s_b\le U/2\). For every high \(x\),
sum-freeness and maximality give
\[
 (M-s_x)+(d-s_{x+b})\ge A-D_b.
\]
Integrating over \(E\) gives \(h+l\ge w(A-U/2)\), since \(E+b\)
consists of lows. Put \(g=1-M-A\) and \(m=M-3/4\).
Using \(S=d+w(M-d)-h-l\) now gives
\[
             0\le m(1-4w)<w(g-\lambda).
\]
In particular \(g>0,\ 0\le\lambda<g,\ 0\le m/g\le
w(1-\lambda/g)/(1-4w)\), and \(g\le1/4\).

Write \(v=\lambda/g,\ e=m/g\), and \(W=1/36\). The two normalized
parameters lie in the triangle with vertices
\((0,0),(1,0),(0,W/(1-4W))\) in coordinates \((v,e)\).
Here \(M=3/4+eg,\ A=1/4-(1+e)g,\ U=1/4-(1+e+v)g\).
All sampled charts therefore lie in the coefficient domain of the two
signed cap families used below, since \(M\le3/4+(1/4)W/(1-4W)<177/200\).

**Local bounds.** For an outside translate with \(j\) formal highs
and signed score sum \(C_j\), the exact finite comparison gives
\[
       C_0\le5/2-g/4,\qquad C_1,C_2\le5/2+2g .
\]
Here is the calculation. Write \((c,b,a,u)\) for an affine lower
support \(c+bM+aA+uU\) on the full outside deficit. Its endpoint
intercept after subtracting the \(5/2\) baseline is
\(I=c+(3b+a+u)/4-j/8\). For \(I\ge0\), it follows that
\[
 \frac{5/2-C_j}{g}
 \ge 4I-a-u+[\,b-(3j/2-2)-a-u\,]e-u v .
\]
Drop supports with negative intercept. Test the remaining affine
functions at the three vertices of the triangle, using convex
combinations of up to three supports per flag. The pair test is an
intersection of intervals, and the three-support test intersects the
six closed halfplanes in two mixture weights by checking their pairwise
boundary intersections. Every success comes from an explicit feasible
convex combination. These checks show the displayed local bounds
on each of the 1,412, 1,374 and 453 marked choices at counts \(0,1,2\).
The omitted class has ordinary deficit at least
\(3/10+j(3M/2-1)-A\), which passes the same vertex test.

The uncharged physical support sources are the pinned Fano line/packing
tables, the ordinary type-17 price system, and the previously described
minimum-kernel tables with the outside minimum-deficit premise weakened
to zero. The additional one- and two-high supports use the archived
affine multipliers from the signed equality, separation and corner
arguments on that weakened system. For the 646th one-high flag, its
nine orientation-sensitive multipliers have the following interpretation.
The pinned full-range verification shows that for each physical graph
and orientation at least one multiplier has total at most \(5/2\) after
adding its *maximum* affine constant over the original comparison
polytope. Keep its unchanged physical support and subtract that
original maximum before adding the affine constant for the weakened
system at the actual parameters. Taking the maximum over all nine is a
valid upper bound on the actual physical score. The local test checks
each of the nine alternatives whenever the orientation-free planes
alone are insufficient. It imports only the stipulated finite physical
support comparisons and does not assume the present selection minimizes
the kernel deficit.

Finally the fraction \(Q_0\) of zero-high outside translates is at
least \(1-4w\) by the union bound on their four uniform positions.
Thus \(4S\le5/2-g[(1-4w)/4-8w]\le5/2\), a contradiction.
This proves the sparse claim for this density subrange. The proof-only
entry point rare_corner.py rebuilds the local profiles and uses only
exact integer/rational comparisons.
