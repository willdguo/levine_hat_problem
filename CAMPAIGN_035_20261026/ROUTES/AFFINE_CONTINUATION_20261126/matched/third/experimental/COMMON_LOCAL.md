# Localizing a global comparison through the signed-score band

Assume the dense chart hypotheses and \(t<S\le S_0\) on the **same chart and parameter branch**. In the third milestone the proposed values are \(t=201/320\), \(S_0=1571/2500\). For each four-point exterior square let \(A,L\) be the total signed deficits on highs and lows. Let \(R\) be the sum of three kernel deficits. For \(M\) the maximum, \(d=1-M/2\), \(T=M-d\), \(p=\Pr_C(E)\), the exact score identity is
\[
 \mathbb E R=3\{2d+pT-2S-(\mathbb E A+\mathbb E L)/4\}.
\]
The conditional means of \(A,L,k\) given any two inner generators are the global means of \(A,L,k\), since the common exterior base is uniform independently of the generators. These properties are stated explicitly in `r26-unrestricted.tex` in the main checkpoint.

Suppose a verified global inequality on the chosen branch has the form
\[
 a+4 bp+\rho\mathbb E R+\ell\mathbb E L+\alpha\mathbb E A\le u .
\]
Set \(\eta=S_0\) if \(\rho\ge0\), and \(\eta=t\) otherwise. Substituting the score identity and lowering the resulting left side gives, for **every** inner group \(J\),
\[
\sum_{k=0}^4 [a+bk+\rho(6d+3kT/4-6\eta)-u]P_{J,k}
 +(\ell-3\rho/4)\sum_k L_{J,k}
 +(\alpha-3\rho/4)\sum_k A_{J,k}\le0.
\]
Indeed, the exact global expression after elimination involves only \(S\) and the three common exterior means; substitution of \(\eta\) has the correct sign for the coefficient \(-6\rho\). Replacing those global means by their conditional means and multiplying by \(\Pr(J)\) gives the display, including zero-mass groups. On \(m\le M\le n\), use the smaller of the two endpoint coefficients for each nonnegative count variable.

`common_local.py` can also take a source row of twenty global count and deficit coefficients. It lowers the kernel, low, and high deficit coefficients respectively to their smallest prices on the possibly nonzero counts. It considers every affine supporting line \(a+bk\) below the five count coefficients. Both relaxations preserve the global upper bound; each resulting supporting row then has the required form. Coefficients of any later native columns must be zero. The input units are rationals before the native coefficient scaling. Its `augment` function appends only local rows, without adding any variables.

For example the fixed-line bank yields \(B_2(2p-1)\le h\,\mathbb E A/2+(2\gamma/3)\mathbb E R\) in the case and price domain of the Fano projection. This is already in the required form with \(a=-B_2,b=B_2/2,\rho=-2\gamma/3,\ell=0,\alpha=-h/2,u=0\). It can be localized separately on the very same case. An assertion confined to a particular maximizing-line deficit interval does not transfer to any other interval. In particular, original Fano counts and the maximizing-line sampler are never treated as conditionally uniform within \(J\).

This generalizes the checkpoint's common local deficit bounds and the optional common-mean rows already derived in this campaign. It does not improve an affine upper unless a full exact certificate actually uses it. No additional physical or Fano theorem is assumed by the compiler.
