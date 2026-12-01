# Localizing global count prices after marking a kernel or exterior position

Let the coefficient and density rectangles be \(m\le M\le n\) and \(p\le\theta\le q\), with \(p\ge1/2\). Let \(t=157/250\) and take the representative with \(t<S\le S_0\) from [the score-window construction](STRONGER_ROWS.md). Put \(d=1-M/2\) and \(T=M-d\). In the global sampler, independent uniform kernel elements \(h,b\) and an independent uniform exterior point \(x\) give the formal exterior square \(x,x+h,x+b,x+h+b\). Let \(k\) count its high points. All multiplicities in the square and its three kernel directions are retained.

Suppose a valid global row, after eliminating the score and later mass coordinates with their endpoints, has count prices \(v_k\) and signed-deficit prices \(r_k,\ell_k,a_k\) on \(R_k,L_k,A_k\), respectively. The main improvement is to bound the expected price of a nonnegative marked deficit by conditioning on its defining input. The following computations apply to the **unconditional** square sampler. Write \(\Delta u_j=u_{j+1}-u_j\).

**Kernel mark.** Conditional on one of the three kernel directions taking a fixed value \(h\), the square consists of two independent exterior pairs of the form \(y,y+h\). For the first sampled direction use the pair bases \(x,x+b\). For the second interchange \(h,b\). Given their sum, use \(x,x+h\) as the pair bases; \(h\) is then still uniform and independent of \(x\). The assertions also hold for a zero marked direction. Let \(z=\mathbb E_y1_E(y)1_E(y+h)\). It lies between \(2\theta-1\) and \(\theta\). The generating polynomial of one pair count is \(1+2\theta(s-1)+z(s-1)^2\). Squaring this polynomial and pricing its coefficients gives
\[
 f_r(\theta,z)=r_0+4\theta\Delta r_0+2z\Delta^2 r_0+
 4\theta^2\Delta^2r_0+4\theta z\Delta^3r_0+z^2\Delta^4r_0.
\]
Let \(\rho\) be its minimum over \(p\le\theta\le q\), \(2\theta-1\le z\le\theta\). Multiplying the conditional bound by the nonnegative kernel deficit of that very \(h\), then averaging and summing the three formal directions, gives \(\sum_k r_kR_k\ge\rho\sum_kR_k\). Each of the four edges of the density-overlap trapezoid requires minimizing one univariate quadratic. An interior minimum occurs at a stationary point. If the Hessian is singular, a nonempty stationary affine subspace either is the whole plane or meets the boundary at the same value. The degenerate cases \(p=q\) and \(p=q=1\) are included by evaluation on the edges.

**Exterior mark.** Conditional on one specified exterior root \(x\), the three other positions have uniform pairwise independent marginals. Indeed the two free kernel variables sample the first two neighbors independently, and the third neighbor is their sum translated by \(x\). By symmetry this holds at any of the four positions. Write \(j\) for the number of high neighbors and \(\gamma_x\) for the probability that all three are high. Their count probabilities, starting at \(j=0\), are
\[
 1-3\theta+3\theta^2-\gamma_x,\quad
 3\theta-6\theta^2+3\gamma_x,\quad
 3\theta^2-3\gamma_x,\quad \gamma_x .
\]
Since \(1/2\le\theta\le1\), nonnegativity gives
\(2\theta^2-\theta\le\gamma_x\le1-3\theta+3\theta^2\).
For a low root let \(u=(\ell_0,\ell_1,\ell_2,\ell_3)\), and for a high root let \(u=(a_1,a_2,a_3,a_4)\). The respective global count is \(k=j\) or \(k=j+1\). Its conditional expected price on that mark is
\[
 f_u(\theta,\gamma_x)=u_0+3\theta\Delta u_0+3\theta^2\Delta^2u_0+\gamma_x\Delta^3u_0.
\]
For nonnegative \(\Delta^3u_0\) use the lower endpoint for \(\gamma_x\), and otherwise use the upper endpoint. Minimizing the resulting quadratic over \([p,q]\) gives \(\ell\) and \(a\) in the two respective cases. The pointwise low or high deficit is a nonnegative function of the marked position. Multiplication by this mark, followed by averaging and summing the four roots, yields \(\sum_k\ell_kL_k\ge\ell\sum_kL_k\) and \(\sum_ka_kA_k\ge a\sum_kA_k\). Empty low or high populations give a zero contribution directly.

**Count mass.** Globally any three of the four exterior points are independent uniform points. Write \(\tau=P_4\). Then
\[
 \sum_k v_kP_k=v_0+4\theta\Delta v_0+6\theta^2\Delta^2 v_0
        +4\theta^3\Delta^3v_0+\tau\Delta^4v_0.
\]
We have \(\tau\le\theta^3\), and \(\tau=\mathbb E_h z_h^2\ge(\mathbb E_hz_h)^2=\theta^4\). Substitution according to the sign of \(\Delta^4v_0\) gives a lower polynomial \(G(\theta)\). For any rational slope \(B\), a lower bound for \(G(\theta)-4B\theta\) over \([p,q]\) is obtained by taking the minimum Bernstein coefficient over each half of the interval and then the smaller of these two minima. The Bernstein basis is nonnegative and sums to one. The constant \(\min_k(v_k-Bk)\) is also a valid lower bound for the actual expected price after deducting \(4B\theta\). Taking the greater of those two lower bounds supplies \(C\) such that \(C+4B\theta\le\sum_k v_kP_k\). Each selected slope is independently valid.

**Transfer to each group.** The preceding bounds lower the left side of the original global row. If its upper side is \(u\) in the same units, they give
\[
 C+4B\theta+\rho\,\mathbb E R+\ell\,\mathbb E L+a\,\mathbb E A\le u .
\]
The checkpoint identity \(\mathbb E R=3(2d+\theta T-2S-(\mathbb E L+\mathbb E A)/4)\) eliminates the global kernel sum. Put \(\eta=S_0\) when \(\rho\ge0\), and \(\eta=t\) otherwise. The resulting relaxed expression depends only on the common means of the exterior count and the two exterior totals. Given any fixed inner group \(J\), each exterior position is still marginally uniform since the common base point is independent of the inner generators. These are therefore also its three conditional means. Multiplying by \(\Pr(J)\) gives
\[
 \sum_{k=0}^4\left[C+Bk+\rho(6d+3kT/4-6\eta)-u\right]P_{J,k}
 +(\ell-3\rho/4)\sum_kL_{J,k}
 +(a-3\rho/4)\sum_kA_{J,k}\le0 .
\]
This also holds on a null group. Take the smaller endpoint value in \(M\) of each affine count coefficient. The observed program uses integer matrix units throughout this projection, so taking the floor of each output coefficient rounds outward once.

From the original oriented central system, the level is `rooted_window.augment(system, mode, m, n, p, q, level='rooted-window')`. It reconstructs the frozen parent window, then appends the displayed rows. To apply just the additional comparisons to another already proved parent on the *same branch*, use `rooted_window.append(system,m,n,p,q)` with matching window choice. The program's exact self-check runs as `python3 -B rooted_window.py`. It tests all 163 subsets of the binary three-space having density at least one half, signed coefficient vectors, both point and widened intervals, and every kernel and exterior root.
