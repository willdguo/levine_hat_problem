# Independent sign changes on the tested triples

For a sign vector \(s\in\{-1,1\}^3\) let \(C^s=ss^\top/3\) and \(P^s=I-C^s\). Permit a different \(s\) on every output triple and a different \(t\) on every observed triple. Then every selector with moment matrix \(F_{ij}=\mathbb E[1_{\{f(Y)=i\}}Y_j]\) satisfies
\[
 \|P_X^s F P_Y^t\|_{\rm F}^2\le2/5.
\]
The same independent sign changes are permitted in the stronger estimate
\[
 \|(P_X^s+\tfrac12 C_X^s) F(P_Y^t+\gamma C_Y^t)\|_{\rm F}^2\le2/5
\]
for any positive \(\gamma\) verified in [the input-mean estimate](INPUT_MEAN_STABILITY.md). These are statements about tests on moment matrices of the original physical game.

Input sign changes preserve the independent fair law of the observed coordinates, so the test inequality for three merged rows is unchanged after applying the diagonal input signs. For outputs take any test array. Multiply its individual physical rows by their chosen signs first, and split each resulting triple into a centered vector \(z_i\) and its common mean \(\mu_i\), for fixed input. The target physical values tested in that triple become \(s_{ia}(z_{ia}+\lambda\mu_i)\) at its three positions, with \(\lambda=0\) or \(1/2\). These are the values of the required softly projected original rows. Use the independent row permutations of \(z_i\) and the independent random centered encoding triples \(T_i\mu_i\) of [the output-mean estimate](PROJECTION_AUDIT.md). Their ordered gaps in \(T_i\) are uniform on \([-3,3]\), and \(\mathbb E\|T_i\|^2=3\). The expected squared Frobenius cost of merging is unchanged.

For two physical positions in *different* triples retain their two centered triples and their two synthetic mean triples by conditional Jensen. The expected merged range is unchanged by reversing the sign of either retained centered triple separately: it equals three halves times the expected absolute sum of independent symmetric ordered differences, one from each triple. Choose these two signs to agree with the signs on the two selected physical positions. The two-triple proof then gives at least their signed centered difference, plus \((|\mu_i|+|\mu_j|)/2\) by the zero-gap and independent uniform-mean calculation in the output-mean estimate. This covers arbitrary signs on their means too. For the hard projection the two centered triples alone suffice.

For distinct positions in the *same* triple and equal row signs, their means cancel; the difference is bounded by the range of \(z\). For opposite row signs, the centered contribution is \(\pm(z_a+z_b)=\mp z_c\), where \(c\) is the third position; the mean contribution has magnitude at most \(2\lambda|\mu|\). For \(\lambda=0\) the range of the centered triple bounds \(|z_c|\). For \(\lambda=1/2\), put \(a=|z_c|\) and \(m=|\mu|\). By convexity, invariance under interchanging the other two entries, and the symmetry of ordered differences, the expected range of the retained centered and synthetic mean triples is smallest, at fixed \(z_c\), for \((a,-a/2,-a/2)\) up to sign and permutation. Write \(\phi_d(x)=\mathbb E|x+\operatorname{Unif}[-d,d]|\). The range formula gives
\[
   \mathbb E\operatorname{range}(Uz+\mu T)\ge 3m/4+\phi_{3m}(3a/2).
\]
When \(m=0\), the preceding hard bound applies. For \(m>0\) and \(a\ge2m\), the right side minus \(a\) is \(3m/4+a/2\ge7m/4\). For \(a\le2m\), integration of the uniform density gives the difference \(9m/4+3a^2/(8m)-a\ge19m/12\). Both exceed \(m\). Coincident physical positions have difference zero. Thus the same merged range dominates the difference of any two actual signed physical values. The scalar three-row estimate, its norm budget, and exhaustion by finite triples now give the two inequalities. No physical signs are correlated or replaced in the game.

**A one-sided game consequence.** If a selector has a raw moment matrix \(F=P_X^s F P_Y^t\) for any such partitions and signs, its win probability against every measurable opponent is at most \(7/20\). Indeed
\[
 4P-1=\langle F,G^\top\rangle_{\rm F}
     =\langle P_X^s F P_Y^t,(P_Y^t G P_X^s)^\top\rangle_{\rm F}
     \le 2/5.
\]
This linear hypothesis requires every signed triple of rows of \(F\) to sum to zero and every signed triple of columns to sum to zero. It imposes no output-graph or observation restriction on the opponent. More generally the identity holds if at the \(X\) interface either \(C_X^sF=0\) or \(G C_X^s=0\), and at the \(Y\) interface either \(F C_Y^t=0\) or \(C_Y^t G=0\). Insert the two projections into the trace at the corresponding interfaces, commute only cyclically in the trace, and apply idempotence. The cyclic three-hat scanner satisfies the one-sided hypothesis with the natural signs and attains equality against its opposing scanner.
