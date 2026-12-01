# Exact certificate of the sharp triangle balance

For \(\eta\in[0,3/80)\), let \(s=\min(3/80-\eta,13/640-\eta/4)\). With \(R,J,P\) as defined in `SHARP_BALANCE.md`, there exists a cutoff \(s\le D\le1/8-\eta\) such that for each \(0<u\le s\) one price \(a\in\{4,5,6\}\) satisfies \(J(r,\eta,u)\ge P(r,\eta,u,a)\) for every \(D-u\le r\le D\). Also \(J(r,\eta,s)\ge0\) for all \(0\le r\le D\).

The standard-library verifier `sharp_balance_verify.py` uses exact integers and fractions. Its SHA-256 is `58dd8d26a522a42c46cd16c276c3983b40aa47cb814b87355ba7d75f1fa6e7be`. The replay prints

    eta slabs 512 verified (eta,u) boxes 4129 largest depth 9 prices {4: 2383, 5: 1622, 6: 124}

**Reducing \(r\) to endpoints.** At fixed \(\eta,u>0\) each square root in \(J\) has radicand \(r^2/4+(c+u/4)r+c^2\), where \(c=-1/16\) or \(\eta-1/16\). It is positive for \(r\ge0\), and the sign of the second derivative of its square root is the sign of \(c^2-(c+u/4)^2\). This is positive because \(2c+u/4\le 2(3/80-1/16)+(13/640)/4<0\). Thus \(J\) is concave in \(r\). For a fixed price \(P\) is a positive multiple of an exponential in \(r\) and is convex. The verifier uses the same price at both endpoints, so the checked endpoint inequalities prove the full interval. For the no-selected case the two endpoints are \(D\) and zero; \(J(0,\eta,s)=2\eta\).

**Binwise threshold and interval enclosures.** The 512 closed \(\eta\) slabs of equal width partition \([0,3/80]\), allowing either neighboring choice at shared endpoints. Write \([\alpha,\beta]\) for a slab, \(s_+=s(\alpha)\), \(n(\eta)=39/400+7\eta/20-\eta^2\), and \(f(u)=u(1+\log(1/(4u)))\). For \(u>0\) the target's \(R=n(\eta)/(1/4-f(u))\). Both the numerator and \(f\) increase on the domain, and \(f(0)=0\). For \(4\le a\le9\), let \(l_a\) denote the rational upper bound on \(\log_2(1+2^{-a})\) specified below. Set
\[
 D=\max\left(\frac1{20},\ \frac1{8192}+
                   \min_{4\le a\le9}\{a s_+ +4n(\beta)l_a\}\right).
\]
The verifier checks \(D\ge s_+\) and \(D+\beta\le1/8\). Its threshold thus depends only on the \(\eta\) slab, even if several prices are used in different \(u\) boxes.

For each slab bisect \(u\in[0,s_+]\) recursively, calling the endpoints of a box \(v,w\). This rectangular cover includes points with \(u>s(\eta)\), which is harmless. Throughout this box use \(\overline R=n(\beta)/(1/4-\overline f(w))\), with its denominator checked strictly positive. For each \(r\)-endpoint separately take an interval \([l,h]\), either \([D-w,D-v]\) or \([D,D]\). The lower bound for \(J\) uses \(2(l+\alpha)\), the upper square-root variance \(wh/4\), and upper arguments \(h/2-1/16+\beta\) or \(h/2-1/16\). The positive-part moment bound \(h(x,V)=(x+\sqrt{x^2+V})/2\) is increasing in each variable. With \(K=a s_+ +\overline R l_a-l\), the exponent of \(P\) is at most \(K/w\) if \(K\le0\), and at most \(K/v\) if \(K>0\) and \(v>0\). When \(K>0,v=0\), this price is discarded on the box. This handles \(u\downarrow0\) without introducing a positive artificial cutoff. The simplified prefactor of \(P\) is \(32u/(13\exp(1)a\log2)\), bounded using \(u\le w\). The last \(\eta\) slab includes the limiting \(s=0\) and is checked with no divisions by \(s\).

**Elementary outward bounds.** All upwards dyadic rounding below uses multiples of \(2^{-24}\). For \(1\le z\le2\), put \(y=(z-1)/(z+1)\). Integrating the geometric series gives
\[
 \log z\le 2\bigg[\sum_{i=1,3,\ldots,9}\frac{y^i}{i}
                    +\frac{y^{11}}{11(1-y^2)}\bigg].
\]
The five retained terms at \(z=2\) also give a rational lower bound on \(\log2\), and the upper at 2 is checked smaller than \(693148/10^6\). Reduce \(1/(4w)=2^kz\) to this mantissa interval, combine these upper bounds and round \(f(w)\) upwards. For \(x=2^{-a}\) use \(\log(1+x)\le x-x^2/2+x^3/3\), divide by the five-term lower bound on \(\log2\), and round up to get \(l_a\). Also \(1/(\exp(1)\log2)<8/15\), since the elementary lower bounds \(163/60\) and \(56/81\) on its two denominator factors have product greater than \(15/8\).

For an upper binary exponent \(b>-30\), round \(64b\) upward and write this integer as \(64k+i\), \(0\le i<64\). The value \(2^{i/64}\) is upper bounded on the dyadic grid by integer bisection using \(64\)th powers, then multiplied by \(2^k\). For \(b\le-30\) return \(2^{-30}\), also an upper bound. For a nonnegative rational \(x\), the outward square root is \(2^{-24}(1+\lfloor\sqrt{\lfloor2^{48}x\rfloor}\rfloor)\). All upper and lower evaluations therefore bound the true quantities in the required directions.
