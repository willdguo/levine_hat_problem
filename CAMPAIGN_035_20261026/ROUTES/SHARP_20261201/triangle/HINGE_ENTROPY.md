# Direct hinge compensation down to 129/40

Assume the common triangle quarters and both mixed-error prices in ENTROPY_REPAIR.md for every \(B>\ell\), with \(129/40\le\ell<13/4\). Then \(\mathbb E B\le\ell\). This is a conditional extension of the triangle comparison. At a new cutoff the common-family catalogue and both error bounds still require their own proof.

Use \(d=13/4-\ell\le1/40\), \(k=13d/32\le13/1280\), and the same heavy labels, light cutoff \(s\), selected-label subgroup \(A\), tail \(r\), and \(D=5/64-\eta\). The exact physical repair yields \(\mathbb E[B\mid A]\le3+13/64\). If no light label was selected, no high word can occur outside \(A\), which proves the conclusion. Otherwise \(m\ge1\) light labels are selected, and their smallest weight is \(0<u\le s\), with \(r>D-u\).

For a particular choice of the three target signs let \(Q\) be the mismatched light weight and require that all heavy signs agree. On a high word with this target, the price attaining \(s\) gives \((B-\ell)_+\le d(1-Q/s)_+\). This follows either from \(B-\ell\le(4/3)(s-Q)\) or from \(B-\ell\le(32/13)(s-Q)\), with the respective factor times \(s\) at most \(d\). The choice of target may depend on the output word.

Use \(\lambda u=6\log 2\). Since \(\lambda s\ge6\log2>1\), calculus gives, for every \(t\ge0\),
\[
    (1-t/s)_+\le\frac{\exp(\lambda s-1)}{\lambda s}e^{-\lambda t}.
\]
Combining with the same convex-chord estimate for the independent bits gives
\[
 2^m\E(1-Q/s)_+
 \le\frac1{e\lambda s}
 2^{[6s+(mu+r)\log_2(65/64)-r]/u}.
\]
Here \(mu+r\le3/4\) and \(6s+\eta\le6k\). The uniform rational bound is
\[
   6k+3/176\le549/7040<5/64,qquad 65^{44}<2\cdot64^{44}.
\]
Thus the exponent is less than one, because \(r>D-u\). The right side is less than \(2/(6e\log2)<1/3\). Summing over eight signs and also requiring all the independently fair heavy matches yields \(\E[(B-\ell)_+1_{A^c}]\le(d/3)\Pr(A)\). Finally
\[
 \ell-3-13/64\ge7/320>1/120\ge d/3 .
\]
The deficit on \(A\) pays the excess off \(A\), proving the result with no restriction on the within-class choices.
