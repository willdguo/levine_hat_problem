# Connected all-low assembly — conditional draft version 6

Status: **candidate**. This is a complete conditional proof using six exact external statements. Dependencies `D1`, `D3`, and `D4` are promoted; `D2`, `D5`, and `D6` are candidate. The assembled theorem and every new application remain candidate. This is proof-author preparation, not a verification record or a final cadence package.

The complete author input history, prior version hashes, current source contracts, and exact version changes are recorded separately in `ROUTES/INCIDENCE/AUTHOR_MANIFEST_DRAFT_v6.md`. Historical source arguments are not additional mathematical premises of this proof.

## 1. Exact dependency statements

### Dependency `D1`: punctured triangle union — promoted

Exact claim: `INC-PUNCTURED-TRIANGLE-UNION-001` version 1. Contract: `CANDIDATES/INC_PUNCTURED_TRIANGLE_UNION_v1/CLAIM_CONTRACT.md`, SHA256 `41211e7a078b7f827a5ca69d0187c2642c38ed577dab2ea5b183c022d62908f9`. Promoted dependencies: none.

Let \(V=\mathbb F_2^4\), let \(a,b\) be distinct nonzero vectors, and put \(X=V\setminus\{0,a,b\}\). Let \(W\) be a finite-dimensional binary vector space, and let \(f:X\to W\setminus\{0\}\) have image spanning \(W\), of dimension \(r\). For uniform \(\lambda\in W^*\), the probability that some frequency triangle \(\{x,y,x+y\}\subseteq X\) has all three image evaluations equal to one is at least \(1/8\) when \(r\geq5\), and at least \(7/32\) when \(r\geq6\). Repeated image values are allowed. Section 6 proves the application to a conditional original-bit law.

### Dependency `D2`: clique count — candidate

Exact claim: `INC-CLIQUE-BOUND-001` version 1. Contract: `CANDIDATES/INC_CLIQUE_BOUND_v1/CLAIM_CONTRACT_v1.md`, SHA256 `44b4606f6b77bf33ffcdcff8d94e8d7938d95651386173a2b262ab18c350484a`. Promoted dependencies: none.

For every finite connected simple undirected graph with exactly fifteen edges and \(C\in\{7,8,9\}\) vertices, let \(K\) count the four-element vertex subsets whose six two-element subsets are edges. Then

\[
C=7\implies K\leq9,
\qquad C=8\implies K\leq6,
\qquad C=9\implies K\leq5.
\]

Edges are unordered pairs of distinct vertices without repetitions. Copies are counted by vertex subsets, without orderings, and every graph satisfying the stated hypotheses is included.

### Dependency `D3`: rank-nine tree statement — promoted

Exact claim: `INC_RANK_NINE_TREE_v1`. Contract: `CANDIDATES/INC_RANK_NINE_TREE_v1/CLAIM_CONTRACT_v1.md`, SHA256 `9c636a07afed58f9c7baf6fd785c5d593a4a119f98a4c9452cabc16d6997acbe`. Promoted dependencies: none.

For every connected loopless multigraph with exactly ten vertices and fifteen edges, at least fourteen distinct unordered endpoint pairs, and a bijective edge labelling by \(V\setminus\{0\}\), independent uniform bits on the original vertices give probability at least \(201/512\) that the crossing-frequency support is contained in none of the \(Q_z\). Parallel edges, if present, have distinct labels. The empty support is good; no local-score, orientation, or other graph hypothesis is imposed.

### Dependency `D4`: sparse short cycles — promoted

Exact claim: `INC-SPARSE-SHORT-CYCLES-001` version 1. Contract: `CANDIDATES/INC_SPARSE_SHORT_CYCLES_v1/CLAIM_CONTRACT_v1.md`, SHA256 `9a9f85084125db86167d205fbb7dd27941bd531fa7e8c3b618cb8353e5d9bc43`. Promoted dependencies: none.

For every finite loopless multigraph with no isolated vertices, fifteen edges, at least fourteen distinct unordered endpoint pairs, and incidence rank \(C-\kappa\geq10\), every bijective edge labelling by \(V\setminus\{0\}\) and independent uniform original vertex bits give probability at least \(13/32\) that the crossing-frequency support is contained in none of the \(Q_z\). Here \(\kappa\) is the number of graph components. Disconnected graphs are permitted; the empty support is good, and no score or orientation hypothesis is imposed.

