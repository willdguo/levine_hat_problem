# The common exterior deficit and the average kernel score

For a fixed kernel pair put \(R=3(d-K)\), the sum of its three deficits. Under \(S>t>5/8\) on the present band the high-only estimate gives
\[
 s=\mathbb E(L+A)-4(\theta-1/2)(M-d)\ge0,
\]
where \(\theta\) is the true high density. For every fixed kernel pair the conditional mean of \(L+A-(k-2)(M-d)\) equals \(s\), since each of the four exterior positions is uniform under translation of its common base. The exact signed-score decomposition yields
\[
 s+4\mathbb E R/3=6-M-8S\le c:=6-m-8t.
\]
Thus \(0\le s\le c\), \(0\le\mathbb E R\le3c/4\), and \(s\mathbb E R\le c\mathbb E R-4(\mathbb E R)^2/3\).

A kernel group \(B\) uses a score bin \([\ell,h]\), with
\(a_-=\max(0,3(1-n/2-h))\le R\le a_+=3(1-m/2-\ell)\) throughout that group. Write \(P_B=\Pr(B)\), \(R_B=\mathbb E[1_B R]\), and \(T_B=sP_B\). Then
\[
 sR_B\ge a_- T_B,\qquad sR_B\ge a_+T_B+c(R_B-a_+P_B).
\]
The second inequality applies \(c-s\ge0\) to the upper endpoint of \(R\). The actual \(T_B\) has the following lower bound on the closed coefficient rectangle:
\[
 T_B\ge B_B:=\sum_k\big(L_{B,k}+A_{B,k}-\max_{x\in\{m,n\}}(k-2)(3x/2-1)P_{B,k}\big).
\]
Use \(B_B\) in either inequality, choose one on each group, and add. If \(F\) is the resulting linear lower bound on \(s\mathbb E R\), then for every real \(z\),
\[
 F+(8z/3-c)\mathbb E R\le4z^2/3,
\]
by \((\mathbb E R-z)^2\ge0\). The builder `common_budget.py` uses nine rational \(z\)'s and four valid choices of the groupwise lower bounds. These are cross-group rows with the original variables. They do not impose an independent product law on the four exterior positions after fixing their kernel directions.
