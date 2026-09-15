# Candidate proof — `INC-SIMPLE-SMALL-CUTS-001`, version 1

Status of every mathematical assertion in this file: **candidate**.

Promoted dependencies: none. This proof is self-contained. The source and authorship provenance are recorded in `INPUT_MANIFEST_v1.md`.

## Exact theorem

Let \(V=\mathbb F_2^4\). Let \(G=(B,E)\) be a finite connected simple graph with \(|E|=15\) and \(n=|B|\in\{7,8,9\}\), and let \(\ell:E\to V\setminus\{0\}\) be any bijection. Assign independent uniform bits \(\varepsilon_v\in\mathbb F_2\) to the vertices. For each assignment put

\[
D_\varepsilon=\{\ell(uv):uv\in E,\ \varepsilon_u\ne\varepsilon_v\}.
\]

For every nonzero \(z\in V\), put \(Q_z=\{a\in V:a\cdot z=1\}\), using the binary dot product. Define

\[
p(G,\ell)=\Pr\bigl(\text{there is no }z\in V\setminus\{0\}\text{ with }D_\varepsilon\subseteq Q_z\bigr).
\]

Then, for every such \(G\) and \(\ell\),

\[
\begin{aligned}
n=7&\implies p(G,\ell)\ge\frac{25}{64},\\
n=8&\implies p(G,\ell)\ge\frac{13}{32},\\
n=9&\implies p(G,\ell)\ge\frac{47}{128}.
\end{aligned}
\]

The probability uses all \(2^n\) original vertex-bit assignments; the empty support is contained in every \(Q_z\).

## Cuts and their probability law

For \(S\subseteq B\), let \(\delta(S)\) be the set of edges with exactly one endpoint in \(S\). Identify edge subsets with their binary indicator vectors. The map

\[
\partial:\mathbb F_2^B\longrightarrow\mathbb F_2^E,
\qquad
(\partial\varepsilon)_{uv}=\varepsilon_u+\varepsilon_v
\]

is linear, and its image \(K\) is the cut space. Connectedness implies that \(\partial\varepsilon=0\) exactly when all vertex bits are equal: equality propagates along every path. Its kernel therefore consists of the two constant assignments. Consequently \(K\) has \(2^{n-1}\) elements, and every cut has exactly two preimages. Each cut has probability \(2^{-(n-1)}\) under the stated bit law.

Call a cut covered when its label support is contained in at least one \(Q_z\), and let \(N\) be the number of covered cuts, including the zero cut. The bijection \(\ell\) identifies supports in \(E\) with their frequency-label sets without identifying any two distinct edges. Thus

\[
p(G,\ell)=1-\frac{N}{2^{n-1}}.
\tag{1}
\]

We will bound \(N\) for each permitted value of \(n\).

## Complete four-vertex subgraphs and cycle rank

For a finite connected simple graph \(J\), define its cycle rank by \(\beta(J)=|E(J)|-|V(J)|+1\), and write \(k_4(J)\) for the number of its four-vertex complete subgraphs. The cycle rank is nonnegative because a connected graph has a spanning tree. Define \(F\) on the indicated integer arguments by

| \(b\) | \(0\) | \(1\) | \(2\) | \(3\) | \(4\) | \(5\) | \(6\) | \(7\) | \(8\) | \(9\) |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| \(F(b)\) | \(0\) | \(0\) | \(0\) | \(1\) | \(1\) | \(2\) | \(5\) | \(5\) | \(6\) | \(9\) |

We prove that

\[
k_4(J)\le F(\beta(J))\qquad\text{whenever }\beta(J)\le9.
\tag{2}
\]

First, the displayed function is nondecreasing. It is also superadditive on nonnegative integer arguments whose sum is at most nine. For a pair with an argument below three, that argument contributes zero, and the assertion follows from monotonicity. The unordered pairs with both arguments at least three and sum at most nine are exactly

\[
(3,3),\ (3,4),\ (3,5),\ (3,6),\ (4,4),\ (4,5).
\]

Their sums of \(F\)-values are respectively \(2,2,3,6,2,3\), whereas the corresponding values of \(F\) at their argument sums are \(5,5,6,9,6,9\). These comparisons prove pairwise superadditivity. Repeatedly combining two arguments proves the assertion for any finite collection, since every partial sum stays in the range from zero to nine. This verifies every numerical condition on \(F\) used for splitting a graph.

Now induct on \(|V(J)|\). A connected graph on one or two vertices has no four-vertex complete subgraph, so it satisfies (2). Suppose first that \(J\) has a cut vertex \(w\). For each component \(U_i\) of \(J-w\), let \(J_i\) be the subgraph induced by \(U_i\cup\{w\}\). Each \(J_i\) is connected and has fewer vertices than \(J\). Their edges partition \(E(J)\), and

