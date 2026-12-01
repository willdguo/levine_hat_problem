# Reading triple escape from the physical affine coefficients

26 November 2026. Candidate identity connecting the affine formulation to [small-escape renewal](SMALL_ESCAPE_RENEWAL.md).

For any measurable selector define \(p_f(I)=\Pr(f(Y)\in I)\). Write \(\chi_e(Y)=Y_jY_k\) for a two-element edge \(e=\{j,k\}\), and \(\binom J2\) for the three edges of the physical triple \(J\). The indicator of its monochromatic event is \((1+\sum_{e\in\binom J2}\chi_e)/4\). Thus, without any antipodal assumption,
\[
 e_f=\tfrac34(1-p_f(I))+\tfrac14\sum_{e\in\binom J2}\mathbb E[1_{\{f(Y)\in I\}}\chi_e(Y)]. \tag{1}
\]

Suppose now \(f(Y)\ne f(-Y)\) almost surely. Then \(r(Y)=\{f(Y),f(-Y)\}\) is a physical edge, \(L_i=1_{\{i\in r(Y)\}}\), and \(q^f_{i,e}=\mathbb E[(1-2L_i)\chi_e]\) is the affine coefficient at the singleton position for \(i\) and physical edge \(e\). Evenness of \(\chi_e\) gives \(\mathbb E[L_i\chi_e]=2\mathbb E[1_{\{f=i\}}\chi_e]\); also \(\mathbb E\chi_e=0\). Hence
\[
 e_f=\tfrac34(1-p_f(I))-\tfrac1{16}
 \sum_{i\in I}\sum_{e\in\binom J2}q^f_{i,e}. \tag{2}
\]
Define \(q^g_{j,h}\) on \(X\) likewise. For any collision-free pair, the sum of the eighteen coefficients and the two masses thus decides the escape premise \(e_f+e_g\le1/16\) exactly.

For a one-sided sufficient estimate choose any bijection \(i\mapsto e_i\) from \(I\) onto the three edges of \(J\). Put \(B_i=1_{\{\chi_{e_i}=-1\}}\) and \(\theta_i=\Pr(L_i=1)=2\Pr(f=i)\). Each mixed triangle crosses exactly two edges. By antipodal symmetry,
\[
 2e_f=\mathbb E[1_{M_Y^c}|r(Y)\setminus I|]
 =\sum_{i\in I}\mathbb E[1_{M_Y^c}(B_i-L_i)]
 \le\sum_{i\in I}\Pr(B_i=1,L_i=0).
\]
Each right-hand summand is \(\bigl(1/2-\theta_i+(1-q^f_{i,e_i})/2\bigr)/2\). Therefore finding two triples and edge bijections for which the six downward error probabilities from the two players sum to at most \(1/8\) suffices for the exact renewal upper bound. False positives on monochromatic heads can leave the actual escape equal to zero. A large coefficient at an arbitrary input shift need not be one of these singleton coefficients.

There is also a test using only the first moments from the response formulation. Write \(U_{ij}=\mathbb E[1_{\{f=i\}}Y_j]\), \(G_{ji}=\mathbb E[1_{\{g=j\}}X_i]\). For any \(j,k\in J\),
\[
 U_{ij}-U_{ik}\le 2\Pr(f=i,M_Y^c),
\]
because \(Y_j-Y_k\) vanishes on \(M_Y\). Hence
\[
 e_f\le \frac34-\frac12\sum_{i\in I}\operatorname{range}_{j\in J}U_{ij}.
\]
Consequently, a sum of at least \(23/8\) for these three row ranges and the three transposed \(G\)-row ranges implies the renewal bound with its exact residual. This uses no collision assumption, edge labels or chosen cyclic order. The inequality is sharp for the two saturated cyclic rules, when every range is \(1/2\). No lower bound of \(23/8\) on the range sum for a general maximizing strategy follows.
