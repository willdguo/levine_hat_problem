# A one-sided test using six first moments

Fix physical triples and an opposing pair of cyclic rules as in [three-hat stability](THREE_HAT_STABILITY.md). Keep the original selectors on monochromatic heads when defining the reference rules \(f_0,g_0\). Write \(h_f,o_f\) for the unconditional probabilities that on a mixed observed head Alice disagrees with \(f_0\) by choosing another head label or an outside label, respectively; put \(m_f=h_f+o_f\), \(w_f=h_f/2+o_f/4\). Use the same notation for Bob. If \(m_f\le5/64\) then, against every measurable Bob,
\[
       u(f,g)\le 3/8+u'/16,
\]
where \(u'\) is the actual residual correlation on two monochromatic heads. The same holds with the players exchanged.

The mixed second difference in that proof is
\[
 D=\mathbb E[(X_{f(Y)}-X_{f_0(Y)})(Y_{g(X)}-Y_{g_0(X)})].
\]
The two unilateral losses are at least \(w_f,w_g\), and \(D\le4m_fm_g\). We also have \(D\le C=2h_f+5o_f/4\). Indeed both heads must be mixed for a nonzero product. If this product is strictly positive, both selected signs change and the two reference selected signs have positive product. For fixed mixed \(Y\), exactly five of the eight possible \(X\)-head words are mixed with positive reference product. To check this, cyclically relabel so that the observed head in cyclic order is \((+, -, t)\), with \(t=\pm1\), and \(f_0\) chooses index zero. For the six mixed \(X\)-words the unique index \(s\) with \(X_s=+,X_{s-1}=-\) takes each value twice. At \(s=0\) the reference product is always positive, at \(s=1\) it is always positive, and at \(s=2\) exactly one of the two values of \(X_0t\) is positive. If \(f(Y)\) is outside the head, the extra \(X\) sign differs from the reference sign with probability \(1/2\) conditional on the head. Thus the positive contribution is at most \(4(5/8)(1/2)=5/4\) per unit of outside mismatch. For a wrong head label a difference of its two fixed physical signs occurs with probability \(1/2\) over \(X\), giving at most two per unit of head mismatch.

If \(m_f\le1/16\), then \(4m_fm_g\le m_g/4\le w_g\). Otherwise, maximizing \(\min(4m_fm_g,C)-m_g/4\) over nonnegative \(m_g\) gives at most \(C(1-1/(16m_f))\). For \(m_f\le5/64\) this is at most \(C/5\le w_f\), since \(C/5=2h_f/5+o_f/4\). Hence \(D\le w_f+w_g\) throughout the asserted interval. Substitution into the exact second-difference expansion proves the assertion.

Now put \(F_{ij}=\mathbb E[1_{\{f(Y)=i\}}Y_j]\). On a mixed \(Y\)-head \((j_0,j_1,j_2)\) the canonical choice is \(i_k\) at the unique transition \(Y_{j_k}=+,Y_{j_{k+1}}=-\), with subscripts modulo three. In the contrast
\[
 C_f=\sum_{k=0}^2 (F_{i_kj_k}-F_{i_kj_{k+1}}),
\]
a correct mixed choice contributes two, another choice contributes zero or minus two, and every monochromatic input contributes zero. Consequently \(m_f\le(3/2-C_f)/2\). In particular \(C_f\ge43/32\) suffices for the displayed renewal bound. If \(U=4V_2-1>2/5\), every optimizing pair satisfies \(C_f<43/32\) for every ordered pair of physical triples, and the counterpart for \(g\). Indeed \(3/8+U/16<U\) in that case. This constraint involves six entries from just one player's raw moment matrix; it does not supply the missing triples for an unrestricted optimizer.
