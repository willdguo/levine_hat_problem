# Conditional triangle comparison at 825/256

The diffuse-case improvement below uses the two predetermined signs on each directed mixed head quarter. Let \(825/256\le\ell<M=13/4\). Under the same common triangle and full/projected error hypotheses as DIFFUSE_LIGHT.md, \(\mathbb EB\le\ell\). This does not address any other chart that may occur above the lower cutoff. The 48 secondary triangles retain the projected estimate since \(3(155/48-825/256)/4=5/1024<13/1536\).

Use \(d=M-\ell\), \(k=13d/32\le K=91/8192\). Choose the split \(R\le1/2\) versus \(R>1/2\). In the first case the concentrated hinge proof gives expectation factor strictly less than one third, since \(mu+r\le R\le1/2\) and \(5/64-6K-1/88=5/45056>0\). The deficit on the equal-sign repair subgroup exceeds the needed \(d/3\), with worst-case margin \(1/96\).

For each correct mixed label, condition its event on the containing quarter of probability \(1/4\). Its conditional mass is \(4w_j\). The entries of its unconditional first-moment column at the two fixed head coordinates are \(+w_j,-w_j\). Every other physical sign remains independent and fair on the quarter. Applying the conditional Jensen argument of DIFFUSE_LIGHT.md to those coordinates gives
\[
 \tfrac12\|v_j\|^2\le w_j^2[1+\log(1/(4w_j))].
\]
Let \(f(t)=t[1+\log(1/(4t))]\) for \(t\in(0,1/4]\). Its derivative is \(\log(1/(4t))\ge0\), so for every heavy label \(f(w_j)\le1/4\). For \(t\le K\) this derivative exceeds three, while \(f(K)<(21/5)K\), since \(3<\log(2048/91)<16/5\). For the lower bound use \(e<11/4\) and \((11/4)^3<2048/91\). The standard series for \(e\) gives \(e\le1+1+1/2+(1/6)/(1-1/4)<11/4\). For the other bound use the positive Taylor sum of \(\exp(16/5)\) through degree eight. Thus every light weight \(w_j\le K-\eta/4\) satisfies \(f(w_j)\le(21/5)K-3\eta/4\). Summing over the heavy mass \(3/4-\eta-R\) and the light mass \(R>1/2\) gives
\[
 S:=\sum_j w_jf(w_j)\le1/16+(21/10)K-(5/8)\eta\le(3/10-\eta)^2 .
\]
Indeed the constant has gap \(1709/409600\) to \(9/100\), and \(5/8>3/5\). As before \(\eta<3d/4<3/10\), so \(w\le U/4+\eta+\sqrt S\le13/128+3/10<\ell/8\), with gap \(13/10240\) at the endpoint. This also proves the claimed triangle implication for every larger cutoff.
