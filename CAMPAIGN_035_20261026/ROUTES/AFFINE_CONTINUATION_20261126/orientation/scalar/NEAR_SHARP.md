# A dimension-independent bound for the physical triangle class

**Numerically certified mathematical lemma.** For every finite block-balanced Rademacher sum \(S\) as in REDUCTION.md,
\[
 \mathbb E|S|\le \tfrac{211}{250}\sqrt{\mathbb E S^2}.
\]
Consequently in the physical two-player game, if each antipodal edge graph has components contained in disjoint triples, arbitrary measurable strategies have
\[
 P\le \frac{1400689}{4000000}=0.35017225 .
\]
The target and control component can depend on the full opposite stack without any scanner hypothesis. The sharp endpoint for this class is not asserted by this lemma.

**Induction and tails.** Normalize the variance and write \(b\) for the largest coefficient magnitude. The zero vector gives zero. Through \(b=1/2\), diffuse-majorant.md proves the stronger \(0.842\) upper. From \(1/2\) through \(13/20\), the exact triangular-wave comparison in CHARACTERISTIC_CERTIFICATES.md and middle_cf.py gives \(839/1000+4/1024<211/250\).

For \(b\ge13/20\), scale this coefficient to one, and write its triple as \((a,1-a,-1)\) for \(0\le a\le1/2\). Write the independent tail as \(sW\) with variance \(s^2\), so \(N^2=1+a^2+(1-a)^2+s^2\). If \(s=0\), the head mean is one and the conclusion follows from \(N^2\ge3/2\). Otherwise \(W\) is symmetric with unit variance. By induction on the number of triples, \(\mathbb E|W|\le c=211/250\). The head magnitude has the equiprobable list \(0,2a,2(1-a),2\). Two independent symmetric variables obey \(\mathbb E|X+Y|=\mathbb E\max(|X|,|Y|)\). Thus
\[
 \mathbb E|S|\le 1+\tfrac{s}{4}\left(c+
        \sum_{y=2a,\,2(1-a),\,2}\mathbb E(|W|-y/s)_+\right)
\]
in the scaled units, with multiplicity in the sum.

For \(t>0\) let \(m=\min(c,1/(2t))\). The stop-loss expectation is at most each of \(c,1/(4t),(m-t+\sqrt{1-2tm+t^2})/2\). The second bound follows from \((z-t)_+\le z^2/(4t)\); the last follows by writing the positive part as half its signed and absolute parts and using Cauchy–Schwarz on the latter. As a function of \(\mathbb E|W|\in[0,c]\), the resulting expression is maximized at \(m\), by differentiation or continuity at a zero radicand. For \(t=0\) use \(c\).

For every \(0\le z<t\) there is a further bound
\[
 \mathbb E(|W|-t)_+ \le \frac{4}{27(t-z)^2}\,\mathbb E(|G|-z)_+^3,
 \qquad G\sim N(0,1).
\]
The pointwise interpolation follows by maximizing \((v-t)/(v-z)^3\) on \(v\ge t\). To compare the cubic moments replace each independent sign in \(W\) by an independent normal of matching variance. For a twice differentiable test function \(f\) with convex \(f''\), the derivative of \([f(x+\sqrt u)+f(x-\sqrt u)]/2\) in \(u\) is \(\frac14\int_{-1}^1 f''(x+z\sqrt u)\,dz\), nondecreasing by convexity and symmetry in \(z\). Jensen over the squared normal gives the replacement. Apply it to the sum of both translates \(f(x)=(x-z)_+^3+(-x-z)_+^3\). This proves the Gaussian comparison.

For \(z>0\) the Gaussian moment is \(2\varphi(z)[z^2+2-(z^3+3z)R(z)]\), with \(R(z)=\int_0^\infty e^{-zu-u^2/2}\,du\). The expression follows by three integrations, or by integration by parts of the Gaussian tail. For \(I_n=\int_0^\infty u^n e^{-zu-u^2/2}\,du\), \(R=1/(z+I_1/I_0)\) and \(I_i/I_{i-1}=i/(z+I_{i+1}/I_i)\). All ratios are positive. Setting \(I_{64}/I_{63}=0\) and propagating through 64 reciprocal maps gives a lower bound for \(R\). Upper-bound \(\varphi(z)\) by \(0.398943(1+z^2/1024)^{-512}\), using \(\pi>3.14159\). At \(z=0\) the cubic moment is \(4/\sqrt{2\pi}\).

**Finite comparison.** large_stoploss.py builds upper bounds for \(t=j/512\), \(0\le j\le4096\), using the preceding inequalities and the knots \(z=i/64\) for \(0\le i\le448\), \(z<t\). For an arbitrary \(t\), take its gridpoint rounded downward, capped at 8; the true stop loss decreases with \(t\). The script covers \(0\le a\le1/2,\ 0\le s\le1\), enough since \(b=1/N\ge13/20\). A box whose minimum possible \(N^2\) already exceeds \((20/13)^2\) is outside the required region. In a remaining box choose the largest \(s\) for the upper numerator, and the smallest of each of \(2a,2(1-a),2\) for the respective stop-loss argument. This is valid by monotonicity of the true nonnegative stop loss. The minimum \(N^2\) uses the largest \(a\) and the smallest \(s\). Comparing the squared numerator with \(c^2N^2\) verifies 2,328 boxes; 81 are outside, and the maximum binary subdivision depth is 22. All roundings and the final comparisons are integer/rational. These alternatives close the induction in every finite dimension. The trace reduction and the limit for countably many components are in REDUCTION.md.
