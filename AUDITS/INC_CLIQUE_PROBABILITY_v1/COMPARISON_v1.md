# Exact comparison — `INC-CLIQUE-PROBABILITY-001`, version 1

Comparison verdict: **PASS**.

Claim label: **candidate**. This comparison record does not by itself make the candidate verifier-backed or promoted. All mathematical assertions in this record are recorded at candidate status pending completion of the required cadence.

The exact reconstruction is mathematically correct, establishes every required output for every contracted object, and implements the accepted brief's component and small-vertex-cut mechanism. Its stronger intermediate counts do not change the claim, substitute a different dependency, or bypass a missing step of the candidate. This finding rests on the detailed correspondence below, rather than merely on the equality of the final outputs.

## Exact version bindings

The compared candidate is `CANDIDATES/INC_CLIQUE_PROBABILITY_v1/CANDIDATE_PROOF_v1.md`, SHA256 `012f7a44d8402201d55f7d22b7b27ceccf04f104313437ffcb8aece16ed1cb06`.

The reconstruction is `AUDITS/INC_CLIQUE_PROBABILITY_v1/RECONSTRUCTION_v1.md`, SHA256 `17bb35ebf45d9966eaff0253228d172a5b739c8bd756920c750b25ce0cce70e4`.

The exact contract is `CANDIDATES/INC_CLIQUE_PROBABILITY_v1/CLAIM_CONTRACT_v1.md`, SHA256 `d8e13c0d5316e4ac96a85ee460c2631b77d647aff134787ae35ce29a503cc49f`.

The brief is `CANDIDATES/INC_CLIQUE_PROBABILITY_v1/PREAUDIT_BRIEF_v1.md`, SHA256 `d9b68517aa1a0fb6b434f11b471ef0bb10161df07a488b99f7801ae8e9d40ce1`.

The fixed statement is `STATEMENT.md`, revision `S-0001`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.

Both input manifests were also read and checked. Their exact bindings and the complete exposure record are in `COMPARISON_INPUT_MANIFEST_v1.md`. No promoted dependencies are named by the contract, candidate, or reconstruction.

## Claim and quantified-object correspondence

The candidate and reconstruction both quantify over every finite connected simple graph \(G=(B,E)\) with exactly fifteen edges, every vertex count \(C\in\{7,8,9\}\), and every bijection \(\ell:E\to\mathbb F_2^4\setminus\{0\}\). Neither argument selects a favorable graph, labeling, bit assignment, or coordinate system.

Both use the same \(K\), namely the number of original four-element vertex subsets spanning all six possible graph edges. It is never replaced by a bound for another graph, a compressed graph, or a restricted clique family.

Both use the original independent uniform vertex bits and the original crossing-edge support \(D_\varepsilon\). Both use every nonzero \(z\) with the standard binary dot product and the same affine set \(Q_z\). Good means containment in at least one such \(Q_z\); the contracted probability is the complementary event. No existence quantifier is interchanged with an average.

The three required conclusions are unchanged:
\[
p(G,\ell)\ge\frac{41-K}{64}\quad(C=7),\qquad
p(G,\ell)\ge\frac{59-K}{128}\quad(C=8),\qquad
p(G,\ell)\ge\frac{120-2K}{256}\quad(C=9).
\]
There is no added restriction on \(K\), and each conclusion is retained even when its right-hand side is nonpositive.

The fixed hat-problem target has a broader object class. This exact contract is expressly an auxiliary theorem, with no sharpness requirement and no claim to handle disconnected graphs or multigraphs. The reconstruction preserves that scope; it does not claim to resolve the fixed target.

## Probability space and kernel-component counting

The reconstruction identifies a subset \(S\subseteq B\) with its complement. This is a fixed-point-free involution because \(B\) is nonempty. Each class contains exactly two of the \(2^C\) equally likely original assignments. Therefore its \(2^{C-1}\) classes are equally likely, and
\[
p=1-\frac{N}{2^{C-1}}
\]
holds for its number \(N\) of good classes.

The candidate counts distinct cuts instead. Its proof that these are exactly the same objects is correct: equal crossing-edge indicators for \(S,T\) imply an empty cut for \(S\mathbin\triangle T\), and connectedness forces that symmetric difference to be empty or all of \(B\). Thus its \(U\) equals the reconstruction's \(N\). The constant class is good because the empty support is contained in every \(Q_z\), and connectedness makes it the only class with empty cut. No assignments are discarded or reweighted.

For each nonzero functional, its kernel has dimension three and exactly seven nonzero vectors. Label bijectivity gives the kernel graph exactly seven edges, on all original vertices. The candidate calls this graph \(G_z\); the reconstruction calls it \(H_z\). This notation change does not change the object. In particular, the reconstruction's \(H_z\) is a graph, whereas the candidate reserves \(H_z\) for the vector-space kernel.

