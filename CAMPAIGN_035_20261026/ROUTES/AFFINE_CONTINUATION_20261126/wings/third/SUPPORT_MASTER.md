# A native support inequality from an existing exact dual

Fix a reconstructed native LP system on a coefficient–density box. Let its vector of global variables be \(X\), including the signed-score coordinate \(S\). The native linking equalities identify the remaining global variables with sums of the group-local variables and tag masses. Given any valid nonnegative local and cross multipliers plus any signed linking prices \(v\), the native proof bounds the local residuals by their maximum group cost. The group count masses sum to one. Thus, with zero inserted at the \(S\) coordinate of \(v\), the combination proves
\[
 v\cdot X\le C(v),
\]
where \(C(v)\) is the sum of the cross right sides and the maximal local residual after the native denominator normalization. This step uses no global-row multipliers.

There is no need to duplicate the detailed group residual arithmetic. Give the unchanged native checker this same local/cross/link certificate and an empty global dual. Its answer equals
\[
  C(v)+1+\sum_j c_j(-v_j)_+,
\]
where \(c_j\) are its global variable caps: 1 for count masses, 30 for kernel deficits, 40 for exterior deficits, and 1 for its score and all other global variables. The score coefficient contributes 1, since \(v_S=0\). Subtraction therefore extracts the exact right side. The extractor additionally checks that adjoining this one support with multiplier one to the original global dual recovers its original bound exactly.

One may now insert finitely many such supports into a small master containing the original global native rows and the five-variable Fano inequalities in `FANO_AUX.md`. For objective \(c\), nonnegative bounded variables \(x_j\le u_j\), constraints \(Ax\le b\), and nonnegative rational multipliers \(w\), the exact upper is
\[
 w^Tb+\sum_j u_j(c_j-(w^TA)_j)_+.
\]
This is direct weak duality with a box residual. The new fixed-line variables retain their proved caps. Stronger, branch-specific native group rows may be included at support extraction time if those rows and their horizons are reconstructed on the same branch. Supports from an unconditioned native box may be reused on every subbranch within that box.

When only native support rows are added, the small master certificate need not be included in the delivered proof. If it prices supports \(v_i\cdot X\le C_i\) by nonnegative rationals \(\beta_i\), combine their signed linking, local inequality and cross-inequality multipliers using the same \(\beta_i\), retaining the master's original global-row multipliers. Clear the exact denominators. Every residual charge is positively homogeneous and subadditive, so the full native check of the resulting integer tuple is at most the master bound. The implementation checks this inequality explicitly and relies only on the final full-system price for acceptance.
