# A joint orientation consequence

Fix a finite pair of unoriented noncolliding edge maps and choose the orientations on all antipodal input classes on both sides to maximize \(W=\mathbb E AB\). This preserves both raw maps and all their coefficients. For any antipodally invariant sets \(F\) of first-stack inputs and \(G\) of second-stack inputs, simultaneously reverse the column orientation on \(F\) and the row orientation on \(G\). The objective drops by exactly
\[
                         2\mathbb E[AB\,1_{\{1_F\ne1_G\}}]\ge0.
\]
In particular, writing \(a_F(y)=\mathbb E_X[1_F AB\mid y]\), one has
\[
        \mathbb E_Y\min\{a_F(y),a_{F^c}(y)\}\ge0 .
\]
Indeed the first cut inequality gives \(\mathbb E_Y[1_{G^c}a_F+1_Ga_{F^c}]\ge0\). Both \(a_F\) and \(a_{F^c}\) are antipodally invariant functions of \(y\): negating the entire \(Y\) stack reverses each contrast and preserves its product. Choose \(G=\{a_{F^c}<a_F\}\). The resulting condition is global; a restriction to an arbitrary random finite chart need not maximize its own local orientation.

For example take \(F\) to be a full containing exterior and let \(G\) be the anchor agreement event, of mass \(1-\delta\). If the exterior has matched-pair density \(r\), then
\[
             \mathbb E_{X\mid H,Y}[1_G AB]\ge-\delta(1-r/2).
\]
On a rejected \(y\), the raw agreement indicators of the two anchor lifts of each matched pair are opposite. Both contrasts can be nonzero only on a lift with equal row and column cut indicators. Hence on each such pair the mean signed product on a rejected row is at most \(1/2\). The remaining exterior pairs give an upper bound of one, so \(\mathbb E_{X\mid C,Y}[1_{G^c}AB]\le\delta(1-r/2)\). The cut inequality and the equal masses of \(H,C\) imply the claim. This comparison has not been used in the third-target numerical systems.
