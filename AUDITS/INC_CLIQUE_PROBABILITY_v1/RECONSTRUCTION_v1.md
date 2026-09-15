# Independent reconstruction — `INC-CLIQUE-PROBABILITY-001`, version 1

Status: **candidate**.

This is a complete argument reconstructed without reading the candidate proof, any audit, any source reference, or any search-route artifact. It proves the exact outputs in `CLAIM_CONTRACT_v1.md`. It is not a verdict on the unseen candidate. There are no promoted dependencies and no external mathematical dependencies. The complete actual-input record is `RECONSTRUCTION_INPUT_MANIFEST_v1.md`.

## Contract and conventions

Let \(G=(B,E)\) be any finite connected simple graph with \(|E|=15\), let \(C=|B|\in\{7,8,9\}\), and let \(\ell:E\to\mathbb F_2^4\setminus\{0\}\) be any bijection. Let \(K\) count the four-element vertex subsets spanning all six edges of a four-clique.

Write a vertex-bit assignment as its set \(S\subseteq B\) of vertices with bit one. Its crossing-edge set is
\[
\delta_G(S)=\{uv\in E:\text{ exactly one of }u,v\text{ belongs to }S\}.
\]
For \(z\ne0\), set
\[
Q_z=\{a\in\mathbb F_2^4:a\cdot z=1\}.
\]
Call an assignment good if \(\ell(\delta_G(S))\subseteq Q_z\) for at least one nonzero \(z\). This is exactly the event complementary to the event defining \(p(G,\ell)\).

Identify \(S\) with \(B\setminus S\). These complementary assignments have the same crossing edges and the same good/bad status. Every equivalence class has exactly two assignments, so there are \(2^{C-1}\) equally likely classes. Denote the number of good classes by \(N\). Consequently,
\[
p(G,\ell)=1-\frac{N}{2^{C-1}}.
\]
All assignments in the original probability space are represented here. The class of the two constant assignments is good and will always be counted exactly once. Because \(G\) is connected, this is the only class with empty crossing-edge set.

## Kernel graphs and their cut counts

For each nonzero \(z\), let \(H_z\) be the graph on all the original vertices \(B\) whose edges are those with labels in \(\ker(a\mapsto a\cdot z)\). A nonzero binary functional on a four-dimensional vector space has a three-dimensional kernel, containing seven nonzero vectors. Bijectivity of \(\ell\) therefore gives exactly seven edges in \(H_z\).

An assignment \(S\) is good with this particular \(z\) precisely when no edge of \(H_z\) crosses \(S\). This holds precisely when \(S\) is a union of connected components of \(H_z\): if \(S\) is such a union, each edge has both ends on the same side; conversely, absence of crossing edges transports equality of vertex bits along every path in a component.

Let \(k_z\) be the number of components of \(H_z\), including isolated vertices. Assigning one bit to each component gives \(2^{k_z}\) assignments, or \(2^{k_z-1}\) complementary classes. One of these is the constant class.

Call a nonconstant class small if it has a representative vertex set of size one or two. Such a representative is unique because \(C\ge7\): two different sides of one complementary class cannot both have size at most two. If \(s_z\) and \(t_z\) count components of \(H_z\) having respectively one and two vertices, then the number of small classes allowed by \(z\) is exactly
\[
a_z=s_z+t_z+\binom{s_z}{2}.
\]
Indeed, a one-vertex representative must be an isolated vertex; a two-vertex representative must be either one two-vertex component or two isolated vertices. These possibilities are distinct and exhaust the unions of components of size one or two.

Thus
\[
h_z=2^{k_z-1}-1-a_z
\]
is exactly the number of nonconstant, nonsmall classes allowed by \(z\). If \(g\) denotes the number of small classes that are good for at least one \(z\), union counting gives
\[
N\le 1+g+\sum_{z\ne0}h_z,
\qquad
g\le C+\binom C2.
\]
There is no independence assumption here. A nonsmall class allowed by several different kernel graphs is simply counted several times on the right.

## The seven-edge component classification

The following component facts apply to every \(H_z\).

