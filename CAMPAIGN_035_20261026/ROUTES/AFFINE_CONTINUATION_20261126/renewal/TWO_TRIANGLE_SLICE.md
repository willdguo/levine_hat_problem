# Classification of perfect four-point orbits on a two-triangle slice

26 November 2026. Candidate finite structural lemma and direct best-response bounds. The input is a uniform \(4\times4\) array of pairs of triangle states after spins have been fixed. Assign one oriented physical edge from a disjoint union of triangles to each of its 16 cells. Suppose every permutation transversal contains a directed cycle on three cells in one component, and a fourth edge in a different component. Here a transversal consists of four cells using distinct rows and columns. There are 24.

**Classification.** Up to permuting rows, columns, and roles of the axes, one of two alternatives holds.

1. In rows 1, 2, 3 the three fixed labels are the edges of one consistently directed triangle, with one arrow for each row, independently of column. Row 4 uses outside edges.
2. There are two physical triangles \(C,D\). Write \(a,b,c\) for their three consistently cyclic arrows in \(C\), and \(d,e,f\) for those in \(D\). In each ordinary column the four rows have arrows \((a,b,d,e)\). In the single exceptional column they have arrows \((f,f,c,c)\).

**Proof.** Any two cells in distinct rows and columns can occur together in a transversal, so cannot carry the same unordered edge. The cells of a given edge lie in one row or one column. In detail, if there are two occurrences sharing a row but not a column, any third must share that row to intersect both, and the column case is identical.

Choose a good transversal, numbering its three majority cells \((i,i)\), \(1\le i\le3\), with edges \(E_i\) of one triangle \(C\). Its fourth cell \((4,4)\) lies outside \(C\). If the other two majority cells are retained, then in every completion exactly one remaining cell must have \(E_i\), because two distinct edges in \(C\) already require this third edge. In particular exactly one of \((i,4),(4,i)\) has \(E_i\). Each \(E_i\) is therefore confined either to row \(i\) or column \(i\), according to that second occurrence.

If all three are of row type, row 4 never contains \(C\). For any \((i,k)\) in the first three rows we may select \(E_j\) for both \(j\ne i\) at their diagonal cells or in column 4 while avoiding column \(k\) and avoiding each other. The completion using \((i,k)\) must put \(E_i\) there, since its row 4 entry is outside \(C\). Thus all three rows are constant as unsigned labels. Any two of their cells in different rows and columns can be completed to a transversal, so their orientations agree with one fixed cyclic orientation, throughout the three rows. All-column type follows by exchange of axes.

In the mixed case take rows 1, 2 and column 3 as the three types. Among the remaining cells of \(C\), \((2,1)\) must have \(E_2\): retain the known occurrences \((1,4),(4,3)\), and complete with \((2,1),(3,2)\), of which only \((2,1)\) can have \(E_2\). Exchanging 1 and 2 similarly gives \(E_1\) at \((1,2)\). The rows 3,4 at columns different from 3 have no label in \(C\) by the three confinements. Neither \((1,3)\) nor \((2,3)\) can lie in \(C\), since selecting it, a known \(C\)-edge from the other of the two first rows outside column 3, and the remaining two cells from rows 3,4 outside column 3 would give exactly two \(C\)-edges in a transversal. Thus the \(C\)-labels have precisely the asserted support. Any \(E_1\) or \(E_2\) cell can occur with an \(E_3\) cell in a majority transversal, so their cyclic orientation is consistent.

Now \((1,3)\), together with any row 3 and row 4 outside cells at distinct columns, must form the opposite majority. All these cells therefore belong to a single triangle \(D\), as does \((2,3)\). Once the label at \((1,3)\) is fixed, the row 3 and row 4 labels have two possibilities and differ for every pair of distinct ordinary columns. Any two row 3 cells can be paired with the same row 4 cell at a third column; their labels must agree. This proves constancy on each ordinary part of rows 3,4 and fixes the exceptional-column label for rows 1,2. The majority transversal condition similarly fixes one cyclic orientation on all these arrows. This proves the classification.

**Best response to the mixed case.** Fix the opponent's states \(X_C,X_D\), independent and uniform at their fixed spins. Reuse \(a,b,c,d,e,f\) for the corresponding signed half-differences. The marginal sum over columns given each row of the \(4\times4\) array is respectively
\[
 3a+f,\qquad3b+f,\qquad3d+c,\qquad3e+c.
\]
The difference between an exceptional and an ordinary column sum has magnitude \(3|c+f|\), since \(a+b+c=d+e+f=0\). A signed root tested on one input triangle can contrast any two of its three nonmonochromatic states, with either orientation. Thus the exact optimal response at this \(X\), multiplied by 16, is the larger of the range of the three admissible row sums and the range of the three admissible column sums. For an upper bound the latter may always be taken to be \(3|c+f|\). If general virtual input triangles allow different physical hats to have different monochromatic preimages, both ranges may instead use all four states.