### Dependency `D5`: dense support — candidate

Exact claim: `INC-DENSE-SUPPORT-001` version 1. Contract: `CANDIDATES/INC_DENSE_SUPPORT_v1/CLAIM_CONTRACT_v1.md`, SHA256 `3aaae8476c988fd4566c7b914bf20392f8d024e5bbbe49bc680996dc40bdea90`. Promoted dependencies: none.

For every finite connected loopless multigraph with fifteen edges, under every bijective edge labelling by \(V\setminus\{0\}\) and independent uniform bits on its original vertices, let \(C\) be its vertex count and \(m\) its number of distinct unordered endpoint pairs. If \(m\leq13\) or \(C\leq6\), then the probability that its crossing-frequency support is contained in none of the \(Q_z\) is at least \(3/8\). Parallel edges have distinct labels, the empty support is good, and there is no further multiplicity, degree, frequency, score, or orientation condition.

### Dependency `D6`: probability from the original clique count — candidate

Exact claim: `INC-CLIQUE-PROBABILITY-001` version 1. Contract: `CANDIDATES/INC_CLIQUE_PROBABILITY_v1/CLAIM_CONTRACT_v1.md`, SHA256 `d8e13c0d5316e4ac96a85ee460c2631b77d647aff134787ae35ce29a503cc49f`. Promoted dependencies: none.

For every finite connected simple graph with fifteen edges and \(C\in\{7,8,9\}\) vertices, every bijective edge labelling by \(\mathbb F_2^4\setminus\{0\}\), and independent uniform bits on the original vertices, let \(K\) count the four-element vertex subsets whose six pairs are edges. Let \(p\) be the probability that the original crossing-frequency support is contained in none of the \(Q_z=\{a:a\cdot z=1\}\), for nonzero \(z\). Then

\[
C=7\implies p\geq\frac{41-K}{64},
\qquad C=8\implies p\geq\frac{59-K}{128},
\qquad C=9\implies p\geq\frac{120-2K}{256}.
\]

The probability includes all original vertex-bit assignments, and the empty support is good. No additional hypothesis on \(K\) is imposed by this statement. Its inequalities retain their stated meaning when a right-hand side is nonpositive.

These six exact statements are the only external mathematical premises below. Uses of `D2`, `D5`, and `D6` are conditional on their candidate conclusions; no label is advanced by using them in this draft.

## 2. The theorem and its original probability space

**Theorem sought — candidate conditional on `D1` through `D6`.** Partition the thirty tokens \((a,b)\), with \(a\in V\setminus\{0\}\) and \(b\in\mathbb F_2\), into nonempty classes. Assume that the two tokens at each frequency lie in different classes and that the class graph obtained by joining those classes is connected. If every actual rank-three restricted score is at most \(5\), then \(A_4\leq171/16\).

Here are the definitions and the complete reduction. Write \(C\) for the number of original classes and \(c(a,b)\) for the class of a token. Let \(e_c\) be independent uniform bits on these original classes. Define the integer-valued score

\[
f_e(x)=\sum_{a\ne0,\ b\in\mathbb F_2}
e_{c(a,b)}\bigl(a\cdot x+b\bmod2\bigr),
\qquad
A_4=\mathbb E_e\max_{x\in V}f_e(x).
\tag{2.1}
\]

The parenthesized binary value is interpreted as the integer zero or one. All sixteen rows, including zero, are present. For a frequency hyperplane \(H\), define \(f_{H,e}\) by the same sum over its seven nonzero frequencies. Each local class is the nonempty intersection of an original class with the local token set; original classes are not merged and surviving classes are not split. Their original bits have exactly the independent uniform marginal law required in the restricted score. Every linear functional on \(H\) extends to one on \(V\): extend a basis of \(H\) to a basis of \(V\) and choose the value on the added basis vector. The nondegenerate dot product represents every functional on \(V\). Consequently

\[
A(H)=\mathbb E_e\max_{x\in V}f_{H,e}(x)
\tag{2.2}
\]

is exactly the actual rank-three score, even though each restricted functional appears twice among ambient rows. The hypothesis is \(A(H)\leq5\) for all fifteen hyperplanes.

