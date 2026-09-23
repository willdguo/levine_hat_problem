# Dense or low-vertex graph support theorem — version 1

Claim identifier: `INC-DENSE-SUPPORT-001`, version `1`.

Status of this theorem and every mathematical assertion in this proof: **candidate**. There are no promoted dependencies. This is a standalone analytic proof submitted for the full verification cadence; author inspection supplies no verification credit.

## Exact theorem

Let \(V=\mathbb F_2^4\). Let \(G\) be any finite connected loopless multigraph with exactly fifteen edges, and let its edges be bijectively labelled by \(V\setminus\{0\}\). Distinct parallel edges receive distinct labels. Write \(U\) for its vertex set, \(C=|U|\) for its vertex count, and \(m\) for the number of distinct unordered endpoint pairs represented by its edges. Assign independent uniform bits \(e_i\in\mathbb F_2\) to all original vertices \(i\in U\). For each edge label \(a\), let \(i_a\ne j_a\) be its endpoints and define

\[
u_a(e)=e_{i_a}+e_{j_a},
\qquad
D_e=\{a\in V\setminus\{0\}:u_a(e)=1\},
\qquad
Q_z=\{a\in V\setminus\{0\}:a\cdot z=1\}
\quad(z\in V\setminus\{0\}).
\]

The sum defining \(u_a\) and the dot product are in \(\mathbb F_2\). Call \(D_e\) good if \(D_e\subseteq Q_z\) for at least one nonzero \(z\), and bad otherwise. The empty support is good. If \(m\leq13\) or \(C\leq6\), then

\[
p:=\Pr_e\bigl(\forall z\in V\setminus\{0\},\ D_e\nsubseteq Q_z\bigr)
\geq\frac38.
\tag{1}
\]

The probability is always that of the independent bits on the original graph. No token-score or local-score assumption is present.

## Original probability space and elementary obstructions

Let \(X=\mathbb F_2^U\). Its \(2^C\) assignments have equal probability. Each \(u_a\) is a nonzero linear functional on \(X\), since its endpoints are distinct. Its coefficients in the vertex coordinate basis are one at exactly those two endpoints. Therefore \(u_a=u_b\) holds precisely when the two edges have the same unordered endpoint pair. In particular, \(m\) is exactly the number of distinct forms among the \(u_a\).

The cut map is the linear map

\[
\delta:X\longrightarrow\mathbb F_2^{V\setminus\{0\}},
\qquad
\delta(e)=(u_a(e))_{a\ne0}.
\]

If \(\delta(e)=0\), endpoint bits agree along every edge. Connectedness then makes all vertex bits equal: along a path from one vertex to any other, equality propagates across every edge. Conversely, each constant assignment has zero cut. Thus the kernel is exactly \(\{0,\mathbf1\}\), where \(\mathbf1\) has all coordinates one. There are \(2^{C-1}\) cut words, each with exactly the two original preimages \(e\) and \(e+\mathbf1\). Consequently the cut words are uniform, each having probability \(2^{1-C}\). Equivalently, cuts represented by subsets \(T\subseteq U\) are identified precisely with their complements. This derives the cut law from the original bits; no new randomization is introduced.

For completeness, if \(W\subseteq X^*\) is the span of the edge forms, the evaluation map \(X\to W^*\) has the same kernel as \(\delta\), since vanishing on all edge forms is equivalent to vanishing on their span. The rank of the cut map is \(C-1\), which is also the dimension of the span of its coordinate forms, so \(\dim W=C-1\). The evaluation map onto \(W^*\) is therefore surjective and every evaluation state has two original preimages. This also gives the uniform dual evaluation law.

Every nonzero linear form on \(X\) takes each binary value on half of \(X\): translation by a vector on which it is one interchanges its two level sets. Distinct nonzero binary forms \(u,v\) are linearly independent, because a nontrivial relation over \(\mathbb F_2\) between them would force one to vanish or force them to be equal. Their joint map to \(\mathbb F_2^2\) is surjective, with all four fibers having the same size. Hence

\[
\Pr(u=1)=\frac12,
\qquad
\Pr(u=v=1)=\frac14
\quad\text{when }u\ne v.
\tag{2}
\]

A frequency triangle is a set \(\{a,b,a+b\}\) with distinct nonzero \(a,b\). Its three labels are distinct and nonzero, and their sum is zero. If all three lie in \(D_e\), that support is bad: if some \(z\) evaluated to one on all of them, summing the three equations in \(\mathbb F_2\) would give \(0=1\). We will also use the same argument for any odd number of distinct labels whose sum is zero.

