# Conditional pair correlations of an exterior mark

The native conditional-square variance (`r26-square-variance.tex`) prices the low indicator against itself. Here one factor may be the raw high deficit, signed deficit or signed correction. The relation below couples the distribution of a marked pair count across the inner groups to the actual two-against-two and monochromatic four-point masses of that mark. No assumption of independent exterior points conditional on the full inner plane is used.

Let \(D\) be one exterior color (high or low), \(B\) either exterior color, and \(f\) a function supported on \(D\) with \(0\le f\le1\). The measures are normalized on the exterior \(C\). For any \(\lambda\in\mathbb R\) put \(g=f-\lambda1_D\) and \(\beta=\Pr_C(B)\). On the ordered square \(x_1=b,x_2=b+v,x_3=b+w,x_4=b+v+w\), define the conditional marked-neighbor count
\[
 U(I)=\tfrac1{12}\mathbb E_b\sum_{i\ne j}g(x_i)1_B(x_j),\qquad I=(v,w).
\]
For \(a_h=\mathbb E_xg(x)1_B(x+h)\), each nonzero formal direction occurs four times in the ordered-pair sum. Thus \(U(I)=(a_v+a_w+a_{v+w})/3\). The three directions are pairwise independent and uniform, including zero and repetitions in the sampling. With \(\mu=\beta\mathbb E_C g\),
\[
  3\operatorname{Var}U=\mathbb E_h a_h^2-\mu^2 .                        \tag{1}
\]

Let \(W_j=\mathbb E[1_{k=j}\sum_i f(x_i)]\) and \(P_j=\Pr(k=j)\). Define \((j,c,d)=(4,4,1)\) for \(B=D=\mathrm{high}\), \((0,4,1)\) for \(B=D=\mathrm{low}\), and \((2,12,6)\) otherwise. Then
\[
                  \mathbb E_h a_h^2\le (1-2\lambda)W_j/c+\lambda^2P_j/d.       \tag{2}
\]
Indeed, sampling two independent base points for one uniform direction makes the four inputs uniform on the ordered quadruples summing to zero. Their law is invariant under permutations. Write \(a_h=a_h(f)-\lambda a_h(1_D)\). In \(\mathbb E_h a_h(f)^2\), replacing one factor \(f(x')\) by \(1_D(x')\) is an upper bound, since all its other factors are nonnegative. The resulting expression, also exactly the mixed moment \(\mathbb E_h a_h(f)a_h(1_D)\), is \(W_j/c\). When \(D=B\), sum over the four possible roots of an all-one-color square. When \(D\ne B\), one specified high/low companion must have color \(D\) at its designated position among the other three; by symmetry this contributes one third of the mass after fixing the root. The corresponding unmarked second moment is \(P_j/d\): on a two-high square a specified pair of positions has both designated colors with probability \(1/6\). These statements include repeated sampled inputs. Expanding the square proves (2) also for negative \(\lambda\), since only the coefficient-one square term was bounded.

Let \(J_i\) be any partition determined by the sampled inner generators, let \(m_i=\Pr(J_i)\), and put \(V_i=\mathbb E[1_{J_i}U]\), \(B_i=\mathbb E[1_{J_i}\sum_lg(x_l)]/4\). Translation gives \(B_i=m_i\mathbb E_Cg\). The term \(V_i\) has coefficients \((b_k-1_{D=B})/12\) multiplying the unnormalized total shifted mark \(W_{i,k}-\lambda d_kP_{i,k}\); \(b_k,d_k\) denote the numbers in the respective colors. For any rational group tangents \(t_i\) and global tangent \(z\), (1), (2), and the two square inequalities \((U-\mu-t_i)^2\ge0\), \((\mu-z)^2\ge0\) give the cross-group row
\[
 \sum_i\bigl[6t_iV_i+\beta(2z-6t_i)B_i-3t_i^2m_i\bigr]
 -(1-2\lambda)W_j/c-\lambda^2 P_j/d\ \le z^2.                        \tag{3}
\]
Empty groups contribute zero. Every native coefficient is affine in the true density, so taking its smaller value at the two interval endpoints, then rounding down, preserves (3). This endpoint choice is made after expanding the shifted marks into native nonnegative columns.

The builder `marked_variance.py` implements (3) as extra cross-group rows and introduces no new variables. It accepts `low` for \((d-s)/(5-m/2)\) on lows, `high` for \((M-s)/(4+n)\) on highs, `raw` for \((M-Q)/(3n/2-1)\) on highs, and `correction` for \((Q-s)/4\) on highs. Here \(m,n\) are the coefficient endpoints. The last two use the raw native columns, checked in `../../RAW_ROOTED_DEFICITS.md`, and require a compatible detail. Choosing a tangent by LP separation is optional. An input to `augment` is a list of tuples \((\text{mark}, D=B,\lambda,z,(t_i)_i)\). `separate` suggests exact rational tangents using a provisional primal's local vectors; it performs no optimization. Full-matrix exact dual replays remain necessary for a bound.

The indicator-only specialization is an existing comparison. The global rooted lex bounds control \(W_j\) but do not use \(V_i\) separately by group. The kernel/exterior covariance compares a kernel-score mark against a common exterior mean, whereas (3) prices a two-position exterior mark whose conditional mean can change with the sampled directions. No improvement of an upper bound has been established from these rows.

In the special case of a high-supported mark with cap \(c>0\) in its original units, use low neighbors, \(\lambda=0\) and discard the nonnegative variance in (1). This gives the concrete lower comparison \(W_2\ge 12(1-p)^2(\mathbb E_C w)^2/c\). When \(c=0\) the mark vanishes. It prices a lower moment even when the existing rooted lex upper bounds have slack.

The optional discovery method `separate_best` also chooses the polarization price without an LP. At a density midpoint write \(u_i=V_i(f)-\beta B_i(f)\) and \(v_i=V_i(1_D)-\beta B_i(1_D)\). With optimal tangents on each positive-mass group and \(z=\beta\mathbb E_Cg\), the midpoint separation score is
\[
 3\sum_{i:m_i>0}(u_i-\lambda v_i)^2/m_i+
 \beta^2(\mathbb E_C f-\lambda\Pr_C D)^2-(1-2\lambda)W_j/c-\lambda^2P_j/d.
\]
It is quadratic in \(\lambda\). On a bounded discovery interval, test the endpoints and, when concave, its stationary point. Only the returned rational \(\lambda,z,t_i\) and the endpoint-rounded row (3) enter the proof.
