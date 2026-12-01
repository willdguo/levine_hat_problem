# Conditional inequalities for the dense exterior sampler

Use the hypotheses and notation of `PROOF.md`. Let \(c_k\) be the probability of one of the six physical structural squares with exactly \(k\) numerical highs on the four exterior points. Every exterior point on such a square is genuinely matched, including its numerical lows. Here \(k\in\{2,3,4\}\); no assumption on structural squares with at most one high is needed. Write \(A\) for the total high signed deficit on the four exterior points. Write \(L_k\) for the **unconditional expectation** of total low signed deficit on squares with high count \(k\), including all types. Then \(\mathbb EA/4=\int_E(M-s)\). Each deficit is nonnegative.

For \(z\in[1/2,1]\), define the archived rooted and unconditional structural probabilities' upper bounds by
\[
 R(z)=\begin{cases}3(1/16+(z-1/2)^2),&z\le3/4,\\3(z-1/2)/2,&z\ge3/4,\end{cases}
 \qquad
 P(z)=\begin{cases}z R(z),&z\le3/4,\\3z^3(2z-1)/(7z-3),&z\ge3/4.\end{cases}
\]
Their two definitions agree at \(3/4\). Both functions are nondecreasing. For \(0\le\eta\le1\), put \(z=p+\eta(r-p)\).

**Matched-density and marked-deficit cuts.** In addition to the density ceiling (3), the following bounds hold:
\[
\begin{aligned}
 \sum_{k=2}^4\eta^{4-k}c_k&\le P(z),\\
 \sum_{k=2}^4(k/4)\eta^{4-k}c_k&\le pR(z),\\
 (2\eta c_2+c_3)/4&\le(r-p)R(z),\\
 \eta c_2+c_3/2&\le\eta L_2+L_3+4R(z)B_*,
 \quad B_*:=5/8-pM+\mathbb EA/4-(1-p)\delta .                  \tag{4}
\end{aligned}
\]
The last estimate retains payoff information about the physical lows. By (2) of `PROOF.md`,
\[
  G_{\rm low}:=\int_{D\setminus E}(s-\delta)_+\le B_* .
\]
Indeed high raw scores exceed \(d>\delta\) and dominate their signed scores, so their contribution to the integral in (2) is at least \(p(M-\delta)-\mathbb EA/4\).

**Proof.** Keep all numerical highs marked, and add each other genuinely matched point independently with probability \(\eta\). Its marked density has limiting value \(z\). In the fixed-initial-set structural comparison, the bound for a marked base is \(R\) of the marked density and the full probability upper bound is \(P\). Those comparisons use the algebraic tests for a matched point, with base classes defined by its third hat and the true lift triangles. They do not apply to arbitrary unmarked physical assignments. For this random extension every added point is genuinely matched. A structural square counted by \(c_k\) therefore survives as an all-marked structural square with probability \(\eta^{4-k}\), when its four points are distinct. Dropping all counts outside \(2,3,4\) gives the first comparison. Rooting at a numerical high gives the second. Rooting at one of the \(4-k\) matched lows and marking that root by force, the remaining low points contribute \(\eta^{3-k}\). The distribution of the other sampled points is the rooted distribution of the archived comparison. Summing over the roots and using the matched-low mass \(r-p\) proves the third inequality.

For the fourth, weight each forced low root by \((s_x-\delta)_+\). The rooted estimate bounds the expected sum of its four weights on retained squares by \(4R(z) G_{\rm low}\). On every matched low, \((s_x-\delta)_+\ge (d-\delta)-(d-s_x)=1/2-(d-s_x)\). Thus at count two the expected summed weight on structural squares is at least \(c_2-L_2\), and at count three it is at least \(c_3/2-L_3\). Multiply the first estimate by \(\eta\) and add the second to obtain (4).