The class graph \(G\) has one vertex per original class and the edge labelled \(a\) joins \(c(a,0)\) and \(c(a,1)\). Separation excludes loops. Every class is nonempty, so every vertex is incident to an edge. The graph has fifteen edges, with all nonzero frequency labels occurring once. A connected graph on \(C\) vertices has at least \(C-1\) edges: grow a connected vertex set from one vertex, each time using an edge to a new vertex, until all vertices are reached. Hence

\[
2\leq C\leq16.
\tag{2.3}
\]

No class-count hypothesis has been added to the theorem.

Let \(u_a\) be the binary linear form on original vertex bits given by the sum of the two endpoint bits of the edge at \(a\). It is nonzero, and two such forms are equal exactly when the corresponding unordered endpoint pairs are equal, by independence of the vertex coordinate forms. Let \(m\) be the number of distinct unordered endpoint pairs. Let \(W\) be the span of all the \(u_a\), so

\[
q=\dim W=C-1.
\tag{2.4}
\]

Indeed, the kernel of the vertex-to-edge map consists precisely of constant assignments on a connected graph. Each assignment defines a linear functional on \(W\) by evaluation, and the map onto \(W^*\) has rank \(q\). Each dual state has exactly \(2^{C-q}=2\) original preimages, so this dual state is uniform.

Define the crossing-frequency support and its badness probability by

\[
D_e=\{a\ne0:u_a(e)=1\},
\qquad
p=\Pr\bigl(D_e\text{ is contained in no }Q_z, z\ne0\bigr).
\tag{2.5}
\]

The empty support is good. A frequency triangle \(\{a,b,a+b\}\) contained in \(D_e\) makes \(D_e\) bad: its three dot products with any \(z\) sum to zero and therefore cannot all be one. A support of cardinality at least nine is also bad, since each \(Q_z\) has eight elements.

## 3. Full paired-loss argument in the original bits

Each nonzero frequency lies in seven hyperplanes, since its annihilator has dimension three and seven nonzero normals. Hence, for every original assignment and row,

\[
\sum_H f_{H,e}(x)=7f_e(x).
\]

Put

\[
\Delta(e)=\sum_H\max_x f_{H,e}(x)-7\max_x f_e(x).
\tag{3.1}
\]

Choosing one globally maximizing row and evaluating every local maximum at that row proves \(\Delta(e)\geq0\).

Complement every original bit, writing \(1-e\). At one frequency the two token functions sum to one. Therefore

\[
f_e(x)+f_{1-e}(x)=15,
\qquad
f_{H,e}(x)+f_{H,1-e}(x)=7.
\]

Let \(R_e=\max_x f_e(x)-\min_x f_e(x)\) and define \(R_{H,e}\) analogously. The complement identities give

\[
\Delta(e)+\Delta(1-e)=\sum_H R_{H,e}-7R_e.
\tag{3.2}
\]

The right side is nonnegative because the left side is the sum of two nonnegative quantities.

We show that it is at least one whenever \(D_e\) is bad. For \(\chi_a(x)=(-1)^{a\cdot x}\), the coefficient of \(\chi_a\) in \(f_e\) is

\[
\frac{e_{c(a,1)}-e_{c(a,0)}}2.
\tag{3.3}
\]

It is nonzero exactly for \(a\in D_e\). Distinct binary characters are orthogonal: if \(a\ne b\), translation by a vector on which \(a+b\) evaluates to one pairs terms of opposite signs in \(\sum_x\chi_a(x)\chi_b(x)\). Thus a nonempty crossing support makes the score nonconstant. The identical argument applied to the retained frequency characters proves local nonconstancy whenever \(D_e\cap H\ne\varnothing\).

If \(D_e\) is bad, it is nonempty. Choose a maximizing row \(x_+\) and a minimizing row \(x_-\). Nonconstancy implies \(z=x_++x_-\ne0\). Every local range satisfies

\[
R_{H,e}\geq f_{H,e}(x_+)-f_{H,e}(x_-),
\]

