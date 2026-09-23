# Proof-blind reconstruction — `INC_RANK_NINE_v1`, reconstruction `v1`

Status: **candidate**.

This is an original complete argument for the exact claim contract `CANDIDATES/INC_RANK_NINE_v1/CLAIM_CONTRACT_v1.md`. Its external mathematical inputs are exactly the three files and hashes in `RECON_INPUT_MANIFEST_v1.md`. Promoted dependencies: none. The candidate proof, all audits, search discussion, and source proofs were not read. This document does not give a verdict on any unseen proof.

The original exploratory computation recorded in `EVIDENCE/INC_RANK_NINE_RECON_v1/` is not used as a premise. Every count needed here is proved below. The mechanism follows the accepted brief by expressing the event as cut-space vanishing on a frequency hyperplane, using cycle exchanges between spanning trees, and excluding a bridge configuration whose remaining graph has rank one.

## Exact theorem

Let \(W=\mathbb F_2^4\). Let \(G=(X,E)\) be a connected loopless multigraph on exactly ten vertices and fifteen edges, with at least fourteen distinct unordered endpoint pairs. Let \(\lambda:E\to W\setminus\{0\}\) be any bijection. For uniformly independent vertex bits \(\varepsilon\in\mathbb F_2^X\), set
\[
D_\varepsilon=\{\lambda(uv):uv\in E,\ \varepsilon_u+\varepsilon_v=1\}.
\]
For \(z\in W\setminus\{0\}\), set \(Q_z=\{a\in W:a\cdot z=1\}\). Then
\[
\Pr[D_\varepsilon\text{ is contained in no }Q_z]\geq\frac{99}{256}.
\]
All arithmetic in frequency coordinates and vertex bits is over \(\mathbb F_2\). Distinct parallel edges are distinct graph edges, and their frequency labels are distinct. The empty set is contained in every \(Q_z\).

## A count on nine frequency labels

Call a subset \(R\subseteq W\setminus\{0\}\) compatible if \(R\subseteq Q_z\) for at least one nonzero \(z\). This includes the empty subset.

**Counting lemma.** If \(S\subseteq W\setminus\{0\}\) has nine elements and contains no complete \(Q_z\), then at most \(311\) subsets of \(S\) are compatible.

**Proof.** Each \(Q_z\) has eight points. If \(z\ne w\) are nonzero, they are linearly independent, so the two equations \(a\cdot z=a\cdot w=1\) have exactly four solutions. In particular,
\[
\lvert Q_z\cap Q_w\rvert=4.
\]
Let \(l\) be the number of three-element subsets of \(S\) whose elements sum to zero. Let \(n_j\) be the number of nonzero \(z\) with \(\lvert S\cap Q_z\rvert=j\). The assumption on \(S\) gives \(n_8=0\), and no intersection has size greater than eight.

Every subset of size zero, one, or two is compatible: the empty set vacuously so, and one or two distinct nonzero vectors give a consistent system of one or two independent linear equations with right-hand sides all one.

A three-element subset is incompatible exactly when its three elements sum to zero. Indeed, otherwise the three vectors are independent and their equations with right-hand side one have a solution. If their sum is zero, summing the three proposed equations would give the contradiction \(0=1\).

A four-element subset is compatible exactly when it contains no three-element zero-sum subset. Necessity follows from the preceding paragraph. For sufficiency, four distinct nonzero vectors have rank at least three, since a two-dimensional binary vector space has only three nonzero vectors. At rank four their equations are independent and solvable. At rank three there is exactly one nonzero linear dependency. Without a three-element zero-sum subset, this dependency must involve all four vectors, and its four right-hand sides sum to zero. It is therefore consistent; equivalently, solve the equations on any independent triple and use the four-vector dependency for the fourth equation.

A four-element subset cannot contain two distinct three-element zero-sum subsets: two such triples have at most one common element, since two elements determine the third, so their union has at least five elements. Each of the \(l\) triples has exactly six extensions to a four-element subset of \(S\). Therefore the number of compatible subsets of sizes at most four is
\[
1+9+\binom92+\left(\binom93-l\right)+\left(\binom94-6l\right)
=256-7l.
\]