Here is a way to take the limiting marking argument in a finite chart. Adjoin \(b\) ignored independent binary input coordinates and use the lifted assignments, anchor, and exterior. This keeps \(M,p,r,S\), the signed deficits, and the distribution of physical types on the original coordinates unchanged. The exterior sampler now repeats a full point with probability at most \(6\cdot2^{-b}\), also conditional on a chosen root. Each of the three distinct differences of formal positions has a uniform \(b\)-bit part. The additional colors are independent across distinct full exterior quotient points. The empirical marked density has variance at most the reciprocal of the number of padded exterior quotient points, also with one point forced into the marked set. Its mean differs from \(z\) by at most that reciprocal when forcing a point. The continuity and boundedness of \(P,R\) on \([1/2,1]\) justify passing to the limit in the upper bounds. The original signed deficits are bounded independently of \(b\). The formulas at \(\eta=0,1\) are the continuous polynomial limits, equivalently direct markings with all or none of the matched lows included. The rooted calculation is the same as the extension at the end of the checkpoint chapter `r27-component-charge.tex`, with the matched-low mass kept explicitly.

**A local conditional cut.** Fix the two inner kernel generators and any inner-data event of positive mass, denoted by \(J\). For each of the four formal exterior positions its conditional distribution is uniform in \(C\), since its random translate is uniform and independent of these data. The mean high deficit and the mean low deficit are individually constant across inner-data events. Write \(L\) for the total low deficit in the square and \(c_{k\mid J}\) for the conditional structural masses. The number of matched lows on a square is at least \(2\) on the structural count-two event and at least \(1\) on the structural count-three event. Thus
\[
 \mathbb E[A+L\mid J]\ge 4pM+4(1-p)\delta-5/2+c_{2\mid J}+c_{3\mid J}/2 .  \tag{5}
\]
Indeed the conditional sum over matched lows of \((s-\delta)_+\) is at most \(4B_*\) and is at least \(c_{2\mid J}+c_{3\mid J}/2-\mathbb E[L\mid J]\). No high-coordinate property is being used on a numerical low. The corresponding inequality for a zero-mass event follows directly in unnormalized mass variables, with both sides zero.

**Interval form.** For a coefficient interval \([m,n]\), exterior high-density interval \([p_0,q]\), score hypothesis \(S>t\ge5/8\), and an available bound \(d-K_*\ge y_0\), put \(r_0=\min(1,17/4-m-4t-2y_0)\). If \(r_0<p_0\), the rectangle is excluded. Otherwise use the argument \(z_0=(1-\eta)\min(q,r_0)+\eta r_0\) in \(R,P\); use \(r_0-p_0\) and \(\min(q,r_0)\) for the mass upper bounds on the right. For (4), replace \(5/8-pM-(1-p)\delta\) by its maximum over the four corners of the parameter rectangle, since it is bilinear. For an actual feasible point \(B_*\ge0\), so replacing \(R\) and this additive constant by upper bounds preserves the inequality, even if the corner constant is negative.

For example take \(m=171/200\), \(n=4281/5000\), \(p_0=103/128\), \(q=13/16\), \(t=1571/2500\), and \(y_0=0\). Then \(r_0=4407/5000\). The \(\eta=0\) weighted-low row gives
\[
 c_3/2\le L_3+\tfrac{15}8\bigl(\mathbb EA/4-3951/51200\bigr).
\]
The corresponding mass-only comparison gives \(c_3\le18411/128000\); replacing \(r_0-p_0\) by \(1-p_0\) gives only \(c_3\le375/1024\). These are rational row comparisons, not a new unrestricted ceiling.

**Premises on main.** The genuine matching of all four exterior assignments on the six structural orbits is the physical statement in `r27-component-charge.tex`. The same chapter gives the random-mark extension and the rooted formulas with high and low bases. The rooted bound is Lemma `lem:r27-structural-triples` and the unconditional bound at density at least \(3/4\) is Lemma `lem:r27-structural-paths`. These are in the affine checkpoint identified in `PROOF.md`.
