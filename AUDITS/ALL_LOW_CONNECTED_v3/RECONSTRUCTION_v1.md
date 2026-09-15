# Independent reconstruction — ALL-LOW-CONNECTED-001 version 3

Status: **candidate** pending comparison. This is a fresh proof-blind reconstruction of the exact contract, not a verdict on an unseen candidate. No external-family independence is claimed.

## Exact identity and inputs

The reconstructed claim is `CANDIDATES/ALL_LOW_CONNECTED_v3/CLAIM_CONTRACT_v3.md`, SHA256 `6a02b2fa85cd19aea4aa46e2f74eac36b37a1a0abc3e9522e3c5847a90fbc67b`. The accepted brief is `CANDIDATES/ALL_LOW_CONNECTED_v3/PREAUDIT_BRIEF_v3.md`, SHA256 `8d89151c9ece21ea669df17d7be7bb8e0019ff51a2ffc374e064092b65d4172d`.

Only the four files recorded in `RECONSTRUCTION_INPUT_MANIFEST_v1.md` were read as mathematical inputs. No referenced source file, candidate proof, author manifest, hostile audit, comparison, route artifact, registry, or other discussion was inspected. No mathematical computation or web access was used.

The promoted premises actually used are `D2`, `D3`, `D4`, `D5`, and `D6` from the exact authorized `PROMOTED_DEPENDENCIES_v3.md` bundle. Premise `D1` was read but is not needed by this argument. All other steps below are proved here. Each newly derived assertion in this reconstruction has the document's **candidate** status.

## Statement reconstructed

Let \(V=\mathbb F_2^4\). Partition the thirty labelled tokens \((a,b)\), with \(a\in V\setminus\{0\}\) and \(b\in\mathbb F_2\), into nonempty original classes \(B\). Assume that the two tokens at each frequency belong to different classes, that the resulting fifteen-edge class multigraph is connected, and that every actual induced rank-three score \(A(H_z)\) is at most \(5\). Then

\[
A_4(\pi)\leq\frac{171}{16}.
\]

The assertion includes every class count, orientation, frequency labeling, and edge multiplicity satisfying these hypotheses. All expectations below use the original independent fair class bits.

## 1. A support probability bound

For the edge at frequency \(a\), let its endpoints be \(i_a=c_\pi(a,0)\) and \(j_a=c_\pi(a,1)\). For an original assignment \(e\in\mathbb F_2^B\), put

\[
D(e)=\{a\in V\setminus\{0\}:e_{i_a}\ne e_{j_a}\},
\qquad
Q_z=\{a\in V\setminus\{0\}:a\cdot z=1\}.
\]

Call the event

\[
\mathcal B=\{e:D(e)\nsubseteq Q_z\text{ for every }z\in V\setminus\{0\}\}
\]

and set \(p=\Pr(\mathcal B)\). We first prove

\[
p\geq\frac38.
\tag{1}
\]

Write \(C=|B|\) and let \(m\) be the number of distinct unordered endpoint pairs represented by the fifteen edges. All graph edges are loopless by separation. The edge-to-frequency map is a bijection onto \(V\setminus\{0\}\). Each original class occurs at an edge endpoint, since each class is nonempty, so there are no isolated vertices.

### 1.1 The case of exactly fourteen distinct endpoint pairs

We give an elementary bound that is valid without a restriction on \(C\). If \(m=14\), precisely one pair is represented twice, with distinct frequency labels \(a,b\); every other endpoint pair occurs once. The nonzero binary vectors \(a,b\) are linearly independent, because they are distinct.

Let \(W=\mathbb F_2^B\) have coordinate basis \((t_i)_{i\in B}\). Associate to an edge with endpoints \(i,j\) the nonzero vector \(t_i+t_j\). Let \(u\) be the vector of the doubled pair. An assignment \(e\) determines the linear functional

\[
\varphi_e:W\longrightarrow\mathbb F_2,
\qquad
\varphi_e(t_i)=e_i.
\]

Because all original bits are independent and uniform, \(\varphi_e\) is uniform over the full dual \(W^*\). In particular, \(\Pr(\varphi_e(u)=1)=1/2\).

Suppose that \(\varphi_e(u)=1\) and that \(D(e)\subseteq Q_z\). Both \(a\) and \(b\) belong to \(D(e)\), so