For every nonzero \(z\), the functional \(a\mapsto a\cdot z\) on \(V\) is nonzero and has eight ones among the sixteen vectors. The zero vector has value zero, so \(|Q_z|=8\). It follows that every support of size at least nine is bad. Because labels are bijective, support size equals the number of crossing edges, with distinct parallel edges counted separately.

## Multiplicities: the case of at most thirteen endpoint pairs

Suppose distinct labels \(a,b\) have the same edge form \(r\). The third label \(a+b\) exists, and its edge form \(s=u_{a+b}\) is nonzero. If \(s=r\), then \(r=1\) makes all three labels crossing and gives a bad event of probability \(1/2\). If \(s\ne r\), the affine event

\[
E_{r,s}=\{e\in X:r(e)=s(e)=1\}
\tag{3}
\]

is bad and has probability \(1/4\) by (2).

We next justify the union bound used for these affine events. Each event in (3), with distinct nonzero forms, is an affine subspace of codimension two. The intersection of two such events is either empty or an affine subspace. If they are distinct and their intersection is nonempty, the intersection has codimension at least three: a codimension-two intersection would have the same cardinality as both containing events, forcing the two events to coincide. Thus distinct such events have intersection probability at most \(1/8\), and their union has probability at least

\[
\frac14+\frac14-\frac18=\frac38.
\tag{4}
\]

We prove \(m\leq13\Rightarrow p\geq3/8\) by the contrapositive. Assume \(p<3/8\). If no form repeats, then \(m=15\). Otherwise choose a parallel pair. Its third-label form cannot equal the pair's repeated form, since that would give \(p\geq1/2\). Its bad event is therefore of the form \(E_{u,v}\) for distinct nonzero forms \(u,v\). Every parallel pair must likewise yield a codimension-two event, and all these events must be the same event

\[
E=E_{u,v}.
\tag{5}
\]

Indeed, two different events would give \(p\geq3/8\) by (4).

The only linear forms on \(X\) that are constantly one on \(E\) are \(u\) and \(v\). Here is a direct justification of that statement. Fix \(e_0\in E\), and put \(L=\ker u\cap\ker v\), so \(E=e_0+L\). If a form \(r\) is constant on \(E\), then for every \(h\in L\),

\[
r(h)=r(e_0+h)+r(e_0)=0.
\]

It therefore vanishes on \(L\). The quotient \(X/L\) has dimension two, and \(u,v\) form a basis of its dual, so \(r\in\operatorname{span}\{u,v\}\). The four forms in this span are \(0,u,v,u+v\). On \(E\), their values are respectively \(0,1,1,0\), proving the assertion.

Now take any parallel pair. Its repeated form and its third-label form are distinct, and both are constantly one on its event, which is \(E\). Thus those two forms are exactly \(u\) and \(v\), in one order. Consequently every repeated edge form is one of \(u,v\), and the sum of any two labels with form \(u\) has form \(v\), while the sum of any two labels with form \(v\) has form \(u\).

Neither form can have at least three copies. For if distinct labels \(a,b,c\) all have form \(u\), then \(a+b,a+c,b+c\) are three distinct nonzero labels, all of form \(v\). Their sum is zero. Hence \(v=1\) makes a frequency triangle all crossing, giving \(p\geq1/2\), a contradiction. The identical reasoning with the names \(u\) and \(v\) interchanged excludes three copies of \(v\).

Both forms also cannot have exactly two copies. If the labels with form \(u\) are \(a,b\), and those with form \(v\) are \(c,d\), the two label pairs are disjoint, since an edge has only one form and \(u\ne v\). The preceding sum rule gives

\[
a+b\in\{c,d\},
\qquad
c+d\in\{a,b\}.
\tag{6}
\]

After exchanging \(c,d\) if necessary, set \(c=a+b\). If \(c+d=a\), this forces \(d=b\); if \(c+d=b\), this forces \(d=a\). Both contradict the disjointness. This excludes two doubled forms.

Thus \(p<3/8\) allows at most one repeated form, that form has exactly two copies, and all other forms occur once. Since there are fifteen edges in total, \(m\geq14\). This proves the contrapositive, and hence

\[
m\leq13\quad\Longrightarrow\quad p\geq\frac38.
\tag{7}
\]

All larger multiplicities and all vertex counts allowed by the theorem were included in this argument.

## Reduction for at most six vertices

