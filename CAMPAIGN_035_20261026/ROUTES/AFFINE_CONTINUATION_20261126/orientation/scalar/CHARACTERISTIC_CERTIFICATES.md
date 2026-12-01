# A periodic majorant for block-balanced Rademacher sums

Write \(Z=\sum w_i\epsilon_i\), where signs are independent and fair and the coefficients sum to zero in each triple. The zero norm is immediate; normalize the variance to one. The unmarked calculation below, together with the large-coefficient induction, gives the unconditional scalar upper \(211/250\). The marked calculation tests the strengthened quantity
\[
  \mathbb E |Z|+\lambda\mathbb E(|Z|-h)_+,\qquad (\lambda,h)=(3/5,23/10),
\]
against the sharp candidate \(K=\sqrt{32/45}\).

**The triangular wave.** For an unnormalized symmetric sum \(V\) with standard deviation \(N\), let \(T_B\) be the \(2B\)-periodic continuous triangular wave equal to \(|x|\) on \([-B,B]\). The pointwise error is nonnegative and at most \(2(|x|-B)_+\), by the Lipschitz bound or direct inspection. Its absolutely convergent Fourier series has constant \(B/2\) and coefficient \(-4B/(\pi^2k^2)\) at \(\cos(k\pi x/B)\) for odd \(k>0\), with zero even coefficients, by two integrations. For an even law \(\mathbb E(|V|-hN)_+=\mathbb E|V+hN|-hN\), by averaging the two opposite shifts. Set \(d_k=1+\lambda\cos(k\pi hN/B)\), \(\phi(t)=\mathbb E\cos(tV)\), and \(c_B=(1+\lambda)B/2-\lambda hN\). Assume \(B>hN\) when the mark is present. The subgaussian tail estimate \(\Pr(V>t)\le e^{-t^2/(2N^2)}\) follows from \(\cosh(x)\le e^{x^2/2}\); integrating using \(t/b\ge1\) on \([b,\infty)\) gives the correction
\[
 \Delta=4N^2 e^{-B^2/(2N^2)}/B+
 2\lambda N^2\sum_{\pm} e^{-(B\pm hN)^2/(2N^2)}/(B\pm hN).
\]
Each triple factor in \(\phi\) is at least \(-1/8\): write
\(\cos u\cos v\cos(u+v)=(c^2+c\cos(u-v))/2\), with \(c=\cos(u+v)\).
Consequently the full characteristic is at least \(-1/8\), since all factors have absolute value at most one. Evaluating the wave series at zero and at \(hN\) gives \((4B/\pi^2)\sum d_k/k^2=c_B\). For any finite set of positive odd indices and rigorous lower bounds \(L_k\le\phi(k\pi/B)\), the marked expectation before normalization is therefore at most
\[
 \frac98 c_B-\frac{4B}{\pi^2}\sum_k d_k\frac{(\max\{L_k,-1/8\}+1/8)}{k^2}+\Delta .
\]
Every omitted summand is nonnegative. The unmarked script instead bounds the omitted reciprocal-square sum by \(1/k_{\max}\).

**Characteristic estimates.** For variance \(s^2\) and largest tail coefficient at most \(c\), whenever \(ct\le\pi/2\) the tail characteristic is between
\[
 \cos(ct)^{\lfloor s^2/c^2\rfloor}
 \cos\big(t\sqrt{s^2-\lfloor s^2/c^2\rfloor c^2}\big)
 \quad\text{and}\quad e^{-s^2t^2/2}.
\]
The zero tail is identically one. For the lower bound, \(\log\cos(t\sqrt u)\) is concave in \(u\), since \(\tan z/z\) increases on the positive interval. Minimize its sum with \(0\le u\le c^2\) and fixed total \(s^2\) at a vertex, and use continuity at the endpoint. The upper bound is \(\cos z\le e^{-z^2/2}\) there. Multiply these bounds by the exact three-cosine characteristic of the distinguished largest block, choosing the appropriate sign.