\[
a\cdot z=b\cdot z=1.
\tag{2}
\]

There are exactly four vectors \(z\in V\) satisfying (2): the map \(z\mapsto(a\cdot z,b\cdot z)\) has rank two. All four are nonzero.

Fix one such \(z\), and let \(S_z\subseteq W\) be the span of the edge vectors at the seven labels in \(H_z\setminus\{0\}\). Neither \(a\) nor \(b\) lies in \(H_z\), so these seven edges have distinct endpoint pairs and form a simple graph, possibly with isolated vertices and multiple connected components. We claim

\[
h_z:=\dim S_z\geq4.
\tag{3}
\]

To prove (3), consider the connected components of this seven-edge simple graph, with vertex counts \(n_1,\ldots,n_k\), including isolated vertices if desired. In a component with root \(v_0\), path sums of edge vectors give every vector \(t_v+t_{v_0}\) for \(v\ne v_0\). These vectors are linearly independent, and each edge vector has even coordinate sum within that component. Thus its edge-vector span has dimension \(n_j-1\). The coordinate supports of different components are disjoint, so

\[
h_z=\sum_{j=1}^k(n_j-1).
\]

Set \(r_j=n_j-1\). Simplicity bounds the number of edges of component \(j\) by \(\binom{r_j+1}{2}\). Consequently, if \(h_z\leq3\), the total number of edges would be at most

\[
\sum_{j=1}^k\frac{r_j(r_j+1)}2
\leq\frac{h_z(h_z+1)}2
\leq6.
\]

The middle inequality follows by expanding \((\sum_j r_j)^2\), whose cross terms are nonnegative. This contradicts the presence of seven edges and proves (3).

The condition \(D(e)\subseteq Q_z\) is exactly \(\varphi_e|_{S_z}=0\). A functional satisfying this condition descends to the quotient \(W/S_z\): this quotient identifies two vectors when their difference belongs to \(S_z\). If \(u\in S_z\), no such functional has \(\varphi_e(u)=1\). If \(u\notin S_z\), the additional condition \(\varphi_e(u)=1\) prescribes its value at the nonzero quotient vector \(u+S_z\). There are then precisely

\[
2^{\dim W-h_z-1}
\]

functionals satisfying both conditions, out of \(2^{\dim W}\) total. This count follows by extending a basis of \(S_z\) by \(u\), then to a basis of \(W\), and choosing all remaining functional values freely. Hence, in both cases,

\[
\Pr\bigl(\varphi_e(u)=1,\ D(e)\subseteq Q_z\bigr)
\leq2^{-(h_z+1)}\leq\frac1{32}.
\]

Every assignment with \(\varphi_e(u)=1\) outside \(\mathcal B\) is covered by one of the four choices in (2). The union bound therefore gives

\[
\Pr\bigl(\varphi_e(u)=1,\ e\notin\mathcal B\bigr)\leq\frac4{32}.
\]

It follows that

\[
p\geq\Pr\bigl(\varphi_e(u)=1,\ e\in\mathcal B\bigr)
\geq\frac12-\frac4{32}=\frac38.
\tag{4}
\]

No endpoint orientations, local-score assumptions, or restrictions on the other bits entered this argument.

### 1.2 Exhaustion of the other graph cases

If \(m\leq13\) or \(C\leq6\), apply promoted premise `D5`. Its graph is connected and loopless, has exactly fifteen edges, and has the required bijective frequency labeling. Its probability law is precisely the original vertex-bit law used here. It gives (1).

The remaining case has \(m\geq14\) and \(C\geq7\). When \(m=14\), (4) gives (1). We can therefore assume \(m=15\), so the graph is simple.

For \(C\in\{7,8,9\}\), let \(K\) count the four-vertex cliques. The graph satisfies every hypothesis of both promoted premises `D2` and `D6`: it is finite, connected, simple, has exactly fifteen edges and the stated vertex count, and its labeling is bijective. Combining their inequalities gives, respectively,

\[
\begin{aligned}
C=7&:\quad p\geq\frac{41-9}{64}=\frac12\geq\frac38,\\
C=8&:\quad p\geq\frac{59-6}{128}=\frac{53}{128}\geq\frac38,\\
C=9&:\quad p\geq\frac{120-2\cdot5}{256}=\frac{110}{256}\geq\frac38.
\end{aligned}
\]

