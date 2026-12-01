# Separate raw and oriented marks in the common exterior

Work with the same finite dense chart and normalization as ROOTED_WINDOW.md. On every high exterior point let \(H_x=M-Q_x\ge0\), \(G_x=Q_x-s_x\ge0\). Their sum is the signed high deficit. At count \(k\), write \(Z_k\) for the native graph coordinate representing half the summed raw deficit. Then \(A_k-2Z_k\) is the nonnegative summed \(G\)-deficit. Both marks are functions of the exterior point alone. In particular their unconditioned means agree with their conditional means after fixing the two independent inner generators.

Take a true global cross-group row on the current matrix. Drop nonnegative terms on auxiliary coordinates other than \(P,R,L,A,Z\) and replace each negative such term by its coefficient times the mass of its group. All these auxiliaries lie between zero and group mass by the native residual theorem. This also covers the extra four-high mass, which is bounded by the four-high group mass. Add the resulting scalar coefficient to each count coefficient of the group. The retained variables are nonnegative, so the entrywise minimum of these reduced coefficients over the groups defines a valid global comparison. Denote the resulting count-dependent prices by \(u_k,r_k,l_k,a_k,x_k\), its right side by \(B\).

Let \(\rho\) be the kernel-mark lower price for \(r_k\) from ROOTED_WINDOW.md, and let \(\ell\) be the low-root lower price for \(l_k\). On a high root use the same three-neighbor count law to price \(G\) at \(\gamma\) from \(a_k\), and \(H\) at \(\lambda\) from \(a_k+x_k/2\). Indeed
\[
 a_k A_k+x_k Z_k = a_k (A_k-2 Z_k)+(a_k+x_k/2) 2 Z_k .
\]
No pointwise signed correction of unknown sign is charged at either root. If \(a+4b p_*\) is any verified lower affine price of the unconditional count weight \(u_k\), these replacements give the global inequality
\[
 a+4bp_*+\rho\mathbb E R+\ell\mathbb E L+\gamma\mathbb E A+2(\lambda-\gamma)\mathbb E Z\le B .
\]

Write \(d=1-M/2\), \(T=M-d\), and let \(\eta\) be the upper score endpoint if \(\rho\ge0\), the lower one otherwise. Substituting \(\mathbb E R=6d+3p_*T-6S-3(\mathbb E A+\mathbb E L)/4\) leaves only the common exterior means of \(k,L,A,Z\). Therefore for each kernel group \(J\), after multiplying by its mass, one may impose
\[
 \sum_k [a+bk+\rho(6d+3kT/4-6\eta)-B]P_{J,k}
 +\left(\ell-\tfrac34\rho\right)\sum_k L_{J,k}
 +\left(\gamma-\tfrac34\rho\right)\sum_k A_{J,k}
 +2(\lambda-\gamma)\sum_k Z_{J,k}\le0.
\]
The coefficient on each count is affine in \(M\), so the minimum of its two endpoint values is safe. The coefficients on impossible coordinates \(L_{J,4}\) and \(A_{J,0}\) may be set to zero. The implementation takes exact floors in the existing native integer units on nonnegative variables. Every conditioning on a marked count in the first step occurs in the global sampler, before transferring the resulting common exterior totals. Zero group mass and repeated positions are included. This comparison is enabled by the optional cross-rooted method in cross_local.py.

The less expensive rich-rooted method appends the density moment, marked-tail, raw charge, common-budget, and kernel-covariance inequalities documented in M05's FAR_DEPENDENCIES.md and far/third/KERNEL_COVARIANCE.md to the previous oriented matrix. All antecedents hold here, since \(M\in[.85,.865]\), \(p_*\ge1/2\), \(t=157/250>5/8\), and \(6-.865-8t>0\). It includes the global linear thinning row \(S-\mathbb Ek/16\le501/1000\). The original raw and signed columns and the versioned builders are supplied by families.py.
