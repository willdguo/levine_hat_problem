# INCIDENCE W4 supplementary working proof v1

All claims self-audited only; global target unresolved. This supplements, and does not overwrite, SEARCH_DELIVERABLE_W4_v1.md.

Root's new parallel-label lemma checks directly. Frequencies a,b on one edge form u force an all-crossing frequency triangle whenever u and the edge form at a+b both equal one. A repeated resulting edge gives probability1/2; otherwise this is an affine codimension-two event of probability1/4. Such an event has precisely the two defining nonzero linear forms constantly one. Two different unordered form-pairs therefore give distinct events and union probability at least3/8. If p<3/8, all repeated-edge pairs must consequently produce the same unordered form-pair {u,v}. Only u,v can repeat. If three distinct frequencies carry u, their three pairwise sums are distinct, all carry v, and form a monochromatic frequency triangle, giving p>=1/2. Thus each of u,v occurs at most twice and there are at least13 distinct class edges. The contrapositive proves p>=3/8 for at most12 distinct edges. This proof retains the actual original class bits and permits disconnected graphs.

Early new direction: the earlier cycle-space identity can be sharpened by frequency rank. With N2,N3 counting nonempty graphic even-edge sets of frequency ranks2,3 respectively, exactly

    sum_H 2^-r_H=(15+3N2+N3)/128.

Every rank-two such set is either a parallel pair, or a three-edge graph triangle whose frequency xor vanishes. In the remaining >=13-distinct-edge case there are at most two extra parallel copies. Further structural bounds on N2 and on the total cycle dimension may extend the proven high-cut-rank probability criterion. No unproved numerical conclusion is asserted in this early record.

Substantive paper continuation, before freeze: the common-event contradiction cannot have two doubled edges. For disjoint frequency pairs {a,b} on u and {c,d} on v, it would force a+b in{c,d} and c+d in{a,b}; substituting makes a frequency in the second pair equal one in the first. Thus <=13 distinct edges already force p>=3/8.

All cut-rank-five graphs are now covered. At >=14 distinct edges the graph must be connected on six vertices. For simple K6, all ten 3+3 cuts have size9 and are bad. The fifteen size8 pair cuts are the nonzero words of the four-dimensional even-state cut subspace. Their intersection with the four-dimensional frequency simplex code is a subspace: either at least eight are bad, or all are affine. In the latter case, the five frequency labels at every vertex sum to zero, making all six star cuts bad. Hence p>=1/2 for K6. With one missing edge w and one doubled edge u, four pair cuts have size9. Of the ten balanced cuts, at least eight have size>=9 if u,w are disjoint, finishing p>=12/32. If they meet, seven balanced cuts suffice plus four pair cuts; the parallel-frequency triangle gives one additional bad cut among six explicit cuts which jointly detect every edge form. Full details will be frozen.

The high-rank criterion extends from q>=11 to q>=10 for the remaining >=14-distinct-edge graphs. In that case no edge has multiplicity three. Rank-two graphic cycle vectors form a sum-free subset of the cycle space: two such vectors cannot sum to another, by checking parallel pairs and zero-xor graph triangles. If beta=15-q<=5, N2<=2^(beta-1), while N2+N3<=2^beta-1. Thus 3N2+N3<=63 and sum_H2^-r_H<=78/128=39/64, yielding p>=25/64>3/8. Smaller distinct-edge counts already have p>=3/8.

Therefore the auxiliary p>=3/8 threshold is proved for m<=13, or q<=5, or q>=10. Its exact remaining configurations have m in{14,15} and q in{6,7,8,9}. The target still needs D>=15/32 when using only this threshold. No claim covering all smaller deficits is made.