For \(C=10\), apply promoted premise `D3`: the graph is a connected loopless multigraph on ten vertices with fifteen edges and at least fourteen distinct endpoint pairs, and the labeling and bit law coincide with its stated objects. It yields

\[
p\geq\frac{201}{512}\geq\frac{192}{512}=\frac38.
\]

For \(C\geq11\), apply promoted premise `D4`. There are no isolated vertices, there are fifteen edges and at least fourteen represented endpoint pairs, and the graph has one connected component. Its required rank expression is therefore

\[
|B|-\kappa=C-1\geq10.
\]

With the same bijective labeling and independent bits, its conclusion is

\[
p\geq\frac{13}{32}\geq\frac38.
\]

These cases exhaust all connected class graphs. Thus (1) holds for the partition under consideration. In particular, no assertion about endpoint orientations or local score has been imported into a premise that does not require one.

## 2. Complementation converts maximum scores to expected ranges

For a fixed original assignment \(e\), write \(f_e\) for the global integer-valued score in the contract and define

\[
R(e)=\max_{x\in V}f_e(x)-\min_{x\in V}f_e(x).
\]

Let \(\bar e\) replace every original bit by its opposite. The two binary affine functions at a fixed nonzero frequency sum to one at every row. Summing over all fifteen frequencies gives

\[
f_{\bar e}(x)=15-f_e(x)\qquad(x\in V).
\]

The map \(e\mapsto\bar e\) is a bijection preserving the uniform distribution on all original assignments. Therefore

\[
\mathbb E\max_x f_e(x)=15-\mathbb E\min_x f_e(x),
\qquad
\mathbb E R(e)=2A_4(\pi)-15.
\tag{5}
\]

For a hyperplane \(H=H_z\), let

\[
f_{H,e}(x)=\sum_{a\in H\setminus\{0\}}\sum_{b\in\mathbb F_2}
e_{c_\pi(a,b)}\bigl(a\cdot x+b\bmod2\bigr),
\]

and let \(r_H(e)\) be the maximum of this function over \(V\) minus its minimum over \(V\).

The map \(V\to H^*\) sending \(x\) to the functional \(a\mapsto a\cdot x\) is surjective. Indeed, its kernel is \(H^\perp\), which has dimension one, so its image has dimension three, the dimension of \(H^*\). Thus the extrema over the sixteen global rows coincide with the extrema over all eight local functionals required by the contract. The original surviving bits are independent and uniform, with exactly the joint law specified for the local score; deleting unused bits does not change this marginal law. Hence

\[
\mathbb E\max_x f_{H,e}(x)=A(H).
\]

Local complementation has total score seven at every row. Applying the same calculation as in (5), now with seven frequencies, gives

\[
\mathbb E r_H(e)=2A(H)-7\leq3.
\tag{6}
\]

There are fifteen hyperplanes. By linearity of expectation, without asserting independence between different restrictions,

\[
\mathbb E\sum_H r_H(e)\leq45.
\tag{7}
\]

## 3. A pointwise range inequality with a support defect

For every assignment \(e\), we prove

\[
\sum_H r_H(e)\geq7R(e)+\mathbf 1_{\mathcal B}(e).
\tag{8}
\]

Choose a maximizing row \(x_+\) and a minimizing row \(x_-\) that are distinct. If the global range is positive, any such maximizing and minimizing rows are distinct. If the range is zero, every row is both maximizing and minimizing, so two distinct rows can still be selected. Put

\[
z=x_++x_-\ne0,
\qquad
\Delta_H=f_{H,e}(x_+)-f_{H,e}(x_-).
\]

Each \(r_H(e)\) is at least \(\Delta_H\), even when \(\Delta_H\) is negative. Each nonzero frequency lies in exactly seven of the fifteen hyperplanes: the vectors orthogonal to that frequency form an eight-element subspace, of which seven vectors are nonzero. Therefore each of its two token contributions is counted seven times, and

\[
\sum_H\Delta_H
=7\bigl(f_e(x_+)-f_e(x_-)\bigr)=7R(e).
\tag{9}
\]

For the particular hyperplane \(H_z\), the two rows give the same local functional, since \(a\cdot(x_++x_-)=0\) for every \(a\in H_z\). Thus

\[
\Delta_{H_z}=0.
\tag{10}
\]