If \(C\leq5\), looplessness gives \(m\leq\binom C2\leq10\), so (7) applies. Suppose henceforth that \(C=6\). If \(m\leq13\), (7) again applies. The only remaining values are \(m=14\) or \(m=15\), since there are fifteen edges and \(\binom62=15\) possible unordered vertex pairs.

If \(m=15\), every possible pair occurs exactly once, so \(G=K_6\). If \(m=14\), exactly one possible pair is absent. The other fourteen pairs each occur at least once, and their fifteen edge multiplicities sum to fifteen; thus exactly one represented pair occurs twice and every other represented pair occurs once. The graph is therefore \(K_6\) with one pair missing and a different pair doubled. These conclusions allow every multiplicity permitted when \(C=6\).

By the cut law above, in both remaining graph forms all \(2^{6-1}=32\) cuts are uniform. They can be represented without duplication by the empty subset, the six singletons, the fifteen two-element subsets, and ten three-element subsets up to complementation. The last count is \(\binom63/2=10\). We call these last cuts balanced. A cut of \(K_6\) represented by \(T\) has \(|T|(6-|T|)\) edges, because each of its \(|T|\) vertices joins each vertex on the other side exactly once. Thus singleton, pair, and balanced cuts have respectively five, eight, and nine edges.

## The complete graph on six vertices

For \(G=K_6\), all ten balanced cuts are bad by their size. A pair cut has eight labels and is good if and only if its support is exactly one of the \(Q_z\), since every such set also has size eight.

In the fifteen edge coordinates indexed by their distinct frequency labels, define the binary linear space

\[
S=\{(a\cdot z)_{a\ne0}:z\in V\}.
\tag{8}
\]

The displayed linear map from \(V\) is injective. If its output is zero, \(z\) pairs to zero with all nonzero frequencies, in particular the four coordinate basis vectors, and hence \(z=0\). Therefore \(\dim S=4\). Its fifteen nonzero words are precisely the indicator words of the \(Q_z\).

Let \(X_{\mathrm{even}}\subseteq\mathbb F_2^6\) consist of even-cardinality assignments, equivalently assignments satisfying \(\sum_i e_i=0\) in \(\mathbb F_2\). This is the kernel of a nonzero linear form, so its dimension is five. Both constant assignments lie in it, since six is even. Its cut-map kernel is consequently the same one-dimensional space \(\{0,\mathbf1\}\) as before, and its image

\[
B=\delta(X_{\mathrm{even}})
\tag{9}
\]

has dimension four. The possible even assignment weights are zero, two, four, and six. Weights zero and six give the zero cut; the weight-four assignments are complements of weight-two assignments. Distinct two-element subsets give distinct cuts, by the earlier kernel calculation. Thus the fifteen nonzero words of \(B\) are exactly the fifteen pair-cut words.

If \(\dim(B\cap S)\leq3\), there are at most \(2^3-1=7\) nonzero words in the intersection. Those words are exactly the good pair cuts. Hence at least eight pair cuts are bad; combined with the ten balanced cuts, this yields \(p\geq18/32\).

Otherwise \(\dim(B\cap S)=4\). Since both spaces have dimension four, this gives \(B=S\). Fix a vertex \(i\), and let \(a_{ij}\) be the frequency label of its edge to \(j\). Define

\[
\sigma_i=\sum_{j\ne i}a_{ij}\in V.
\]

For every \(z\in V\), its word in \(S\) belongs to \(B\), so there is an even assignment \(e\) whose cut word has coordinates \(a_{ij}\cdot z=e_i+e_j\). Summing these five coordinates in \(\mathbb F_2\) gives

\[
\sigma_i\cdot z
=\sum_{j\ne i}(e_i+e_j)
=4e_i+\sum_{j=1}^6e_j
=0.
\tag{10}
\]

The last equality uses that \(4=0\) in \(\mathbb F_2\) and that \(e\) has even parity. Since (10) holds for every \(z\), pairing with each coordinate basis vector shows that \(\sigma_i=0\). The five distinct incident labels at \(i\) have sum zero. The singleton cut at \(i\) is therefore bad by the odd-sum obstruction. This applies to all six vertices. Together with the ten balanced cuts it gives \(p\geq16/32=1/2\).

The two alternatives exhaust the possible intersection dimensions, and both imply \(p\geq1/2\), in particular (1), for every bijective frequency labelling of \(K_6\).

## One missing pair and one doubled pair on six vertices