\[
\sum_i\bigl(|V(J_i)|-1\bigr)=|V(J)|-1,
\qquad
\sum_i\beta(J_i)=\beta(J).
\]

Every four-vertex complete subgraph lies in exactly one \(J_i\), because there are no edges between distinct components of \(J-w\). The induction hypotheses and superadditivity therefore give

\[
k_4(J)=\sum_i k_4(J_i)\le\sum_i F(\beta(J_i))\le F(\beta(J)).
\]

It remains to consider a graph with at least three vertices and no cut vertex. Its minimum degree \(d\) is at least two. Indeed, degree zero contradicts connectedness, and the neighbor of a degree-one vertex would be a cut vertex when the graph has at least three vertices. If \(d\ge5\), simplicity forces \(|V(J)|\ge6\), and the degree sum gives

\[
\beta(J)\ge\frac52|V(J)|-|V(J)|+1
=\frac32|V(J)|+1\ge10,
\]

contrary to the assumed range. Therefore \(d\in\{2,3,4\}\). Choose a vertex of degree \(d\). Deleting it leaves a connected graph, since there is no cut vertex, and decreases the cycle rank by \(d-1\). A four-vertex complete subgraph containing this vertex is determined by three of its neighbors, so at most \(\binom d3\) such subgraphs are lost. Induction gives, with \(b=\beta(J)\),

\[
k_4(J)\le F(b-d+1)+\binom d3.
\tag{3}
\]

For \(d=2\), the right side is \(F(b-1)\), bounded by \(F(b)\) by monotonicity; its argument is nonnegative because it is the cycle rank of the remaining connected graph. For \(d=3\), the graph has at least four vertices and the degree sum implies \(b\ge |V(J)|/2+1\ge3\). For \(b=3,4,5,6,7,8,9\), the respective values of \(F(b-2)+1\) are

\[
1,1,2,2,3,6,6,
\]

each bounded by the corresponding table value of \(F(b)\). For \(d=4\), the graph has at least five vertices and \(b\ge |V(J)|+1\ge6\). For \(b=6,7,8,9\), the values of \(F(b-3)+4\) are

\[
5,5,6,9,
\]

exactly the corresponding values of \(F(b)\). This completes the induction and proves (2).

Since the graph in the theorem has cycle rank \(16-n\), we have in particular

\[
k_4(G)\le
\begin{cases}
9,&n=7,\\
6,&n=8,\\
5,&n=9.
\end{cases}
\tag{4}
\]

## Hyperplane subgraphs and isolated vertices

For \(z\in V\setminus\{0\}\), define \(H_z=\{a\in V\setminus\{0\}:a\cdot z=0\}\). Each \(H_z\) has seven labels. The fifteen choices of \(z\) give the fifteen distinct three-dimensional linear hyperplanes with their zero vectors omitted. Let \(G_z\) be the spanning subgraph of \(G\) whose edge labels lie in \(H_z\). It has seven edges. Let \(c_z\) count all components of \(G_z\), including isolated vertices, and let \(r_z=n-c_z\) be its graphic rank.

A simple graph of graphic rank at most three has at most six edges. To prove this, let \(r_1,\ldots,r_s\) be the ranks of its nontrivial connected components. Such a component has \(r_i+1\) vertices and at most \(\binom{r_i+1}{2}\) edges. For nonnegative integers \(a,b\),

\[
\binom{a+b+1}{2}-\binom{a+1}{2}-\binom{b+1}{2}=ab\ge0.
\]

Combining component ranks therefore bounds the edge count by \(\binom{1+\sum_i r_i}{2}\), which is at most six when their sum is at most three. Thus every \(G_z\) has \(r_z\ge4\).

We next classify the nontrivial components of a seven-edge simple graph of rank four. The partitions of its total nontrivial component rank are

\[
4,\qquad3+1,\qquad2+2,\qquad2+1+1,\qquad1+1+1+1.
\]

The first partition means a connected five-vertex component with seven edges. The second has maximum edge count \(\binom42+\binom22=7\), so both components must be complete to achieve seven: they are a complete four-vertex graph and a separate edge. The last three partitions have maximum edge counts six, five, and four, respectively, and cannot occur. Including all isolated vertices, the only two possible forms at rank four are consequently:

- one connected five-vertex component with seven edges and \(n-5\) isolated vertices;
- one complete four-vertex component, one separate edge, and \(n-6\) isolated vertices.

Let \(m\) count the hyperplane subgraphs of rank four, and let \(t\) count those of the second form. Then

\[
t\le k_4(G).
\tag{5}
\]