Every compatible subset of at least five points spans \(W\). To see this, if its span had dimension at most three, a nonzero linear functional restricted to that span would take the value one at at most four points; the identically zero restriction would take the value one at no points. Neither possibility permits five points in one \(Q_z\). A spanning compatible subset determines \(z\) uniquely, because values of a linear functional on a spanning set determine that functional. Hence compatible subsets of size at least five are counted exactly once by their containing halfspace. Their total number is
\[
\sum_{z\ne0}\sum_{k=5}^{\lvert S\cap Q_z\rvert}\binom{\lvert S\cap Q_z\rvert}{k}
=n_5+7n_6+29n_7,
\]
where \(\binom65+\binom66=7\) and \(\binom75+\binom76+\binom77=29\). Writing \(N(S)\) for the number of compatible subsets gives the exact identity
\[
N(S)=256-7l+n_5+7n_6+29n_7.
\]

There can be at most one seven-point intersection: two seven-element subsets of the nine-element set \(S\) intersect in at least five points, but distinct \(Q_z\)'s intersect in only four. We distinguish the two possible values of \(n_7\).

Suppose first that \(n_7=1\), and let \(Q=Q_z\) have seven points in \(S\). Write
\[
S\cap Q=Q\setminus\{p\},\qquad S\setminus Q=\{a,b\}.
\]
The vectors \(a,b\) are distinct and nonzero, and both lie in the kernel of \(x\mapsto x\cdot z\). The vector \(p\) is outside that kernel. Consequently \(a,b,p\) are linearly independent. If \(Q_w\ne Q\) has six points in \(S\), then its four-point intersection with \(Q\) and the two points \(a,b\) are all required. Thus necessarily
\[
a\cdot w=b\cdot w=1,\qquad p\cdot w=0.
\]
These three independent linear equations have exactly two solutions for \(w\in W\). Neither solution is zero. In particular, \(n_6\leq2\). Since there are fifteen nonzero normal vectors, \(n_5\leq14-n_6\). Dropping the nonpositive term \(-7l\), we obtain
\[
N(S)\leq256+(14-n_6)+7n_6+29
=299+6n_6\leq311.
\]

Suppose instead that \(n_7=0\). Every pair of distinct nonzero frequencies is contained in exactly four halfspaces, because the two prescribed values of its independent vectors give two independent linear equations on the normal vector. Double counting pairs gives
\[
\sum_j n_j\binom j2=4\binom92=144.
\]
Since each six-point intersection contributes fifteen to this sum, \(n_6\leq9\). Also \(n_5\leq15-n_6\).

For each \(a\in S\), the fourteen vectors in \(W\setminus\{0,a\}\) are partitioned into seven unordered pairs \(\{b,b+a\}\). The other eight elements of \(S\) lie among these fourteen vectors, so at least one of those seven pairs lies entirely in \(S\setminus\{a\}\). This gives a zero-sum triple in \(S\) containing \(a\). Thus every point of \(S\) lies in at least one such triple. Counting incidences of points with these triples gives \(3l\geq9\), hence \(l\geq3\). It follows that
\[
N(S)\leq256-21+(15-n_6)+7n_6
=250+6n_6\leq304\leq311.
\]
This proves the counting lemma. \(\square\)

## A spanning tree without a complete halfspace

**Tree lemma.** Under the graph hypotheses, there is a spanning tree \(T\) such that its nine frequency labels \(\lambda(T)\) contain no complete \(Q_z\).

**Proof.** First, any nine-element frequency set contains at most one complete \(Q_z\), because two distinct halfspaces have union of size \(8+8-4=12\).

We use the exchange connectivity of spanning trees, with its proof included. Given spanning trees \(T,T'\) that differ, choose an edge \(e\in T'\setminus T\). Adding \(e\) to \(T\) creates one cycle. This cycle has an edge \(f\notin T'\), since otherwise \(T'\) would contain that cycle. Removing \(f\) gives another spanning tree and increases the number of edges in common with \(T'\). Repetition transforms \(T\) into \(T'\) through changes of one edge. This remains valid in a multigraph, where a pair of parallel edges can be a cycle of length two.