For any fixed \(z\), containment of the cut labels in \(Q_z\) means that no kernel-graph edge crosses the cut. Equality of bits propagates along each connected component, so this is equivalent to being a union of components. With \(k_z=c_z\) components, there are \(2^{k_z-1}\) allowed complementary classes.

The reconstruction's \(s_z,t_z\) equal the candidate's \(i_z,j_z\): isolated-vertex and two-vertex-component counts. A complementary class has at most one representative of size at most two because \(C\ge7>4\). Its exact number of nonconstant small classes allowed by \(z\) is consequently
\[
a_z=s_z+t_z+\binom{s_z}{2}.
\]
The alternatives, a singleton component, a two-vertex component, or two singleton components, are disjoint and exhaustive. Thus
\[
h_z=2^{k_z-1}-1-a_z
\]
is an exact nonnegative count. Counting the constant class once, good small classes globally, and the remaining classes by a union bound gives
\[
N\le1+g+\sum_{z\ne0}h_z,\qquad
g\le C+\binom C2.
\]
This is precisely the candidate's two-vertex charging inequality, with its upper bound for \(g\) delayed by one step. Arbitrary overlap of the fifteen events only overcounts the right-hand side.

## Component classification and clique injection

Every component with \(n_i\) vertices has at most \(\binom{n_i}{2}\) edges by simplicity. For \(r_i=n_i-1\), including zero for isolated vertices, the identity
\[
\binom{x+y+1}{2}-\binom{x+1}{2}-\binom{y+1}{2}=xy
\]
is correct. It gives total edge capacity at most \(\binom{r+1}{2}\), where \(r=\sum_i r_i=C-k_z\). Seven edges require \(r\ge4\), hence \(k_z\le C-4\).

The five positive-integer partitions of four and their capacities are exhaustively and correctly listed as
\[
(4):10,\quad (3,1):7,\quad (2,2):6,\quad
(2,1,1):5,\quad (1,1,1,1):4.
\]
Consequently equality \(k_z=C-4\) permits only one connected five-vertex seven-edge component, or components \(K_4\) and \(K_2\), with all other vertices isolated. Saturation of the capacity seven in the second case forces both complete components. The reconstruction's exceptional case is exactly the candidate's Type B, so its \(q\) equals the candidate's \(b\).

The injection into original four-cliques is valid. If distinct nonzero \(z,w\) selected the same clique, its six distinct nonzero labels would lie in the intersection of two distinct kernels. Over \(\mathbb F_2\), distinct nonzero vectors are linearly independent, and nondegeneracy of the dot product makes the corresponding pair of functionals independent. Their common kernel has dimension two and only three nonzero elements. This cannot contain six distinct nonzero labels. Therefore \(q\le K\); also \(q\le15\) because there are fifteen nonzero indices.

This is the same label-span obstruction as the candidate's argument that six labels span their three-dimensional kernel. The reconstruction additionally notes correctly that the rank-two map has four elements in every fiber, including the fiber defining \(Q_z\cap Q_w\). Thus \(\lvert Q_z\cap Q_w\rvert=4\). This fact is derived within the reconstruction, not assumed as a new dependency.

## Complete check for seven vertices

The classification gives \(k_z\le3\). At three components the only size lists are \((5,1,1)\) and \((4,2,1)\). At two components every possible size list is \((6,1),(5,2),(4,3)\); at one component it is \((7)\). These exhaust all positive partitions of seven with the permitted component count and capacity restrictions.

For three components, each nonconstant complementary class isolates exactly one component versus the other two, giving the listed smaller-side sizes \(1,1,2\) or \(1,2,3\). For two components there is exactly one nonconstant class with smaller-side size \(1,2,\) or \(3\), respectively. A connected kernel graph permits no nonconstant class. Every entry in the reconstruction's table is therefore correct.

Writing \(b\) here for the reconstruction's number of indices of size type \((4,3)\), each index permits at most one two-vertex class, and those \(b\) indices permit none. Assigning one allowing index to each good two-vertex class is injective, because no one index permits two such classes. Hence \(g_2\le15-b\).

For a three-vertex set, simplicity bounds the internal edges of it and its four-vertex complement by three and six. Since the original graph has fifteen edges,
\[
\lvert\delta_G(S)\rvert\ge15-3-6=6.
\]
The labels are distinct. Such a support cannot lie in both \(Q_z\) and \(Q_w\) for distinct indices because their intersection has size four. Thus each good three-vertex class has exactly one allowing index. The table gives exactly one such class for each index of type \((4,3)\) or exceptional type, and none otherwise, proving \(g_3=b+q\).

