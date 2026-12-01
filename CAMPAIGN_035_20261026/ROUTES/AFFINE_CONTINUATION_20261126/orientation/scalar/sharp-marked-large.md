# A marked induction at a large coefficient

Let \(K=\sqrt{32/45}\), \(h=23/10\), \(\lambda=3/5\). For a
unit-variance symmetric variable \(Z\), write
\(H_u(Z)=\mathbb E(|Z|-u)_+\). The induction assertion on a
nonzero zero-sum-triple Rademacher sum \(W\), with standard deviation
\(\sigma\), is
\[
 \mathbb E|W|+\lambda\sigma H_h(W/\sigma)\le K\sigma.
\]
The large-head step assumes it for the remaining triples and uses
\(\max|w_j|/\sigma\ge151/200\). A separate proof of the step on the
complementary range is required for a general theorem.

**A relative tail bound.** For any unit-variance Rademacher sum \(Z\)
and any \(u>h\),
\[
 H_u(Z)\le R_h(u)H_h(Z),\quad
 R_h(u)=\min\left(1,\sup_{z\ge d}\frac{2(z-d)}{(h+z)z^2}\right),
 \qquad d=u-h.
\]
Indeed, for \(f(x)=(x-h)_+^2\), the derivative is convex. Conditional
on all but one sign, the integral of \(f'\) across its interval is
bounded by the interval length times the endpoint average. Multiplying
by the relevant coefficient and summing gives
\(\mathbb E[Zf(Z)]\le\mathbb E f'(Z)\), since the squared coefficients
sum to one. Thus, with \(V=(Z-h)_+\),
\(\mathbb E[(h+V)V^2]\le2\mathbb EV\). The pointwise definition of the
displayed supremum and symmetry now give the claim. The maximum occurs
at
\[
 z=\big(3d-h+\sqrt{(h-3d)^2+16hd}\big)/4.
\]
At \(u=h\) use ratio one. No ratio is used below \(h\).

**Absolute tail bounds.** The lookup table in large_stoploss.py is
valid under the induction hypothesis since \(\mathbb E|Z|\le K<211/250\).
Its elementary bounds include \((|x|-u)_+\le x^2/(4u)\).
For \(m=\mathbb E|Z|\), Cauchy--Schwarz gives
\[
 H_u(Z)\le \tfrac12(m-u+\sqrt{1-2um+u^2}).
\]
The largest right side over \(0\le m\le211/250\) occurs at the smaller
of \(211/250\) and \(1/(2u)\). The table also takes the minimum of
\(4\mathbb E(|G|-z)_+^3/[27(u-z)^2]\) over its tested \(0\le z<u\),
where \(G\) is standard normal. This follows from
\((x-u)_+\le 4(x-z)_+^3/[27(u-z)^2]\) and successive Gaussian
replacement. For \(f(x)=(|x|-z)_+^3\), \(f''\) is convex. At any
base \(x\), the derivative in \(s>0\) of
\((f(x+\sqrt s)+f(x-\sqrt s))/2\) is one half the average of \(f''\)
on that symmetric interval; this increases with \(s\) for a convex
integrand. Jensen with the squared Gaussian increment gives the
replacement, also for base \(s=0\) by continuity.

To check the rational cubic table, set
\(I_j(z)=\int_0^\infty x^j e^{-zx-x^2/2}\,dx\) for \(z>0\).
Integration by parts gives \(I_1=1-zI_0\) and
\(I_{j+1}=jI_{j-1}-zI_j\). In evaluating \(I_0\) by this continued
fraction, starting the computation with zero in place of the positive
terminal ratio \(I_{64}/I_{63}\) and then using 64 decreasing
reciprocals gives a lower bound. Three integrations, or the recurrence,
give \(I_3=2+z^2-(z^3+3z)I_0\). Multiply by the upper bound
\(2(398943/10^6)(1+z^2/1024)^{-512}\) on twice the Gaussian density
at \(z\). The knot \(z=0\) uses the exact formula
\(\mathbb E|G|^3=4/\sqrt{2\pi}\). The code rounds each result up.

**The induction calculation.** Rescale the largest coefficient to have
absolute value one. Its other two magnitudes are \(a,1-a\) with
\(0\le a\le1/2\). Write \(s\) for the residual standard deviation,
\(N^2=1+a^2+(1-a)^2+s^2\). For \(s=0\) the mean is one, the mark
vanishes since \(hN>2\), and \(1\le KN\). Otherwise write the tail
as \(sZ\), and \(X=H_h(Z)\). The symmetric head has a uniformly chosen
magnitude in the four-entry list \(\mathcal Y=(0,2a,2(1-a),2)\)
and an independent fair sign. For the absolute mean, the zero entry
gives \(s\mathbb E|Z|\); the other three entries give
\(y+sH_{y/s}(Z)\). For the mark, at any entry \(y\), symmetry gives
its unnormalized contribution
\[
 \tfrac{s}{2}\big(H_{(hN-y)/s}(Z)+H_{(hN+y)/s}(Z)\big).
\]
All arguments are nonnegative. Calling \(H_u(Z)\) simply \(H_u\), the
marked left side is therefore at most \(1+s(K/4+L)\), where
\[
 L=\tfrac14\sum_{y\in(2a,2(1-a),2)}H_{y/s}
    +\tfrac{\lambda}{8}\sum_{y\in\mathcal Y}
       (H_{(hN-y)/s}+H_{(hN+y)/s})-\lambda X/4 .
\]
Repeated entries, including a zero when \(a=0\), are counted.
At the central geometric configuration it is essential to obtain
\(L\le0\) with no positive rounding allowance. Whenever every
argument is at least \(h\) and the corresponding weighted sum of
relative ratios is at most \(\lambda/4\), this follows directly.
Then \(1+Ks/4\le KN\) by Cauchy--Schwarz: \(1\le
\sqrt{2/3}\sqrt{1+a^2+(1-a)^2}\) and \(2/3+K^2/16=K^2\).

For an explicit neighborhood of the sharp point, take
\(12/25\le a\le1/2,\ 3/10\le s\le8/25\).
Here \(N\ge63/50\). The three arguments in the first sum of \(L\)
are at least \(3,25/8,25/4\), respectively. Those in the second,
listed in minus/plus pairs, are at least
\(9,9;\ 59/10,12;\ 29/5,12;\ 14/5,15\).
All exceed \(h\). One can use the simpler ratio
\(R_h(t)\le[2t(t-h)]^{-1}\), since
\((z-d)/z^2\le1/(4d)\) and \(h+z\ge h+d\).
Inserting these lower arguments gives weighted ratio sum at most
\(20006289288707/137447886621584<3/20=\lambda/4\).
This proves \(L\le0\) throughout that neighborhood with no
computer-generated dual or limiting gap argument. It includes
\(a=1/2,\ s=1/\sqrt{10}\), where Cauchy--Schwarz is an equality.

On all other boxes, bound each \(H_u\) by its absolute upper bound,
and also by \(R_h(u)X\) whenever available. The resulting bound on
\(L\) is concave piecewise linear in \(X\). Its maximum over
\([0,H_h^{\rm upper}]\) occurs at an endpoint or at an intersection
of a constant cap with its individual ray. The check uses fractions
at all such points and tests \((1+s(K/4+L^{\rm upper}))^2\le K^2N^2\),
rounding the occurrence of \(K\) on the left up.

The executable sharp_marked_large.py checks whole closed dyadic boxes
in \((a,s)\). The initial square in its code contains every required
point since \(N\le200/151\) and \(1+a^2+(1-a)^2\ge3/2\). It discards
a box only if the lower bound on \(N\) exceeds \(200/151\).
Every tail argument is rounded down, using the lower bound on \(N\),
the upper bound on \(s\), and the correct endpoint of each signed
head magnitude. The supremum defining \(R_h\) is nonincreasing in
its argument. Its outward evaluation uses a lower denominator and
upper numerator at the exact maximizing root. The initial squares
meet on their closed split boundaries. On completion the receipt
records the code digests, number of accepted boxes and maximum depth.