Assume, for contradiction, that every spanning tree's frequency set contains a complete halfspace. Assign to each spanning tree the unique such halfspace. Two spanning trees differing by one edge have a union of ten edges. If they were assigned distinct halfspaces, their union would contain all twelve distinct frequency labels in the union of those halfspaces, which is impossible. Therefore their assigned halfspaces agree. Exchange connectivity shows that one fixed halfspace \(Q\) is contained in the frequency set of every spanning tree.

The eight graph edges labelled by \(Q\) therefore occur in every spanning tree. Each is a bridge. Indeed, if deleting one of these edges preserved connectedness, that deletion graph would possess a spanning tree, and this would be a spanning tree of \(G\) avoiding the edge, a contradiction. A finite connected graph possesses a spanning tree by successively deleting cycle edges until no cycle remains.

Remove these eight bridges. Removing a bridge increases the number of connected components by one, and each of the other selected bridges remains a bridge within its component: deleting edges cannot create an alternative path between its endpoints. The resulting graph has nine components on ten vertices. Hence exactly one component has two vertices, and the other eight components are singletons. There are seven edges remaining. Since loops are forbidden, every remaining edge lies on the unordered pair of vertices in the two-vertex component. Thus the original graph has at most nine distinct unordered endpoint pairs: at most eight contributed by the deleted edges and one by the remaining edges. This contradicts the assumption of at least fourteen distinct endpoint pairs.

The contradiction proves the tree lemma. \(\square\)

## Application to random graph cuts

For an edge \(uv\), let its cut bit be \(\delta(uv)=\varepsilon_u+\varepsilon_v\). The complete vector \(\delta\) is a binary graph cut. For a nonzero \(z\), write
\[
H_z=\{a\in W:a\cdot z=0\}.
\]
The containment \(D_\varepsilon\subseteq Q_z\) means exactly that \(\delta\) vanishes on the edge-induced subgraph whose edge labels lie in \(H_z\setminus\{0\}\).

Choose a spanning tree \(T\) from the tree lemma and put \(S=\lambda(T)\). The nine cut bits on \(T\) are jointly uniform on \(\mathbb F_2^9\). To prove this directly, root the tree at a vertex. Given any assignment of its nine edge bits and either value of the root bit, the vertex bits at successive children are determined uniquely by the edge equation. Every assignment of tree edge bits therefore has exactly two vertex-bit preimages among the \(2^{10}\) equally likely assignments.

Consequently the random set
\[
R_\varepsilon=D_\varepsilon\cap S
\]
is uniformly distributed over the \(2^9=512\) subsets of \(S\). If \(D_\varepsilon\) is contained in a halfspace, so is \(R_\varepsilon\). The counting lemma therefore yields
\[
\Pr[\exists z\ne0:\ D_\varepsilon\subseteq Q_z]
\leq\Pr[R_\varepsilon\text{ is compatible}]
\leq\frac{311}{512}.
\]
Taking complementary events gives
\[
\Pr[D_\varepsilon\text{ is contained in no }Q_z]
\geq\frac{201}{512}
\geq\frac{198}{512}
=\frac{99}{256}.
\]
The count includes the empty compatible set, so complementation implements precisely the empty-set convention in the contract. All arguments applied to every allowed graph and label bijection, without orientations, local hat scores, or further assumptions. This proves the exact contract. \(\square\)

## Dependency and output accounting

The proof uses no promoted or unpromoted external mathematical premises. Its two auxiliary lemmas are proved in this same document. The optional finite experiment supplies no premise and no certificate is needed for the argument. The graph remains the exact arbitrary graph in the contract throughout; the spanning tree is only a subgraph used to obtain a valid upper bound on the containment event. The final required output is the universally quantified probability bound in the contract; the intermediate estimate \(201/512\) is stronger and implies it without changing the hypotheses.
