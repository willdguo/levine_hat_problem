# A quantitative inequality around the cyclic three-hat strategy

26 November 2026. Candidate analytical lemma. The unrestricted upper bound remains open.

Let \(X,Y\) be independent countably infinite arrays of independent fair signs, and write \(T(f,g)=\mathbb E[X_{f(Y)}Y_{g(X)}]=4v(f,g)-1\). Fix ordered triples of distinct physical coordinates \(I=(i_1,i_2,i_3)\) in \(X\) and \(J=(j_1,j_2,j_3)\) in \(Y\). Indices of a triple are cyclic. Let \(M_X,M_Y\) denote their respective monochromatic events. Define \(f_0=f\) on \(M_Y\). On \(M_Y^c\) let \(f_0=i_r\) at the unique transition \(Y_{j_r}=+1,\ Y_{j_{r+1}}=-1\). Define \(g_0=g\) on \(M_X\). On \(M_X^c\) let \(g_0=j_s\) at the unique transition \(X_{i_s}=+1,\ X_{i_{s-1}}=-1\). These modifications leave each selector free to look ahead or return to the head on its monochromatic branch.

Write \(h_f=\Pr(f\ne f_0,\ f\in I)\), \(o_f=\Pr(f\ne f_0,\ f\notin I)\), \(m_f=h_f+o_f\) and \(w_f=h_f/2+o_f/4\). Use the corresponding definitions with \(g,J\) on the other side. Let \(T'\) be the conditional expectation of the selected-sign product on \(M_X\times M_Y\). Identifying each triple to one coordinate gives two independent fair arrays under this conditional law. Collapsing selected head labels and retaining every other choice makes \(T'\) an admissible residual payoff.

**Lemma.** For any measurable \(f,g\),
\[
 T(f,g)\le \frac38+\frac{T'}{16}-w_f-w_g+4m_fm_g. \tag{1}
\]

**Proof.** For fixed \(x\), the response score at \(j\) against \(f_0\) is \(a_j(x)=\mathbb E_Y[x_{f_0(Y)}Y_j]\). Write \(H(x)=\mathbb E_Y[1_{M_Y}x_{f(Y)}Z]\), where \(Z\) is the common head sign on \(M_Y\). Each transition occurs on a pair of opposite specified signs, with the third sign free. Thus
\[
 a_{j_s}(x)=\frac{x_{i_s}-x_{i_{s-1}}}{4}+H(x).
\]
If \(j\notin J\), the mixed-head contribution vanishes by independence of \(Y_j\) from the three transition events. Its monochromatic contribution differs from \(H(x)\) by at most
\[
 \mathbb E[1_{M_Y}|Y_j-Z|]=1/4.
\]
This bound holds even when the original selector uses \(Y_j\) on \(M_Y\).

For \(x\in M_X^c\), the \(g_0(x)\) score exceeds both other head scores by at least \(1/2\), and every outside score by at least \(1/4\). Integrating gives \(T(f_0,g_0)-T(f_0,g)\ge w_g\). Exchanging the roles and reversing the cyclic ordering gives \(T(f_0,g_0)-T(f,g_0)\ge w_f\).

On \(M_X^c\), the winning response score is \(1/2+H(x)\). The odd function \(H\) has zero integral there, so this branch contributes \(3/8\). On \(M_X\times M_Y^c\) the selected \(X\) sign is the common \(X\)-head sign, and for every fixed \(x\), each \(Y_j\) integrates to zero on \(M_Y^c\) by antipodal symmetry. The double-monochrome event has probability \(1/16\). Consequently \(T(f_0,g_0)=3/8+T'/16\).

The exact mixed difference of the four payoffs is
\[
 T(f,g)-T(f,g_0)-T(f_0,g)+T(f_0,g_0)
 =\mathbb E[(X_{f(Y)}-X_{f_0(Y)})(Y_{g(X)}-Y_{g_0(X)})].
\]
The product is at most four and is zero unless both inputs disagree with their cyclic rules. Those two disagreement events concern independent arrays and have joint probability \(m_fm_g\). Combining these bounds proves (1). All score integrals are bounded. The argument also applies to unequal strategies, ties on the monochromatic branches and choices with infinite range.

**Consequences.** Whenever \(4m_fm_g\le w_f+w_g\), the original pair has value at most \(21/64+V_2/16\). A sufficient condition is \(16m_fm_g\le m_f+m_g\), including either \(m_f,m_g\le1/8\) jointly or \(\min(m_f,m_g)\le1/16\). For the joint condition, \(16m_fm_g\le2\min(m_f,m_g)\le m_f+m_g\). The repository checkpoint \(V_2\le11257/32000\) gives the restricted bound \(179257/512000=0.350111328125\). On the level of the supremum the conditional bound is exact, since imposing \(m_f=m_g=0\) embeds any residual pair by replacing one coordinate on each side by a triple. The active rule supplies the \(3/8\) contribution, and on the two monochromatic branches the given selectors on the quotients are used, with a fixed representative for a selected collapsed label.

If \(V_2>7/20\), a maximizing pair must therefore fail \(4m_fm_g\le w_f+w_g\) for **every** choice of opposing ordered triples, because \(21/64+V_2/16<V_2\). This conclusion can also be applied without assuming attainment to pairs of value above \(21/64+V_2/16\). No proof that every such pair admits a favorable triple is known from this argument. Small escape alone need not imply small mismatch with a prescribed cyclic rule.

**The five-hat witness.** The S5 table at the November 19 checkpoint satisfies the cyclic rule on the physical triples \(I=(1,3,5)\), \(J=(1,5,3)\). For each of the three transitions, fixing its two signs to \(+,-\) leaves eight patterns, on all of which the table outputs the prescribed label. Reversing the order on the other side gives the same selector. After identifying hats \(1,3,5\) to \(*\), the residual outputs at the six mixed patterns \(001,010,011,100,101,110\), in coordinate order \((*,2,4)\), are \(2,4,2,*,*,4\). This is the next cyclic rule with \(I'=(*,4,2),\ J'=(*,2,4)\). The two remaining patterns pass to the next five-hat block. Thus this example attains equality at both successive head reductions, including the returns to the collapsed head.

The baseline head-escape quotient is in \(\texttt{CANDIDATES/HEAD_ESCAPE_QUOTIENT_v1/PROOF_v1.md}\). Its escape charge is linear in the smaller escape probability. Equation (1) retains a signed first-order loss in each player's departures and charges a gain only at simultaneous departures. The transcript route's four-bit selector already rules out obtaining a universal head simply by demanding zero escape.
