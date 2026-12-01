# A candidate minimum-kernel bridge for sparse high sets

Let \(M\ge3/4\) and \(S>5/8\). For the maximum anchor the checkpoint's
global-excess theorem gives
\(\mathbb E(Q-d)_+\le(M-d)/4\). Since \(s\le Q\), the low deficit
\(l=\mathbb E1_{E^c}(d-s)\) satisfies
\[
 l=d+\mathbb E1_E(s-d)-S<(1-M)/8 .
\]
Consequently if \(|E+E|\ge|G|/2\) there exists a difference \(h=b+c\)
of two high points with \(\lambda=d-s_h<(1-M)/4\). Here \(G\) is the
full pair quotient. Every such difference is low by sum-freeness.

In the nonaffine sparse branch with \(w>1/4\) the size hypothesis
holds automatically. Let \(H\) stabilize \(E+E\) and put \(m=[G:H]\).
The quotient sumset is aperiodic. Apply the finite-group Kneser bound
in the form invoked by the checkpoint's strict-parity section to the
finite abelian quotient and to the two equal nonempty sets \(\pi E\), obtaining
\(|\pi(E+E)|\ge2|\pi E|-1\). If \(m\ge4\), it is divisible by four,
and \(|\pi E|>m/4\) gives \(|\pi(E+E)|>m/2\). For \(m=1\) the
sumset is all of \(G\). At \(m=2\), a sumset of size at most half
would put \(E\) in one coset of \(H\). The exterior coset contradicts
the nonaffine hypothesis. In the kernel coset a nonempty sum-free
set has relative density at most \(1/2\), by disjointness from any
translate by one of its own elements. That would give \(w\le1/4\).

Choose \(h\) minimizing the deficit over \(E+E\), and among the
decompositions \(h=b+c\) minimize the combined high deficit \(U\).
On a translate of the formal line \(\langle b,c\rangle\) with at least
one outside high \(x\), the two distinguished outside lows \(x+b,x+c\)
are both in \(E+E\). Every high pair of this translate differs by \(h\),
and hence its combined high deficit is at least \(U\). These two
pointwise comparisons do not require \(E\) to lie in a global affine
hyperplane. They also hold with formal multiplicities.

A proof using the checkpoint's later minimum-kernel signed supports
would still need to verify their full parameter and type conditions,
notably on \(U+\lambda\). The minimizing difference can in principle
have few decompositions, and its paired highs need not minimize \(U\)
over other differences. No corresponding global minimum-kernel
certificate has been established here.

Two variants make the missing control quantitative.

1. For \(0\le\eta<1\), minimize
   \(\lambda+(1-\eta)U\) over all high pairs. If \(A_0\) denotes the
   minimum ordinary line deficit, then the selected ordinary deficit
   obeys \(A_\eta\le A_0/(1-\eta)\). The left side times \(1-\eta\)
   is bounded by the weighted objective, and the ordinary minimizing
   line is a competitor. Thus the cone bound in PLAN.md forces this
   weighted line to have type 17 whenever
   \((1-M)(7M-5)<(M-1/2)(3M-2)(1-\eta)\). The physical failed-triangle
   bound in the checkpoint's r27-maximal-matches.tex is pointwise for
   *any* pair of highs. In using an additional weighted line, its \(A,U\)
   must not be substituted for the ordinary minimizing line's values
   in the original Fano inequalities.
2. Retain only highs whose signed deficit is at most \((5M-3)/8\).
   If their sumset has size at least \(|G|/2\), minimize \(\lambda\)
   on that restricted sumset and then \(U\) among the retained pairs
   at this difference. Then \(\lambda<(1-M)/4\) and
   \(U\le(5M-3)/4\), giving \(U+\lambda<M-1/2\), hence type 17.
   On any translate where all numerical highs are retained, the two
   designated outside lows come from sums of retained highs, so the
   same minimum comparisons hold there. The probability of a translate
   touching a discarded high is at most four times the discarded
   high density, by its four uniform positions. No source comparison
   for a pure retained translate has yet been charged to these
   exceptional translates.