For a component having \(n_i\) vertices, write \(r_i=n_i-1\), including \(r_i=0\) for isolated vertices. Its edge count is at most \(\binom{r_i+1}{2}\). Put \(r=\sum_i r_i=C-k_z\). For nonnegative integers \(x,y\),
\[
\binom{x+y+1}{2}
-\binom{x+1}{2}
-\binom{y+1}{2}=xy\ge0.
\]
Repeated application gives
\[
7=|E(H_z)|\le\sum_i\binom{r_i+1}{2}\le\binom{r+1}{2}.
\]
If \(r\le3\), the last expression is at most six. Therefore
\[
r\ge4,\qquad k_z\le C-4.
\]

When \(k_z=C-4\), we have \(r=4\). The positive integers \(r_i\) partition four. Their possible lists and maximum total edge counts are:
\[
\begin{array}{c|c}
\text{positive }r_i&\text{maximum edges}\\ \hline
(4)&10\\
(3,1)&7\\
(2,2)&6\\
(2,1,1)&5\\
(1,1,1,1)&4
\end{array}
\]
The seven-edge requirement leaves exactly two possibilities:

- One connected component has five vertices and seven edges; all other vertices are isolated.
- The nontrivial components have four and two vertices and, to attain seven edges, are exactly \(K_4\) and \(K_2\); all other vertices are isolated.

Call the second possibility exceptional, and let \(q\) be the number of nonzero \(z\) for which it occurs.

We have
\[
q\le15,\qquad q\le K.
\]
The first bound counts all nonzero \(z\). For the second, associate an exceptional \(z\) with its four-vertex component, a four-clique of \(G\). This association is injective. To prove this, suppose two distinct nonzero vectors \(z,w\) gave the same four-clique. Over \(\mathbb F_2\), distinct nonzero vectors are linearly independent. The map
\[
a\longmapsto(a\cdot z,a\cdot w)
\]
has rank two: a linear relation between its two coordinate functionals would be a linear relation between \(z,w\), since the standard dot product is nondegenerate. Its kernel therefore has four elements, only three of which are nonzero. Yet all six distinct edge labels of that four-clique would have to lie in this kernel. This contradiction proves injectivity.

We will also use that, for distinct nonzero \(z,w\), the same rank-two map has every fiber of size four. In particular,
\[
|Q_z\cap Q_w|=4.
\]

## The case with seven vertices

Here \(k_z\le3\). If \(k_z=3\), the classification just proved gives component sizes \(5,1,1\), or the exceptional sizes \(4,2,1\). If \(k_z=2\), the possible sizes are \(6,1\), \(5,2\), and \(4,3\). If \(k_z=1\), there is no nonconstant allowed class.

For completeness, the representatives of all the nonconstant allowed classes, chosen on the smaller side, have the following sizes:
\[
\begin{array}{c|c}
\text{component sizes}&
\text{sizes of the nonconstant representatives}\\ \hline
(5,1,1)&1,1,2\\
(4,2,1)&1,2,3\\
(6,1)&1\\
(5,2)&2\\
(4,3)&3\\
(7)&\text{none}
\end{array}
\]
For three components the three nonconstant complementary classes correspond to each individual component versus the other two; for two components there is only their separating class. These descriptions give every entry of the table.

Let \(b\) count those \(z\) whose components have sizes \(4,3\), and let \(g_i\) count good classes whose smaller representative has size \(i\), for \(i=1,2,3\). Every \(z\) allows at most one two-vertex class, and the \(b\) vectors counted above allow none. Each good two-vertex class is allowed by at least one vector \(z\). Choosing one such vector for each class yields an injection into the vectors not counted by \(b\), because a vector cannot allow two such classes. Hence
\[
g_2\le15-b.
\]

Every three-vertex set \(S\subseteq B\) has at least six crossing edges. In fact,
\[
|\delta_G(S)|
=15-|E(G[S])|-|E(G[B\setminus S])|
\ge15-\binom32-\binom42=6.
\]
Because two distinct \(Q_z,Q_w\) intersect in only four labels, a good three-vertex class can be allowed by only one vector \(z\).

