# Quantitative rigidity under independent row permutations

The following estimate lifts approximate similarities of a merged three-row test to concentration of each input triple on one physical output triple. It does not assume that a distinct input triple needs its own output triple.

**Planar lemma.** Identify the real zero-sum planes on two triples with the complex plane. A block sends \(z\mapsto u_i z+v_i\bar z\). Independently postcompose each block with a uniform permutation of its three output rows; in complex coordinates this is a uniform cubic-root rotation following an independent fair reflection. Let \(L,R\) be the two coefficients of the sum. Then for some numerical \(c>0\),
\[
 \mathbb E\min(|L|^2,|R|^2)\ \ge\
 c\bigg(\sum_i(|u_i|^2+|v_i|^2)
                 -\sup_i\max(|u_i|^2,|v_i|^2)\bigg).
\]
The left side is half the squared distance of the merged map from the closest planar similarity, averaged over the row permutations. The zero map is allowed.

**Proof.** Take a finite sum first. Put \(t_i=|u_i|^2+|v_i|^2\), \(t=\sum t_i\), \(s_i=u_i\bar v_i\). A reflection replaces \((u_i,v_i)\) by \((\bar v_i,\bar u_i)\) and preserves \(s_i\). After the reflections, let \(u_i',v_i'\) denote the coefficients and \(\zeta_i\) independent uniform cubic roots. In \(LR\), the coefficients of \(\zeta_i^2\) and \(\zeta_i\zeta_j\) for \(i<j\) are \(u_i'v_i'\) and \(u_i'v_j'+u_j'v_i'\). These characters are orthogonal. Averaging over the independent reflections gives
\[
 \mathbb E|LR|^2=\sum_i|s_i|^2+
 \sum_{i<j}\left(\tfrac12t_it_j+2\Re(s_i\bar s_j)\right)
 =\frac{t^2-\sum_i t_i^2}{4}+\bigg|\sum_i s_i\bigg|^2.
\]
Assume \(t>0\). Write \(a=\max_i t_i=t_b\). The first term is at least \(t(t-a)/4\). If \(a<t/2\), it already exceeds \(t^2/8\). Otherwise let \(m=\min(|u_b|^2,|v_b|^2)\). Then \(m\le 4|s_b|^2/t\), and
\[
 m\le [8|\sum_i s_i|^2+2(t-a)^2]/t
\]
since \(\sum_{i\ne b}|s_i|\le(t-a)/2\). Thus in either case
\(\mathbb E|LR|^2\ge (t/12)(t-\max_i\max(|u_i|^2,|v_i|^2))\).

For completeness any function \(H\) of degree at most two on a product of uniform six-point spaces satisfies \(\|H\|_4\le16\|H\|_2\). Degree here counts the number of distinct coordinate factors in its orthogonal expansion in tensor products of constants and centered functions. For one coordinate the operator \(T(a+b)=a+b/4\) for constant \(a\) and centered \(b\) is a contraction from \(L^2\) to \(L^4\). Indeed with \(B=\|b\|_2\) and \(\rho=1/4\), the fourth moment is at most
\[
 |a|^4+6\rho^2|a|^2 B^2+4\sqrt6\rho^3|a| B^3+6\rho^4 B^4
 \ \le (|a|^2+B^2)^2.
\]
The first inequality follows by expansion and \(\|b\|_\infty\le\sqrt6 B\), the second by \(2|a|B\le |a|^2+B^2\). This works over the complex numbers. The one-coordinate estimate tensorizes: applying it to one variable at a time and using \(\|v\|_{L^4_y L^2_x}\le\|v\|_{L^2_x L^4_y}\) at each exchange gives the product contraction. The inverse product operator multiplies the orthogonal component of degree \(k\) by \(4^k\), proving the stated bound at degree two. Interpolating the first, second and fourth moments gives \(\|H\|_1\ge\|H\|_2/256\).

Apply this to \(H=LR\), of degree at most two in the independent permutations. Cauchy–Schwarz and \(\mathbb E(|L|^2+|R|^2)=t\) give
\[
    \mathbb E\min(|L|^2,|R|^2)\ge (\mathbb E|LR|)^2/t.
\]
Combining the estimates proves the lemma with \(c=1/(12\cdot256^2)\). If \(t=0\) the assertion is immediate. Square-summable countable blocks follow by mean-square convergence of the two sums; the minima of their squares converge in first mean by Cauchy–Schwarz.

**Use with the three-row merger.** Suppose a normalized block test \(Q\) with input triples indexed by \(j\) has merged matrix \(B\) with expected squared distance at most \(\varepsilon\) from the family of merged canonical matrices. Each canonical block is a similarity or zero. Applying the lemma separately to every input triple and summing shows that the squared Frobenius mass outside one output block per input (and outside its principal similarity component there) is at most \(\varepsilon/c\). Choose a dominant output triple \(i(j)\) at each input. The squared distance from \(B_j\) to its retained rotated summand \(U_{i(j)}Q_{i(j),j}\) has expectation exactly the squared mass removed on that input, by zero means and independence. Choose a rotation sample whose total removed error plus squared distance to a canonical merged matrix is at most twice their expected sum (using arbitrarily close nearest candidates). Place the canonical column blocks back in their assigned output triples, undoing the corresponding row permutations. Pythagoras on discarded blocks and the triangle inequality on the retained blocks bound the squared distance of the full \(Q\) from this possibly repeated-output canonical matrix by a constant times \(\varepsilon\). This final implication requires the coherent merged approximation, not just that each scalar difference separately nearly optimizes.