and the differences on the right sum to \(7R_e\). For \(H_z=\{a:a\cdot z=0\}\), the two local values are equal, because every retained token has the same binary value at the two rows. Badness says that \(D_e\) is not contained in \(Q_z\), so \(D_e\cap H_z\ne\varnothing\). The local score on this particular plane is therefore nonconstant. It takes integer values, and so \(R_{H_z,e}\geq1\). Its row difference is zero, giving at least one extra unit in the sum of local ranges. We conclude from (3.2) that

\[
\Delta(e)+\Delta(1-e)\geq1
\quad\text{whenever }D_e\text{ is bad}.
\]

Complementation preserves the support and the original uniform probability law. Taking expectations in this inequality, and using nonnegativity in the other states, gives \(2\mathbb E\Delta\geq p\). Equations (2.2) and (3.1) therefore prove

\[
7A_4=\sum_H A(H)-\mathbb E\Delta
\leq75-\frac p2.
\tag{3.4}
\]

In particular, \(p\geq3/8\) implies

\[
7A_4\leq75-\frac3{16}=7\cdot\frac{171}{16}.
\tag{3.5}
\]

For smaller support bounds we retain the actual score denominator. Define

\[
N_C=2^C A_4=\sum_{e\in\mathbb F_2^C}\max_{x\in V}f_e(x).
\]

This is an integer, since every summand is an integer. Multiplying (3.4) by \(2^C\) gives

\[
7N_C\leq75\cdot2^C-p\,2^{C-1}.
\tag{3.6}
\]

Integrality has been asserted for the original \(C\)-bit score numerator, not for an expression obtained by replacing \(C\) with the cut rank.

## 4. Apply the dense-support statement to the original graph

Suppose \(m\leq13\) or \(C\leq6\). We verify every graph and probability hypothesis of candidate `D5` for the class graph constructed in Section 2.

The vertex set is exactly the finite set of original nonempty token classes. Each nonzero frequency contributes one edge, so there are exactly fifteen edges and the frequency labelling is bijective. The separation hypothesis makes the endpoints of each edge different, so the graph is loopless. It is connected by the theorem hypothesis. Every parallel edge is still its original distinct frequency-labelled edge. The values \(C\) and \(m\) are exactly the vertex count and number of distinct unordered endpoint pairs in `D5`; the present alternative \(m\leq13\) or \(C\leq6\) is exactly its numerical hypothesis.

The bits in `D5` are assigned independently and uniformly to original graph vertices. Here those vertices are the original classes, and the bits are precisely the \(e_c\) in (2.1), with no splitting, merging, or conditioning. The edge-crossing form in `D5` is the sum of the endpoint bits, which is exactly \(u_a\) in Section 2. Its support is therefore exactly \(D_e\) in (2.5). Its definition of \(Q_z\) restricts the frequency variable to nonzero vectors, whereas our displayed definition permits all of \(V\); these are identical sets because \(0\cdot z\ne1\). Both events count the empty support as good. Thus the support probability in `D5` is the same \(p\) as in (2.5), under the same full original-bit law.

Conditional on the exact statement `D5`, it follows that

\[
m\leq13\ \text{or}\ C\leq6
\quad\Longrightarrow\quad p\geq\frac38.
\tag{4.1}
\]

Equation (3.5) then gives \(A_4\leq171/16\) throughout this domain. In particular this single application covers every class count from two through six and every multiplicity pattern with at most thirteen distinct unordered endpoint pairs, at all allowed class counts. No local-score hypothesis is transferred to a different graph or partition.

## 5. Classify the remaining multiplicities and vertex counts

Outside the domain of Section 4, one has \(7\leq C\leq16\) and \(m\geq14\). The graph has fifteen edges, so \(m\leq15\). If \(m=15\), every unordered endpoint pair occurs once and the graph is simple. If \(m=14\), let the positive multiplicities of the distinct pairs be \(k_1,\ldots,k_{14}\). Then

\[
\sum_{i=1}^{14}(k_i-1)=15-14=1.
\]

Every summand is a nonnegative integer. Exactly one pair therefore has multiplicity two, and all others have multiplicity one. There is no third copy or second doubled pair. These two forms exhaust the graphs remaining after Section 4. In particular, every invocation of a unique-doubled-edge argument below has exactly that hypothesis, not merely the existence of a parallel pair.

## 6. Exact conditional law with a unique doubled edge