Let \(u\) be the endpoint-sum form of the doubled pair, and let \(w\) be the endpoint-sum form of the missing pair. The latter form is defined on the same original vertex bits, even though there is no graph edge at that pair. At a subset \(T\), interpret the values \(u(T),w(T)\) as the integers zero or one when counting edges. Relative to the complete graph, doubling the first pair adds \(u(T)\) crossing edges and removing the second subtracts \(w(T)\). Therefore

\[
|D_{\mathbf1_T}|=|T|(6-|T|)+u(T)-w(T).
\tag{11}
\]

The doubled and missing pairs are different. They either are disjoint or share exactly one vertex. Relabelling the six graph vertices permits the names below without changing the frequency labels, original-bit law, or desired probability.

### Disjoint pairs

Name the doubled pair \(\{1,2\}\) and the missing pair \(\{3,4\}\). For each of the four pair representatives

\[
\{1,5\},\quad\{1,6\},\quad\{2,5\},\quad\{2,6\},
\tag{12}
\]

exactly one of vertices one and two lies in the subset, and neither vertex three nor vertex four does. Thus \(u=1,w=0\), and (11) gives nine crossing edges. All four cuts are bad.

A balanced cut has fewer than nine edges precisely when \(u=0,w=1\). In such a cut, vertices one and two agree. Choose the unique representative putting both on the zero side. Since vertices three and four disagree, exactly one of them is on the zero side. This already supplies all three vertices of the zero side. Hence vertices five and six are both on the one side. There are exactly two such balanced cuts, according to which of vertices three and four lies on the zero side. The other eight balanced cuts have at least nine edges and are bad. The four pair cuts in (12) are distinct and cannot equal balanced cuts even after complementation, because their representative sizes are two rather than three. We have found twelve different bad cut states, giving \(p\geq12/32=3/8\).

### Pairs sharing a vertex

Name the doubled pair \(\{1,2\}\) and the missing pair \(\{1,3\}\). The four pair representatives

\[
\{1,3\},\quad\{2,4\},\quad\{2,5\},\quad\{2,6\}
\tag{13}
\]

all have \(u=1,w=0\): in the first subset vertices one and three both lie inside and vertex two lies outside; in the other three subsets vertex two lies inside and vertices one and three lie outside. Thus (11) gives nine crossing edges and all four cuts are bad.

For balanced cuts, again the only way to have fewer than nine edges is \(u=0,w=1\). Choose the unique representative with \(e_1=e_2=0\). Then \(e_3=1\), and exactly two of vertices four, five, and six must also be on the one side. There are exactly \(\binom32=3\) such balanced cuts. The other seven balanced cuts are bad by size. With (13), this accounts for eleven distinct bad cut states.

Let \(a,b\) be the two different labels on the doubled pair. Their sum \(a+b\) is another nonzero frequency label. Let \(t=u_{a+b}\) be its edge form; it is nonzero because the graph is loopless. The event \(u=t=1\) is bad, since the frequency triangle \(\{a,b,a+b\}\) is then all crossing.

Consider these six further cut representatives:

\[
\{1\},\quad\{2\},\quad\{1,4\},\quad\{1,5\},\quad\{1,6\},\quad\{2,3\}.
\tag{14}
\]

They all have \(u=1\). The first two are singleton cuts. The last four are pair cuts with \(u=w=1\), so they have eight crossing edges by (11). Thus none is one of the eleven states already counted: those consisted of the four pair cuts with \(u=1,w=0\) in (13) and seven balanced cuts. All six cuts in (14) are distinct, including after complementation, because two different subsets of size at most two on six vertices cannot be complements.

Let \(h_1,\ldots,h_6\) be the six coordinate basis vectors of \(\mathbb F_2^6\). The indicator vectors of (14) are

\[
h_1,\quad h_2,\quad h_1+h_4,\quad h_1+h_5,\quad h_1+h_6,\quad h_2+h_3.
\tag{15}
\]

They span \(\mathbb F_2^6\): the first two supply \(h_1,h_2\); adding \(h_1\) to each of the next three supplies \(h_4,h_5,h_6\); adding \(h_2\) to the last supplies \(h_3\). A nonzero linear form cannot vanish on every vector in a spanning set, because linearity would then make it vanish on the entire space. Therefore \(t=1\) on at least one assignment in (15). Its cut has \(u=t=1\) and is bad. This gives at least one bad state in addition to the eleven previously counted, and hence \(p\geq12/32=3/8\).

The two pair configurations exhaust the one-missing, one-doubled graph form. Together with the complete-graph case and the multiplicity argument, they prove (1) whenever \(m\leq13\) or \(C\leq6\). All arguments concern the original graph and its original independent fair vertex bits. This completes the candidate proof.