For larger \(t\), the marked verifier also uses lattice-distance envelopes. Write \(x=ts/\pi\). For a positive tail characteristic an upper bound is
\[
 \exp[-\tfrac{\pi^2}{2}\min_{j\ge0}(x-\sqrt{2j})^2].
\]
Subtract from each phase its nearest integer multiple of \(\pi\). The resulting residuals \(z_i\) are in \([-\pi/2,\pi/2]\); their squared norm is at least the squared distance between the lengths of the original phase vector and this integer vector times \(\pi\). For positive product, the integer vector has even coordinate sum, hence even squared norm. The bound follows from \(|\cos z_i|\le e^{-z_i^2/2}\).

For a negative tail characteristic the absolute value is at most
\[
 \frac18\exp[-\tfrac{\pi^2}{2}\min_{j\ge0}(x-\sqrt{2j+2/3})^2].
\]
Here the nearest integer vector \(v\) has odd squared norm \(k\). Some block's integer sum is odd, hence \(1\) or \(-1\), since its three residuals sum to at most \(3\pi/2\) in absolute value. Their average is \(\pm\pi/3\). The second derivative of \(\log\cos z\) is at most \(-1\), so on this triple the product is bounded by \(1/8\) times the exponential of minus half the sum of squared deviations from the triple average. Applying the ordinary exponential bound on the other blocks gives exponent \(-(\|z\|^2-\pi^2/3)/2\). Orthogonal projection onto the block-balanced subspace shortens \(v\) to length at most \(\sqrt{k-1/3}\). Cauchy–Schwarz against the original balanced phase vector consequently gives \(\|z\|^2-\pi^2/3\ge\pi^2(x-\sqrt{k-1/3})^2\). Zero products are trivial.

**Finite comparisons and rounding.** middle_cf.py handles normalized \(1/2\le b\le13/20\) without the mark. It rounds the two head parameters \(b,a\) of \((a,b-a,-b)\) to nearest multiples of \(1/1024\) and rescales all tail coefficients in proportion to their former magnitudes to restore unit variance. At most \(\sqrt{3/2}/1024\) perturbs the head in Euclidean distance. Both tail standard deviations are at least \(0.39\), since their head squared norms are at most \(2(666/1024)^2\). The tail standard deviation changes by at most \(2\sqrt{3/2}/(0.78\cdot1024)\). The entire distance is less than \(4/1024\). A tail coefficient in the rounded vector is bounded by the rounded \(b+4/1024\) and also by \(\sqrt{2/3}\) times its tail standard deviation (use the two other coefficients in its triple). Cauchy–Schwarz bounds the change in \(\mathbb E|Z|\) by this Euclidean distance. The exact grid upper is below \(839/1000\); including the transfer gives a bound below \(K\).

marked_middle.py additionally uses the lattice envelopes. For \(b\le1/2\) it suffices to keep the four frequencies \(1,3,5,7\) with \(B=57/8,N=1\). For the other parameter boxes it scales the largest coefficient to one, writes the head as \((a,1-a,-1)\), and calls the tail standard deviation \(s\). Thus \(N^2=1+a^2+(1-a)^2+s^2\). Each rectangle is either excluded by this norm range or checked at its center, using a rigorous transfer cost over the whole closed box. The unnormalized tail-coordinate cap at the center is at most \(1+\Delta s\) and \(\sqrt{2/3}\,s\). For the same unit tail direction the unnormalized coefficient vectors differ by at most \(d=\sqrt{2(\Delta a)^2+(\Delta s)^2}\). Normalizing changes the distance bound to \(d/\min N\), by expanding the squared distance using the cosine of the angle. Since \(N\ge\sqrt{3/2}>6/5\) and the marked objective is \(8/5\)-Lipschitz, \(4d/3\) bounds the normalized transfer. Splitting boxes and retaining shared boundaries cannot lose a strategy.

Both scripts bound \(\cos(\pi t)\) by integer Taylor intervals on a grid and use monotonicity on each half-period; a phase interval for \(hN\) uses the cosine Lipschitz constant as well. The alternating Taylor sums of orders 20 and 22 in the argument (series terms 10 and 11) enclose cosine on the reduced interval. Here \(3.14159<\pi<3.1416\); these follow, for instance, by 10 terms of the alternating arctangent expansions in \(16\arctan(1/5)-4\arctan(1/239)\). Exponential upper bounds use \(e^{-v}\le(1+v/n)^{-n}\) for the positive indicated integer \(n\). All square roots and directed roundings are bounded by integer comparisons. The Rademacher tails may have arbitrary finite dimension.
