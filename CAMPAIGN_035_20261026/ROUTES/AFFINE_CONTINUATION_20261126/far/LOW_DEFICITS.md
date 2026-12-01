# Frequency restriction for two unpredicted literals of a low pair

Fix the same finite noncolliding chart and use the forward maximum anchor \((a,e)\), the full lifted containing exterior \(C\) of normal \(n\) and relative high density \(p>1/2\), and \(d=1-M/2\), \(u=1/2+M/4\). Write \(G=\{y:a\cdot r(y)=e\cdot y\}\) and
\[
 T=\{y:y,y+e\in G,\ r(y)+r(y+e)=n\},\qquad \theta=\Pr(T).
\]
Every quotient point \(\bar x\) has lifts \(x,x+a\). Say that a lift \(x\) disagrees if \(e\cdot\gamma(x)\ne n\cdot x\), regardless of the correlation of this auxiliary test. For each quotient pair with **both** lifts disagreeing and
\[
 v=\gamma(x)+\gamma(x+a)+e\ne0,
\]
one has
\[
 d-s_{\bar x}\ \ge\ \eta_v:=\Pr_y[T,\ v\cdot y=0].             \tag{1}
\]
The condition \(v\ne0\) means the pair is unmatched. In particular it is a low pair wherever it occurs.

For the proof use the raw pair score, which dominates the signed one. The average of the two raw signs is zero unless their two signs are equal. Equality means \((-1)^{v\cdot y}=(-1)^{a\cdot r(y)+e\cdot y}\). Since the left character is balanced and the right sign is negative with probability \(\delta=(1-M)/2\), equality has probability at most \(1/2+\delta=d\). On \(T\) the condition is simply \(v\cdot y=0\). Since \(n\cdot a=0\) and both lifts disagree, their two edge parities against \(e\) agree, so \(e\cdot v=0\). Thus \(T\cap\{v\cdot y=0\}\) is a union of two-point orbits under \(y\mapsto y+e\). The sign at each of the two lifts reverses under this translation on \(T\) by the very definition of disagreement. Its integral over this union is zero. Subtract the probability of the union from the preceding upper bound on equality to obtain (1).

For two distinct nonzero frequencies \(v,w\), the two characters are independent on the full uniform physical input. Thus \(\eta_v+\eta_w\ge\theta-1/4\) by the union bound, since at most one quarter lies in \(\{v\cdot y=w\cdot y=1\}\). Give each counted pair its mass relative to the kernel, or relative to the exterior if it lies there. Let \(b_v\) be the total such mass at frequency \(v\), let \(b=\sum_v b_v\), and put \(b_{\max}=\max_v b_v\), with value zero if \(b=0\). Under \(M\ge89/100\) and \(S>5/8\), combining (1) with the high-only inequality gives
\[
 d+u-2S\ \ge\ \sum_v b_v\eta_v\ \ge\ (\theta-1/4)_+\min\{b/2,b-b_{\max}\}.          \tag{2}
\]
For the first inequality the exterior signed high integral plus \((1-p)d\) is at most \(u\), and the signed kernel mean is at most \(d\). Their sum minus \(2S\) pays both normalized low-deficit integrals. For the second inequality put \(c=(\theta-1/4)_+\). If all \(\eta_v\ge c/2\), the result follows. Otherwise the sole exceptional \(\eta_v=z<c/2\) forces every other \(\eta_w\ge c-z\). The weighted sum is at least \(b_vz+(b-b_v)(c-z)\); its values at \(z=0,c/2\) give the claim.

For example, if \(M\ge19/20\) and \(S\ge251/400\), the spectral claim in RECIPROCAL_SPECTRUM.md gives \(\theta\ge21/50\). Also \(d+u-2S\le3/400\). Hence
\[
 \min\{b/2,b-b_{\max}\}\le3/68 .
\]
In particular, if such pairs have total mass greater than \(3/34\), all but at most \(3/68\) of it has a single common nonzero frequency. This conclusion works without requiring a reverse anchor at \(e\) and does not use a physical weight-two assumption on \(n\). A family with one disagreeing lift per pair or with mostly identical pair frequencies is not excluded by this estimate.
