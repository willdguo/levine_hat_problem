# A single doubled endpoint pair — INC-SINGLE-DOUBLE-001 version 1

Status: **candidate**. Every newly derived mathematical assertion in this proof has that status. Promoted dependencies: none. The argument is self-contained and uses the original independent vertex bits throughout.

## 1. Statement and the original linear probability space

Let \(V=\mathbb F_2^4\). Let \(G\) be a finite connected loopless multigraph with vertex set \(B\), fifteen edges, and exactly fourteen distinct unordered endpoint pairs. Give its edges a bijective labelling by \(V\setminus\{0\}\). Assign independent uniform bits \(e_i\in\mathbb F_2\) to the original vertices. For an edge labelled \(x\) with endpoints \(i_x,j_x\), define

\[
D(e)=\{x\in V\setminus\{0\}:e_{i_x}+e_{j_x}=1\},
\qquad Q_z=\{x\in V:x\cdot z=1\}\quad(z\ne0).
\]

All additions and dot products in these definitions are binary. Let \(\mathcal B\) be the event that \(D(e)\) is contained in none of the \(Q_z\), and put \(p=\Pr(\mathcal B)\). We prove

\[
p\geq\frac38.
\tag{1}
\]

The empty support is good, because it is contained in every \(Q_z\).

Let the positive multiplicities of the fourteen distinct endpoint pairs be \(k_1,\ldots,k_{14}\). Since there are fifteen edges,

\[
\sum_{j=1}^{14}(k_j-1)=1.
\]

The summands are nonnegative integers, so exactly one pair occurs twice and every other pair occurs once. Let \(a,b\) be the two distinct frequency labels of the doubled pair.

Put \(C=|B|\), and let \(W\) be the binary vector space with basis \((t_i)_{i\in B}\). Associate to the edge at label \(x\) the vector

\[
w_x=t_{i_x}+t_{j_x}.
\]

It is nonzero because there are no loops. Two edge vectors are equal exactly when their unordered endpoint pairs are equal, since their coordinates indicate those two vertices. Thus \(u=w_a=w_b\ne0\), and these are its only two labelled occurrences.

Each original assignment defines a functional \(\varphi_e\in W^*\) by \(\varphi_e(t_i)=e_i\). A functional is uniquely determined by its values on a basis, and any choice of these values extends linearly, so this gives a bijection from the \(2^C\) original assignments to \(W^*\). Consequently \(\varphi_e\) is uniform on the entire dual space, and

\[
x\in D(e)\quad\Longleftrightarrow\quad\varphi_e(w_x)=1.
\tag{2}
\]

In particular \(\Pr(\varphi_e(u)=1)=1/2\): extend the nonzero vector \(u\) to a basis of \(W\), prescribe its value to be one, and choose the remaining \(C-1\) values freely. All subsequent probabilities are counts in this same full original space; no cut-space normalization is substituted for it.

## 2. Exactly four frequency normals can cover the selected branch

Suppose \(\varphi_e(u)=1\). Then both \(a,b\) belong to \(D(e)\). If the support is good and \(D(e)\subseteq Q_z\), necessarily

\[
a\cdot z=b\cdot z=1.
\tag{3}
\]

There are exactly four solutions \(z\in V\) to (3), and all are nonzero. To count them explicitly, the distinct nonzero binary vectors \(a,b\) are linearly independent: a dependence with binary coefficients would say one is zero or that they are equal. Extend them to a basis of the four-dimensional frequency space. A linear functional taking value one on \(a\) and \(b\) can be chosen freely on the two remaining basis vectors, giving four choices. Every functional on \(V\) has the form \(x\mapsto x\cdot z\) for a unique \(z\), by taking \(z\)'s coordinates to be its values on the standard basis. This proves the count. The zero vector satisfies neither equation in (3).

Fix one of these four normals. Put \(H_z=\{x:x\cdot z=0\}\). This hyperplane has eight elements: choose a coordinate where \(z\) is one, choose the other three coordinates of \(x\) freely, and the remaining coordinate is then uniquely determined. Removing zero leaves seven frequency labels. Neither \(a\) nor \(b\) is among them by (3).

It follows that the seven graph edges labelled by \(H_z\setminus\{0\}\) have distinct unordered endpoint pairs. They form a simple subgraph, retaining all original vertices, including any isolated ones. Define

\[
S_z=\operatorname{span}\{w_x:x\in H_z\setminus\{0\}\}\subseteq W,
\qquad h_z=\dim S_z.
\]

We next prove the rank bound needed for this precise subgraph.

## 3. The seven-edge simple subgraph has edge-vector rank at least four