For explicit finite arithmetic let
\[
 H=\{(0,0,0),(1,-1,0),(0,1,-1),(-1,0,1)\}.
\]
The uniform law of the ordered values of the first cycle is \(H\) or \(-H\), and similarly for the second cycle, according to its orientation, state labels and spin. Joint negation preserves every range. For either relative sign \(s\in\{+1,-1\}\), sum over \(H\times sH\). With any of rows \(1,2,3,4\) omitted from the range and the larger column range permitted, the 16 integer numerators sum to \(78\) in all eight cases. With no row omitted the two sums are both \(90\). These counts are reproduced by the following exhaustive arithmetic.

    for s in (1,-1):
        for omitted in (0,1,2,3,None):
            total = 0
            for a,b,c in H:
                for d0,e0,f0 in H:
                    d,e,f = s*d0,s*e0,s*f0
                    rows = [3*a+f,3*b+f,3*d+c,3*e+c]
                    if omitted is not None:
                        rows.pop(omitted)
                    total += max(max(rows)-min(rows),3*abs(c+f))
            assert total == (90 if omitted is None else 78)

The response is at most \(39/128\) with two physical input triangles, and at most \(45/128\) when the opponent may contrast arbitrary pairs from either set of four virtual states. The physical value \(39/128\) is attained in this conditional lookup game when the exceptional column is nonmonochromatic. If other observed physical components are independently present but ignored by the first selector, signed tests on them have mean zero and cannot improve the bound.

For the first, row-constant alternative, even with all four virtual states available, the response is at most \(13/32\). Indeed, on a mixed \(X_C\) the three row values exhaust \(-1,0,+1\), and every normalized response is at most \(1/2\). When \(X_C=0\), the fourth row alone has possibly nonzero entries \(L_1,\ldots,L_4\). Its largest normalized contrast is at most \(\max(|\sum L_i|,\operatorname{range}L)/16\le\sum|L_i|/16\). The four outside arrows each have mean absolute value \(1/2\) independently of \(X_C=0\). This gives \(3/8+1/32=13/32\).

**Two physical input triangles.** Here even the row-constant alternative has response at most \(51/128\). If the outside row is the physical monochromatic state, it cannot itself be tested by an edge on the row axis. Thus on \(X_C=0\) the best response is the range of the three physically testable \(L_i\) divided by 16. The expected range of any three oriented arrows in a disjoint union of triangles is at most \(3/2\). If all three belong to one component, that component's mono state ensures probability at least \(1/4\) of no positive arrow. For a \(2+1\) split the probability is at least \((1/2)(3/4)=3/8\), and for three distinct components it is \((3/4)^3\). The same bounds hold for no negative arrow because signs of arrows can all be reversed in the argument. Therefore the expected range is at most \(2(1-1/4)=3/2\). The unconditional response bound is \(3/8+(3/2)/64=51/128\).

If the outside row is physically testable, omit the one untestable row amongst the three majority rows. Put \(\ell=\sum_i L_i/4\), \(r=\operatorname{range}(L_i)/4\). Conditional on the outside triangle states, these are fixed and \(r\le1/2\). On the four equiprobable \(X_C\) states the two testable majority-row values take the pairs \((0,0),(1,-1),(0,1),(-1,0)\), up to simultaneous negation, row order or reordering states. For each pair \((a,b)\) the normalized response is at most \(\max(\operatorname{range}(a,b,\ell),r)/4\). The sum of these four maxima before dividing by four is \(4+|\ell|+\max(|\ell|,r)\). Both \( |\ell|\) and \(\max(|\ell|,r)\) are bounded by \(\sum_i |L_i|/4\), of mean \(1/2\). The response bound is thus \(5/16\). Together with the mixed case this proves the uniform \(51/128\) for a selector with two physical input triangles satisfying the stated perfect-orbit hypothesis.

Every product of finitely many four-symbol input spaces admits such uniform two-axis samplers: assign each input coordinate to one of the axes, and independently permute the four input symbols in every coordinate. Every row-column transversal is then a four-point orbit, with uniform marginal on each of the original coordinates after averaging over the permutations. The classification applies on a given slice if all its transversals satisfy the directed-cycle condition. The lower bound \(4/5\) on the average directed-cycle frequency does not guarantee that all 24 transversals pass, or that the row-constant case has a physically aligned omitted state.