Every nonconstant class on seven vertices has a unique smaller representative of size one, two, or three; \(g_1\le7\). Consequently
\[
N=1+g_1+g_2+g_3
\le1+7+(15-b)+(b+q)
=23+q\le23+K.
\]
The denominator is \(64\), giving exactly the required output.

The additional uniqueness calculation is a correct optional strengthening, not a new terminal mechanism. For the needed upper bound, the weaker statement \(g_3\le b+q\), obtained directly by union counting the same table, already suffices. Moreover the table itself gives at most \(1+\mathbf1_{\mathrm{exceptional}}\) allowed nonsingleton classes per index, exactly the candidate's seven-vertex residual bound. No candidate bottleneck is bypassed.

## Complete check for eight vertices

Here \(k_z\le4\). If \(k_z\le2\), there is at most one nonconstant class. If \(k_z=3\), at least one component has at most two vertices, because otherwise there would be at least nine vertices. Such a component supplies a small class, so \(a_z\ge1\) and \(h_z\le3-1=2\).

At four components the ordinary type has three isolated vertices, giving \(a_z=3+\binom32=6\) and \(h_z=7-6=1\). The exceptional type has two isolated vertices and one two-vertex component, giving \(a_z=2+1+\binom22=4\) and \(h_z=7-4=3\). These cases prove
\[
h_z\le2+\mathbf1_{\mathrm{exceptional}}.
\]
There are at most \(8+\binom82=36\) globally small classes, hence
\[
N\le1+36+30+q=67+q\le67+K\le69+K.
\]
The denominator \(128\) gives the required lower bound \((59-K)/128\). The intermediate bound \((61-K)/128\) is also a correct consequence; it does not replace or narrow the contracted output.

The reconstruction here uses the candidate's already-established two-vertex charging framework in place of its weaker singleton charging choice. Both count the same component unions and globally charge exactly specified small vertex cuts. The reconstruction reproduces the component classification and exceptional injection rather than assuming an alternative graph invariant. This is a refinement within the accepted mechanism, not a changed mechanism.

## Complete check for nine vertices

Here \(k_z\le5\). With at most three components, \(h_z\le3\). With four components, at least two have at most two vertices: otherwise three components would each have at least three vertices and the remaining nonempty component would bring the total to at least ten. Hence \(a_z\ge s_z+t_z\ge2\), and \(h_z\le7-2=5\).

At five components the ordinary type has four isolated vertices, giving \(a_z=4+\binom42=10\) and \(h_z=15-10=5\). The exceptional type has three isolated vertices and one two-vertex component, giving \(a_z=3+1+\binom32=7\) and \(h_z=15-7=8\). Thus
\[
h_z\le5+3\mathbf1_{\mathrm{exceptional}}.
\]
There are at most \(9+\binom92=45\) small classes, and so
\[
N\le1+45+75+3q=121+3q.
\]
The previously established bounds \(q\le15\) and \(q\le K\) imply
\[
3q\le15+2K,\qquad N\le136+2K.
\]
The denominator \(256\) gives exactly the required output.

This stronger pointwise count also directly implies the candidate's pointwise bound: \(5+3e\le6+2e\) for \(e\in\{0,1\}\). Thus the reconstruction covers the same nine-vertex residual-count step and improves only its nonexceptional estimate. Its use of \(q\le15\) to write the final arithmetic introduces no mathematical dependency or changed domain.

## Mechanism, dependencies, and protocol conclusion

The accepted brief provides three definition-only hints: singleton or two-vertex cuts, hyperplane components with isolated vertices retained, and original four-cliques. The candidate and reconstruction implement all three by counting the same original cut events through component unions, removing repeated small cuts from the union bound, classifying maximal-component seven-edge graphs, and injecting the sole exceptional component type into the original clique count.

The reconstruction's complement-class notation, additional three-vertex uniqueness check, and stronger small-cut counts are internal refinements of that mechanism. They preserve every graph, label, probability, exceptional object, dependency, and required conclusion. In particular, the uniqueness refinement is dispensable for the contracted inequality, and the nine-vertex refinement implies the candidate's exact residual inequality. These explicit bridges establish mechanism correspondence.

No external theorem, promoted dependency, computational certificate, compression assertion, clique extremal theorem, sharpness assertion, or global compatibility premise appears in either proof. The author manifest records broader author exposure to another candidate, but the compared proof supplies its complete argument and the reconstruction manifest records only the accepted three-file substantive bundle. Neither manifest reports prohibited reconstruction exposure; references named in them were not opened by this comparator.

Every reconstruction step and all three required outputs pass the mathematical checks above. The exact comparison verdict is **PASS** for the versions bound in this record. This is solely the comparison stage of the cadence; it is neither a hostile-audit verdict nor a cross-family audit, and it does not promote the auxiliary theorem or resolve the full fixed target by itself.
