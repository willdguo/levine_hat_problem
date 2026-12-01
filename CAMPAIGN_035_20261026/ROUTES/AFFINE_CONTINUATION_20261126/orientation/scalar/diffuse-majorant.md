# The scalar inequality for arbitrary diffuse coefficient arrays

Let the independent signs be uniform and the real coefficients sum to
zero in each disjoint triple. If \(\sigma^2=\sum_j w_j^2\) and
\(\max_j|w_j|\le\sigma/2\), then
\[
 \mathbb E\Big|\sum_jw_jY_j\Big|<0.842\,\sigma
   <\sqrt{32/45}\,\sigma
\]
for \(\sigma>0\); the zero array gives zero. This holds for any finite
number of triples.

Normalize \(\sigma=1\) and write \(\phi(t)=\prod_j\cos(w_jt)\).
For \(0\le t<\pi\) we have \(\phi(t)\ge\cos(t/2)^4\). Indeed
\(-\log(\cos x)/x^2\) increases for \(0<x<\pi/2\).
For example, \(-\log(\cos x)=\int_0^x\tan u\,du\), and
\(\tan u/u\) increases there because \(\tan\) is convex and vanishes
at zero. Thus \(-\log(\cos x)/x^2=\int_0^1 z(\tan(xz)/(xz))\,dz\)
is increasing. Apply the bound at each \(|w_j|t\le t/2\) and sum
the logarithms. Continuity covers \(t=\pi\).

For every real \(t\), each zero-sum triple contributes
\[
 \cos u\cos v\cos(u+v)
 =\tfrac12\bigl(c^2+c\cos(u-v)\bigr)\ge-1/8,\qquad c=\cos(u+v),
\]
since \(c^2-|c|\ge-1/4\). All factors have absolute value at most
one. Consequently \(\phi(t)\ge-1/8\), including when an odd number of
triple factors are negative.

Let \(Z=(Y_1+Y_2+Y_3+Y_4)/2\) as a comparison variable. Direct
binomial counting gives \(\mathbb E|Z|=3/4\).
The identity \(|x|=(2/\pi)\int_0^\infty(1-\cos(tx))\,dt/t^2\)
follows by integration by parts and the Dirichlet integral (or by
first inserting a positive exponential damping and taking its limit).
The preceding two bounds therefore give
\[
 \mathbb E\Big|\sum_jw_jY_j\Big|
 \le\frac34+\frac2\pi\int_\pi^\infty
 \frac{\cos^4(t/2)+1/8}{t^2}\,dt .
\]
The numerator is \(1/2+\cos(t)/2+\cos(2t)/8\).
For \(k=1,2\), inserting
\(1/t^2=\int_0^\infty s e^{-st}\,ds\) gives
\[
 \int_\pi^\infty \frac{\cos(kt)}{t^2}\,dt
  =(-1)^k\int_0^\infty e^{-\pi s}\frac{s^2}{s^2+k^2}\,ds .
\]
Absolute integrability permits the interchange. For the negative
term use \(1/(1+s^2)\ge1-s/2\), equivalent to
\(s(s-1)^2\ge0\); for the positive term use \(1/(4+s^2)\le1/4\).
The elementary exponential moments yield
\[
 \mathbb E\Big|\sum_jw_jY_j\Big|
 \le \frac34+\frac1{\pi^2}-\frac{15}{8\pi^4}+\frac3{\pi^5}
 <\frac{421}{500}<\sqrt{32/45}.
\]
For the first strict comparison, \(333/106<\pi<22/7\) gives an upper
bound \(2153515671603857711/2557882691013564288<421/500\) by using
the lower endpoint in the positive inverse powers and the upper endpoint
in the negative one. For countably many triples, truncate and pass to
the limit in the characteristic-function comparison directly (or scale
the four-sign comparison to the limiting variance).

The conclusion is a sufficient regime, not the full scalar inequality.