Suppose \(m=14\). Let \(a,b\) be the labels of the unique doubled edge and \(u=u_a=u_b\) its form. The label \(a+b\) differs from both, and its form \(t=u_{a+b}\) is different from \(u\), because there are exactly two copies of \(u\). Thus \(u,t\) are independent nonzero forms. The event \(u=t=1\) has probability \(1/4\) and is bad by its frequency triangle.

Conditional on \(u=0\), the original uniform evaluation functional on \(W\) is uniform among those vanishing on \(u\). This is exactly the uniform dual law on \(W/\operatorname{span}\{u\}\): the restriction of a uniform vector in \(W^*\) to the codimension-one condition is uniform, and the original vertex assignments had equal multiplicities above every dual state. The quotient space has dimension \(q-1\).

The forms at precisely the two labels \(a,b\) vanish in this quotient. Indeed, every original edge form is nonzero, and the only nonzero element of \(\operatorname{span}\{u\}\) is \(u\), which occurs at just these labels. The thirteen remaining quotient forms are therefore nonzero. They span the quotient because all fifteen original forms span \(W\), while the omitted two have zero quotient image. Repeated quotient values are permitted.

We may consequently apply the exact promoted statement `D1` to the map from \(V\setminus\{0,a,b\}\) into this quotient, with dimension \(r=q-1\). An all-one triangle in that punctured domain is an actual all-crossing triangle of the original support on the branch \(u=0\), so is bad. This branch has probability \(1/2\), and is disjoint from \(u=t=1\). Thus

\[
q\geq6\implies p\geq\frac14+\frac12\cdot\frac18=\frac5{16},
\qquad
q\geq7\implies p\geq\frac14+\frac12\cdot\frac7{32}=\frac{23}{64}.
\tag{6.1}
\]

No local bits have been resampled, no endpoint orientations have been averaged, and the conditional map has exactly the nonvanishing, spanning, domain, and uniform-dual hypotheses in `D1`. The present transfer argument remains part of this candidate draft; only the punctured-domain theorem itself is promoted.

## 7. All unique-duplicate original-score rounding checks

The following calculations use (3.6) and integrality of the actual numerator \(N_C\). They do not claim that a support bound below \(3/8\) is sufficient without rounding.

For \(C=7\) with a unique doubled edge, \(q=6\), so (6.1) gives \(p\geq5/16\). Therefore

\[
7N_7\leq75\cdot128-\frac5{16}\cdot64=9580.
\]

Since \(7\cdot1368=9576\) and \(7\cdot1369=9583>9580\), the integer \(N_7\) is at most \(1368\). Hence \(A_4\leq1368/128=171/16\).

For \(C=8\) with a unique doubled edge, \(q=7\) and \(p\geq23/64\), so

\[
7N_8\leq75\cdot256-\frac{23}{64}\cdot128=19154.
\]

The target numerator is \(2736\), with \(7\cdot2736=19152\); the next numerator gives \(7\cdot2737=19159>19154\). Thus \(N_8\leq2736\) and \(A_4\leq2736/256=171/16\).

For \(C=9\) with a unique doubled edge, \(q=8\), and the same bound gives

\[
7N_9\leq75\cdot512-\frac{23}{64}\cdot256=38308.
\]

Here \(7\cdot5472=38304\), while \(7\cdot5473=38311>38308\). Hence \(N_9\leq5472\), giving \(A_4\leq5472/512=171/16\).

Each exclusion is strict at the next integer numerator. No equality at a weaker threshold is used.

## 8. Exhaustive class-count assembly using the exact dependencies

The class graph has between two and sixteen vertices by (2.3). Conditional on candidate `D5`, Section 4 handles every graph with \(m\leq13\) or \(C\leq6\). Section 5 proves that the remaining graphs have \(7\leq C\leq16\) and are either simple or have exactly one doubled edge.

First let \(7\leq C\leq9\). If there is a unique doubled edge, then \(C=7\), \(C=8\), and \(C=9\) give respectively \(q=6\), \(q=7\), and \(q=8\). The three original-score numerator calculations in Section 7, based on the exact conditional law in Section 6, cover precisely these three cases.