Indeed, associate to each second-form subgraph its complete four-vertex component. This association is injective. Its six edge labels are six distinct nonzero vectors, so their linear span has dimension at least three: a binary space of dimension at most two contains at most three nonzero vectors. Since the labels lie in a three-dimensional hyperplane, their span is exactly that hyperplane. Thus the complete four-vertex component determines its hyperplane uniquely. Over \(\mathbb F_2\), a given linear hyperplane has exactly one nonzero defining normal vector under the nondegenerate dot product, so it determines \(z\) uniquely as well.

Write \(u\) for the number of degree-one vertices of \(G\), and \(v\) for the number of degree-two vertices. Let \(I\) be the total number of isolated-vertex incidences in the fifteen subgraphs \(G_z\). A vertex is isolated in \(G_z\) exactly when all its incident labels \(a\) satisfy \(a\cdot z=1\).

A degree-one vertex contributes eight incidences: one nonzero linear equation has eight solutions in \(V\). A degree-two vertex contributes four: its two distinct nonzero incident labels are linearly independent over \(\mathbb F_2\), so the two prescribed equations have four solutions. No counted solution is zero, because every prescribed right side equals one.

A vertex of degree at least three contributes at most two incidences. To see this, consider the simultaneous equations \(a\cdot z=1\) for all its distinct incident labels. If they are inconsistent, there are no solutions. If they are consistent, the incident labels must have rank at least three. Rank at most one permits fewer than three distinct nonzero vectors; at rank two, three distinct nonzero vectors are precisely the three nonzero vectors in that two-dimensional span and sum to zero. Giving all three dot products the value one would assign zero the value one after summation, a contradiction. A consistent linear system of rank at least three in a four-dimensional vector space has at most two solutions. Again every such solution is nonzero.

Connectedness and \(n\ge7\) exclude degree-zero vertices. Summing the incidence bounds gives

\[
I\le8u+4v+2(n-u-v)=2n+6u+2v.
\tag{6}
\]

Counting only incidences in rank-four subgraphs yields

\[
(n-5)m-t\le I,
\qquad
m\le\frac{2n+6u+2v+t}{n-5}.
\tag{7}
\]

This count includes isolated vertices whose class bits still occur in the original probability space.

## Covered-cut multiplicities and all small-cut collisions

For nonzero \(z\), let \(K_z\) consist of the cuts whose label supports are contained in \(Q_z\). A vertex assignment produces such a cut precisely when its endpoint bits agree on every edge of \(G_z\), which is equivalent to being constant on each connected component of \(G_z\). There are \(2^{c_z}\) such assignments. Every cut still has exactly two preimages under the original cut map, so

\[
|K_z|=2^{c_z-1}=2^{n-r_z-1}.
\tag{8}
\]

In particular, a rank-four hyperplane subgraph contributes \(2^{n-5}\), and each other hyperplane contributes at most \(2^{n-6}\).

Let \(a_1\) and \(a_2\) be the numbers of cut-space elements with support sizes one and two, respectively. Every one-edge support lies in exactly eight of the sets \(Q_z\), since a single nonzero label gives one equation with right side one. Every two-edge support lies in exactly four, since its two distinct nonzero labels are linearly independent. These counts show in particular that all such small cuts are covered, regardless of the labelling.

For each nonzero covered cut \(k\), let \(\mu(k)\) count the nonzero \(z\) with \(k\in K_z\). Then

\[
\sum_{z\ne0}(|K_z|-1)=\sum_{\substack{k\in K\text{ covered}\\k\ne0}}\mu(k).
\]

There is one copy of every nonzero covered cut on the right. A one-edge cut has seven extra copies and a two-edge cut has three; all remaining extra copies are nonnegative. Counting the zero cut once thus proves

\[
\begin{aligned}
N
&\le1+\sum_{z\ne0}(|K_z|-1)-7a_1-3a_2\\
&\le15\cdot2^{n-6}-14+2^{n-6}m-7a_1-3a_2.
\end{aligned}
\tag{9}
\]

Here the second inequality follows by bounding the \(m\) rank-four terms in (8) by \(2^{n-5}\) and the other \(15-m\) terms by \(2^{n-6}\). No independence between hyperplane events has been assumed.

We now justify the following lower bounds, including distinctness within and between the relevant collections:

\[
a_1\ge u,
\qquad
a_2\ge v+\binom u2.
\tag{10}
\]

Each degree-one vertex \(x\) gives the cut \(\delta(\{x\})\) consisting of its unique incident edge. Two leaves cannot be adjacent: if they were, their edge would be a connected component on two vertices, contrary to connectedness and \(n\ge7\). Hence distinct leaves have distinct incident edges, proving \(a_1\ge u\).

