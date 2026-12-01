# Opposing physical anchors

Work on independent uniform binary cubes with physical row and column edge
maps \(r(y),\gamma(x)\). In the November 19 manuscript's normalization let
\[
W(x,y)=(-1)^{x\cdot r(y)+y\cdot\gamma(x)},\quad J=\mathbb E W,\quad
S=J-8N=16P-5,\qquad N\ge0.
\]
For a physical pair \(e\) of \(y\)-coordinates and a vector \(a\) on the
\(x\)-cube, set \(U(y)=(-1)^{a\cdot r(y)+e\cdot y}\). For the reverse
test \((b,d)\), set \(V(x)=(-1)^{b\cdot\gamma(x)+d\cdot x}\). Write
\(q=\mathbb E U,\ q'=\mathbb E V\).

**Proposition.** Suppose \(a\cdot d\ne b\cdot e\) over \(\mathbb F_2\).
For \(q,q'\ge1/2\),
\[
 S\le J\le \frac{3-(2q-1)(2q'-1)}4 .
\]

**Proof.** The product of the four \(W(x+ia,y+jb)\) for \(i,j\in\{0,1\}\)
is \(-U(y)U(y+b)V(x)V(x+a)\). A translation preserves measure, so
\(\mathbb P(U(y)\ne U(y+b))\le2\mathbb P(U=-1)=1-q\).
Thus \(\mathbb E[U(y)U(y+b)]\ge2q-1\). The same holds on the other cube,
and the two derivative signs are independent. The product of the four
signs is negative with probability at least
\((1+(2q-1)(2q'-1))/2\). On this event their mean is at most \(1/2\).
On its complement it is at most \(1\). Each translated sign has mean \(J\),
giving the assertion.

In particular if each correlation is at least \(17/20\), then
\(S\le251/400\), or \(P\le2251/6400\). Combined with the checkpoint's
lower-coefficient proposition, every finite counterexample to this
probability bound has at least one test of strength above \(17/20\) on each
side, and every opposing pair of tests of strength at least \(17/20\)
obeys \(a\cdot d=b\cdot e\).

The proof and constant were checked on November 23 and archived here on
November 26. The statement covers the incompatible tests only.

## A restriction on every strong physical test

The proof allows arbitrary frequencies \(e,d\), including zero, and
replacing \(q,q'\) by \(|q|,|q'|\) when their absolute values are at
least \(1/2\). Indeed multiplying either test sign by a constant does
not change its derivative product. Suppose \(S>251/400\) and
\(|q'|\ge17/20\) at a physical test \((b,d)\). Weight the edges of
\(G_r\) by their selection probabilities. Every cut separating the
endpoints of \(d\) has weight strictly between \(3/40\) and \(37/40\).
For its binary indicator \(h\), take the test \((h,0)\), whose sign
has mean one minus twice its cut weight. The two tests are incompatible
since \(h\cdot d=1\). A cut weight outside that open interval would
contradict the proposition.

Consequently all endpoints of such \(d\)'s have weighted degree greater
than \(3/40\), so their union contains at most 26 vertices. Deleting
edge mass at most \(3/40\) cannot separate the endpoints of any such
\(d\). If the entire surviving graph admits a proper two-coloring,
these two endpoints must receive the same color. This applies to
nonmaximizing and negative tests as well. For an actual positive
maximizer, the checkpoint already gives the stronger obstruction that
more than one quarter of pairs are high and therefore matched; on
each matched pair exactly one of the two edges crosses a cut separating
the endpoints of \(d\).