The table shows that a vector allows a three-vertex class exactly when it is counted by \(b\) or is exceptional. Each of those vectors allows exactly one such class. The uniqueness just proved ensures that classes contributed by different vectors cannot coincide. Thus
\[
g_3=b+q.
\]
Since \(g_1\le7\), and every nonconstant class on seven vertices has exactly one smaller representative of size one, two, or three,
\[
N=1+g_1+g_2+g_3
\le1+7+(15-b)+(b+q)
=23+q\le23+K.
\]
Using \(2^{C-1}=64\), we obtain
\[
p(G,\ell)\ge1-\frac{23+K}{64}
=\frac{41-K}{64}.
\]

## The case with eight vertices

Here \(k_z\le4\). We show for every vector \(z\) that
\[
h_z\le2+\mathbf 1_{\{z\text{ is exceptional}\}}.
\]

If \(k_z\le2\), there is at most one nonconstant allowed class, so \(h_z\le1\).

If \(k_z=3\), at least one component has at most two vertices, because three components each having at least three vertices would require nine vertices. Therefore \(a_z\ge1\). Since \(2^{k_z-1}-1=3\), this yields \(h_z\le2\).

If \(k_z=4\), the seven-edge classification applies. In its first possibility, there is a five-vertex component and three isolated vertices. Then \(a_z=3+\binom32=6\) and \(h_z=7-6=1\). In its exceptional possibility, there are a four-clique, one two-vertex component, and two isolated vertices. Then \(a_z=2+1+\binom22=4\) and \(h_z=7-4=3\). This proves the asserted pointwise bound in every case.

There are at most \(8+\binom82=36\) small classes, so
\[
N\le1+36+\sum_{z\ne0}h_z
\le1+36+30+q
=67+q
\le67+K
\le69+K.
\]
Consequently the contracted output holds:
\[
p(G,\ell)\ge1-\frac{69+K}{128}
=\frac{59-K}{128}.
\]
The preceding count also gives the stronger lower bound \((61-K)/128\), but the required output is the displayed contracted inequality.

## The case with nine vertices

Here \(k_z\le5\). We show for every vector \(z\) that
\[
h_z\le5+3\mathbf 1_{\{z\text{ is exceptional}\}}.
\]

If \(k_z\le3\), the total number of nonconstant allowed classes is at most three, so \(h_z\le3\).

If \(k_z=4\), at least two components have at most two vertices. Otherwise at least three components would each have at least three vertices, and the fourth, being nonempty, would require a tenth vertex. Thus \(s_z+t_z\ge2\), giving \(a_z\ge2\). There are seven nonconstant allowed classes, so \(h_z\le7-2=5\).

If \(k_z=5\), the seven-edge classification again applies. In its first possibility there is a five-vertex component and four isolated vertices. We have \(a_z=4+\binom42=10\) and \(h_z=15-10=5\). In its exceptional possibility there are a four-clique, one two-vertex component, and three isolated vertices. Then \(a_z=3+1+\binom32=7\) and \(h_z=15-7=8\). This proves the asserted pointwise bound.

There are at most \(9+\binom92=45\) small classes. Therefore
\[
N\le1+45+\sum_{z\ne0}h_z
\le1+45+75+3q=121+3q.
\]
Using the two independently proved bounds \(q\le15\) and \(q\le K\), we obtain
\[
3q=q+2q\le15+2K,
\qquad
N\le136+2K.
\]
Since \(2^{C-1}=256\), this is exactly
\[
p(G,\ell)\ge1-\frac{136+2K}{256}
=\frac{120-2K}{256}.
\]

## Completion and scope

The three required probability inequalities have now been derived for every graph and every edge-label bijection in the contract. The argument includes the empty support, all original vertex-bit assignments, isolated vertices in every kernel graph, and arbitrary overlaps between the events associated with different vectors \(z\). It imposes no extra restriction on \(K\). If a contracted right-hand side is nonpositive, all displayed inequalities remain valid without any change of argument.

The only properties used are the contracted graph hypotheses, the edge-label bijection, elementary counting, and binary linear algebra explicitly applied above. In particular, this reconstruction uses no external theorem, no promoted premise, no finite computational verification, and no inference from a statement equivalent to the full fixed hat-problem target.