Each degree-two vertex \(w\) gives the two-edge cut \(\delta(\{w\})\). These cuts are distinct for distinct degree-two vertices. If two vertices \(w\ne w'\) had the same two incident edges, each of those edges would have to be incident to both \(w\) and \(w'\). This would require two different edges joining the same pair of vertices, excluded by simplicity.

Each pair of leaves \(\{x,y\}\) gives the two-edge cut \(\delta(\{x,y\})\), because the leaves are not adjacent and their incident edges are distinct. Distinct unordered pairs of leaves give distinct cuts: each leaf has a distinct incident edge, so equality of the two edge sets forces equality of the pairs.

Finally, suppose the cut supplied by a degree-two vertex \(w\) coincided with that supplied by leaves \(x,y\). The vertex \(w\) is neither leaf. Equality of edge sets says that both leaf edges are incident to \(w\), and therefore those edges are \(wx\) and \(wy\). Since \(w\) has degree two and \(x,y\) have degree one, these three vertices would form a connected component with no edge to any other vertex. This contradicts connectedness and \(n\ge7\). Thus the degree-two-vertex cuts and the leaf-pair cuts never collide. These arguments prove (10). Support-size differences also ensure no cut counted in \(a_1\) is counted in \(a_2\).

Combining (7), (9), and (10), with \(\binom u2=u(u-1)/2\) for every nonnegative integer \(u\), supplies the desired bounds on \(N\).

## Evaluation for the three allowed vertex counts

For \(n=7\), equations (4) and (5) give \(t\le9\). Consequently

\[
\begin{aligned}
N
&\le16+2m-7u-3v-3\binom u2\\
&\le16+(14+6u+2v+9)-7u-3v-3\binom u2\\
&=39-u-v-3\binom u2\le39.
\end{aligned}
\tag{11}
\]

Every term subtracted in the last line is nonnegative.

For \(n=8\), equations (4) and (5) give \(t\le6\). Thus

\[
\begin{aligned}
N
&\le46+4m-7u-3v-3\binom u2\\
&\le46+\frac43(16+6u+2v+6)-7u-3v-3\binom u2\\
&=\frac{226}{3}+u-\frac v3-3\binom u2.
\end{aligned}
\tag{12}
\]

For nonnegative integer \(u\), the expression \(u-3\binom u2\) is at most one. It has values zero and one at \(u=0,1\), and its change from \(u\) to \(u+1\) is \(1-3u\), which is negative for every \(u\ge1\). Since \(v\ge0\), equation (12) gives \(N\le229/3\). The quantity \(N\) is an integer, hence

\[
N\le76\qquad(n=8).
\tag{13}
\]

For \(n=9\), first suppose that \(G\) contains a complete four-vertex subgraph. Each of those four vertices has degree at least three, so \(u+v\le5\). Equations (4) and (5) give \(t\le5\). Applying the same inequalities yields

\[
\begin{aligned}
N
&\le106+8m-7u-3v-3\binom u2\\
&\le106+2(18+6u+2v+5)-7u-3v-3\binom u2\\
&=152+5u+v-3\binom u2\\
&\le157+4u-3\binom u2.
\end{aligned}
\tag{14}
\]

For every nonnegative integer \(u\), the expression \(4u-3\binom u2\) is at most five: its values at \(u=0,1,2\) are zero, four, and five, while its change from \(u\) to \(u+1\) is \(4-3u<0\) for every \(u\ge2\). Therefore (14) gives \(N\le162\).

If \(n=9\) and \(G\) contains no complete four-vertex subgraph, then (5) gives \(t=0\). Now \(u+v\le9\), so

\[
\begin{aligned}
N
&\le106+2(18+6u+2v)-7u-3v-3\binom u2\\
&=142+5u+v-3\binom u2\\
&\le151+4u-3\binom u2\le156\le162.
\end{aligned}
\tag{15}
\]

Both alternatives for \(n=9\) therefore give \(N\le162\).

## Conversion to the required probabilities

Substituting (11), (13), and the bound for \(n=9\) into the exact probability law (1) gives

\[
\begin{aligned}
n=7:\quad p(G,\ell)&\ge\frac{64-39}{64}=\frac{25}{64},\\
n=8:\quad p(G,\ell)&\ge\frac{128-76}{128}=\frac{13}{32},\\
n=9:\quad p(G,\ell)&\ge\frac{256-162}{256}=\frac{47}{128}.
\end{aligned}
\]

This proves all outputs in `CLAIM_CONTRACT_v1.md`, including arbitrary bijective frequency labellings, the original vertex-bit law, and the empty-support convention. It asserts no token-score conclusion or resolution of the full fixed hat-problem conjecture.