If \(e\in\mathcal B\), the set \(D(e)\) is not contained in \(Q_z\). All its labels are nonzero, so there exists

\[
a_0\in D(e)\cap\bigl(H_z\setminus\{0\}\bigr).
\tag{11}
\]

We show explicitly that (11) makes the local score nonconstant. For \(a\in H_z\setminus\{0\}\) and \(\lambda\in H_z^*\), write \(\chi_a(\lambda)=(-1)^{\lambda(a)}\). Directly expanding the two token values gives the local score as

\[
\frac12\sum_{a\in H_z\setminus\{0\}}
\bigl(e_{c_\pi(a,0)}+e_{c_\pi(a,1)}\bigr)
+
\frac12\sum_{a\in H_z\setminus\{0\}}
\bigl(e_{c_\pi(a,1)}-e_{c_\pi(a,0)}\bigr)\chi_a(\lambda).
\tag{12}
\]

The nonconstant characters in (12) are linearly independent. To see this directly, their uniform averages vanish: for any nonzero \(a\), translation by a functional taking value one at \(a\) pairs opposite character values. Also \(\chi_a\chi_b=\chi_{a+b}\), so the average product is zero for distinct \(a,b\) and one for \(a=b\). Multiplying a constant function by \(\chi_{a_0}\) and averaging therefore gives zero, whereas multiplying (12) by \(\chi_{a_0}\) and averaging gives

\[
\frac12\bigl(e_{c_\pi(a_0,1)}-e_{c_\pi(a_0,0)}\bigr)\ne0
\]

by (11). This proves nonconstancy. The score takes integer values, so its range satisfies \(r_{H_z}(e)\geq1\).

Consequently, each summand in

\[
\sum_H r_H(e)-7R(e)=\sum_H\bigl(r_H(e)-\Delta_H\bigr)
\]

is nonnegative by (9), and, on \(\mathcal B\), its \(H_z\) summand is at least one by (10)--(12). This proves (8). If \(D(e)\) is empty, then it is a subset of every \(Q_z\), so the indicator in (8) is zero, as required; no special convention has changed the event.

## 4. Conclusion and scope

Take expectations in (8), use (7), and then use (1). This gives

\[
45\geq7\mathbb E R(e)+p
\geq7\mathbb E R(e)+\frac38.
\]

All quantities here are taken under the same original assignment law. Rearrangement yields

\[
\mathbb E R(e)
\leq\frac{45-3/8}{7}
=\frac{51}{8}.
\]

Finally, (5) gives

\[
A_4(\pi)
=\frac{15}{2}+\frac12\mathbb E R(e)
\leq\frac{15}{2}+\frac{51}{16}
=\frac{171}{16}.
\]

This proves the exact connected, all-separated, all-local-score-at-most-five contract. The argument includes original assignments with zero score range, the zero global row, every local functional, absent local classes, singleton classes, parallel edges, arbitrary vertex degrees, and arbitrary endpoint orientations. It uses only local marginal distributions and never treats different hyperplane restrictions as independent. It does not assert the full campaign target or any infinite-game conclusion.

## Dependency ledger

- `D2`, `INC-CLIQUE-BOUND-001 version 1`: used only to bound the clique count of the connected simple fifteen-edge graph when \(C\in\{7,8,9\}\).
- `D6`, `INC-CLIQUE-PROBABILITY-001 version 1`: applied to that same graph, labeling, and original bits, then combined with `D2`.
- `D3`, `INC_RANK_NINE_TREE_v1`: used only for the ten-vertex case with at least fourteen distinct endpoint pairs.
- `D4`, `INC-SPARSE-SHORT-CYCLES-001 version 1`: used only for the connected case \(C\geq11\), with rank expression \(C-1\geq10\).
- `D5`, `INC-DENSE-SUPPORT-001 version 1`: used only when \(m\leq13\) or \(C\leq6\).
- `D1`, `INC-PUNCTURED-TRIANGLE-UNION-001 version 1`: authorized and read, but not used.

The reconstruction implements the accepted brief's complement, range, and quotient mechanisms. Complementation is used in (5)--(6), ranges are compared pointwise in (8), and the quotient \(W/S_z\) is used to count the original assignments in the fourteen-pair graph case. None of these steps assumes an unproved reformulation of the target.