Consider any connected component of this subgraph with \(n\) vertices, including the possibility \(n=1\). Choose a root vertex \(i_0\). For any other vertex \(i\), a path from \(i_0\) to \(i\) exists in the component. Summing its edge vectors cancels every internal vertex twice in the binary field and yields \(t_i+t_{i_0}\). Thus these \(n-1\) vectors belong to the component's edge-vector span. They are linearly independent, because the coordinate at a nonroot vertex \(i\) occurs in exactly its own displayed vector.

Every edge vector has even coordinate sum within the component. The space of such even vectors has dimension \(n-1\): choose the coordinates at all nonroot vertices freely, and the root coordinate is determined by the zero-sum condition. Hence the component's edge-vector span has dimension exactly \(n-1\). For an isolated vertex this states that the span is zero-dimensional, as required.

Let the component vertex counts be \(n_1,\ldots,n_k\) and set \(r_j=n_j-1\). Different components have disjoint coordinate supports, so their edge-vector spans form a direct sum. Therefore

\[
h_z=\sum_{j=1}^k r_j.
\tag{4}
\]

Since the subgraph is simple, component \(j\) has at most \(\binom{r_j+1}{2}\) edges. Moreover,

\[
\binom{h_z+1}{2}-\sum_{j=1}^k\binom{r_j+1}{2}
=\sum_{i<j}r_i r_j\geq0.
\]

If \(h_z\leq3\), its total number of edges would consequently be at most

\[
\sum_{j=1}^k\binom{r_j+1}{2}
\leq\binom{h_z+1}{2}\leq6,
\]

contrary to the seven edges present. Thus

\[
h_z\geq4
\tag{5}
\]

for each of the four normals in (3). Isolated vertices and disconnected local subgraphs were included throughout this proof.

## 4. Count the covering assignments in the original dual space

For the fixed normal \(z\), the condition \(D(e)\subseteq Q_z\) says precisely that no edge whose label lies in \(H_z\setminus\{0\}\) is crossing. By (2) and linearity, it is equivalent to

\[
\varphi_e|_{S_z}=0.
\tag{6}
\]

A functional satisfying (6) descends uniquely to \(W/S_z\): assign to a coset the value of any representative, which is well defined because differences lie in \(S_z\). Conversely every functional on this quotient lifts to a unique functional satisfying (6).

If \(u\in S_z\), (6) forces \(\varphi_e(u)=0\), so there are no assignments with both \(\varphi_e(u)=1\) and \(D(e)\subseteq Q_z\). If \(u\notin S_z\), its quotient coset is nonzero. Choose a basis of \(S_z\), append \(u\), and extend to a basis of \(W\). Conditions (6) prescribe zero on the first \(h_z\) vectors, and \(\varphi_e(u)=1\) prescribes one on the next. The remaining \(C-h_z-1\) values are free. This produces exactly

\[
2^{C-h_z-1}
\]

functionals satisfying both conditions. The exponent is nonnegative in this case because the chosen independent list has \(h_z+1\) vectors in \(W\). Equivalently, this is the count of functionals on the quotient with a prescribed value on its nonzero coset \(u+S_z\).

There are \(2^C\) original assignments, each giving one of the full dual functionals. Therefore, in both cases,

\[
\Pr\bigl(\varphi_e(u)=1,\ D(e)\subseteq Q_z\bigr)
\leq2^{-(h_z+1)}\leq\frac1{32}
\tag{7}
\]

by (5). This is a joint probability in the original vertex-bit law. It does not replace a conditional law by independent new edge bits.

## 5. Finish the support bound

Every good assignment with \(\varphi_e(u)=1\) is covered by at least one of the four normals in (3). Applying the union bound to their four events in (7), without asserting independence or disjointness, gives

\[
\Pr\bigl(\varphi_e(u)=1,\ e\notin\mathcal B\bigr)
\leq4\cdot\frac1{32}.
\]

Since the entire branch \(\varphi_e(u)=1\) has probability \(1/2\),

\[
\begin{aligned}
p&\geq\Pr\bigl(\varphi_e(u)=1,\ e\in\mathcal B\bigr)\\
&=\Pr(\varphi_e(u)=1)
-\Pr\bigl(\varphi_e(u)=1,\ e\notin\mathcal B\bigr)\\
&\geq\frac12-\frac4{32}=\frac38.
\end{aligned}
\]

This proves (1) for every graph and labelling in the contract. The empty support cannot occur on the selected branch, and remains good in the full probability space. No endpoint orientation, token score, local score, or additional graph assumption was used. The theorem remains **candidate** until its own required verification cadence passes.