Suppose instead that the original class graph is simple. Define \(K\) to be the number of four-element subsets of its original class vertices whose six pairs are graph edges. The graph is finite and connected by the theorem hypotheses. By the simple-case assumption its edges are unordered distinct-vertex pairs without repetitions, and it has exactly fifteen of them. Its vertex count belongs to \(\{7,8,9\}\). These are every hypothesis of candidate `D2`, and its count is exactly this \(K\): both count vertex subsets once, without ordering the four vertices.

For candidate `D6`, the same original graph has all the required graph hypotheses. Its original frequency labelling is bijective by construction. The independent uniform vertex bits required by `D6` are exactly the original class bits of (2.1), and their edge-crossing support is exactly (2.5). The \(Q_z\) and the empty-support convention agree. The quantity denoted \(K\) in `D6` counts precisely the same four-element original vertex subsets as in `D2`; no graph alteration, relabelling of frequencies, or new probability law is used. Statement `D6` imposes no prior bound on \(K\), so both statements apply before any of the following inequalities are combined.

Their exact constants give the following conclusions, conditional on `D2` and `D6`:

\[
\begin{aligned}
C=7&:\quad K\leq9,\quad
p\geq\frac{41-K}{64}\geq\frac{41-9}{64}
=\frac12>\frac38,\\
C=8&:\quad K\leq6,\quad
p\geq\frac{59-K}{128}\geq\frac{59-6}{128}
=\frac{53}{128}>\frac{48}{128}=\frac38,\\
C=9&:\quad K\leq5,\quad
p\geq\frac{120-2K}{256}\geq\frac{120-2\cdot5}{256}
=\frac{110}{256}>\frac{96}{256}=\frac38.
\end{aligned}
\]

In all three simple cases, (3.5) therefore gives \(A_4\leq171/16\) directly. No score-numerator rounding is needed for these simple cases.

For \(C=10\), the original graph is connected and loopless, has exactly ten vertices and fifteen bijectively labelled edges, and has at least fourteen distinct unordered endpoint pairs. These are exactly the hypotheses of promoted `D3`. Its conclusion is \(p\geq201/512>192/512=3/8\), so (3.5) gives the score bound for both remaining multiplicity types.

For \(11\leq C\leq16\), the original graph is loopless, has no isolated vertices, has fifteen bijectively labelled edges, and has at least fourteen distinct unordered endpoint pairs. Its incidence rank is \(C-1\geq10\). Thus every hypothesis of promoted `D4` holds with \(\kappa=1\), and it gives \(p\geq13/32>12/32=3/8\). Equation (3.5) gives the score bound for both remaining multiplicity types here as well.

These cases exhaust every class count and multiplicity permitted by the theorem. Every graph probability statement refers to the original graph and original uniform vertex-bit law; Sections 6 and 7 account explicitly for the only conditional quotient law used. No local-score hypothesis is transferred to a modified partition.

Accordingly, conditional on `D1` through `D6`, every connected all-separated token partition whose fifteen actual local scores are at most \(5\) satisfies

\[
A_4\leq\frac{171}{16}.
\]

## 9. Exact remaining gaps and status boundary

At delivery, `D1`, `D3`, and `D4` are promoted. The exact candidate statements `D2`, `D5`, and `D6` remain external mathematical premises. Section 4 verifies the full dense-support graph and probability domain. Section 8 applies the clique bound and clique-probability formula to the same original graph and the same vertex-subset count, and combines their exact constants. Every contract is invoked with matching graph objects and original probability laws. No additional compatibility assertion is assumed. Dense support retains candidate status until its exact promotion notice is supplied.

The original-score reduction, paired loss, dense-support application, remaining-multiplicity classification, conditional transfer, arithmetic, and exhaustive assembly in this file are candidate arguments and still require the complete verification cadence for the exact future frozen version. A promoted dependency does not automatically verify its application or promote this draft. If a graph dependency is later repaired or replaced, that new version and its exact scope must be substituted in a new immutable draft or candidate version; the recorded checkpoint here must not be silently relabelled.

This theorem concerns only connected partitions with every actual local score at most \(5\). It does not yet resolve the full fixed none-sharp all-separated target, the disconnected case, high-local cases, equality of the optimum, or the infinite-game bound. No conclusion at promoted status is claimed for the assembly, and no external-family audit status is inherited.
