# Connected all-low range proof — assembly draft version 7

Status: **candidate**. The proof is conditional on the exact candidate statement `D1`, `INC-SINGLE-DOUBLE-001` version 1. The other five statements `D2` through `D6` are promoted. The complete theorem-only dependency bundle is `ALL_LOW_DEPENDENCIES_DRAFT_v7.md`, SHA256 `d0db54dccbec8d2602016283cdaa1496dd57d8a0bd710a4da032714ed9094ced`. Author exposure and provenance are recorded separately in `AUTHOR_MANIFEST_DRAFT_v7.md`.

## 1. The theorem and original objects

Let \(V=\mathbb F_2^4\) and \(\Omega=(V\setminus\{0\})\times\mathbb F_2\). Partition these thirty labelled tokens into nonempty original classes \(B\), and write \(c(a,b)\) for the class of \((a,b)\). Assume that \(c(a,0)\ne c(a,1)\) for every nonzero frequency \(a\), and that the graph joining these two classes for every frequency is connected.

Assign independent uniform bits \(e_i\in\mathbb F_2\) to the original classes. The integer-valued global score and its expectation are

\[
f_e(x)=\sum_{a\in V\setminus\{0\}}\sum_{b\in\mathbb F_2}
e_{c(a,b)}\bigl(a\cdot x+b\bmod2\bigr),
\qquad A_4(\pi)=\mathbb E_e\max_{x\in V}f_e(x).
\tag{1}
\]

Binary values in parentheses are interpreted as integers zero or one. All original assignments and all sixteen rows, including zero, are used.

For each nonzero \(z\in V\), put \(H_z=\{a:a\cdot z=0\}\). Restrict the original classes by intersection with the tokens whose frequencies lie in \(H_z\setminus\{0\}\), deleting empty intersections without splitting or merging surviving classes. Let \(A(H_z)\) denote the actual local score: independently and uniformly bit the surviving classes, take the maximum over all eight binary linear functionals on \(H_z\), and then take the expectation. Assume

\[
A(H_z)\leq5\qquad(z\ne0).
\tag{2}
\]

We prove, conditional on the stated exact dependency `D1`, that every partition satisfying these hypotheses obeys

\[
A_4(\pi)\leq\frac{171}{16}.
\tag{3}
\]

Write \(C=|B|\). Its original class graph \(G\) is finite, connected, and loopless. It has exactly fifteen edges, bijectively labelled by \(V\setminus\{0\}\). Parallel edges retain distinct labels. No vertex is isolated, since each original class contains a token and hence is an edge endpoint. Separation implies \(C\geq2\). A connected graph on \(C\) vertices has at least \(C-1\) edges: starting from one vertex, repeatedly use connectivity to add an edge to a new vertex until every vertex is reached. Thus \(C\leq16\). This range is derived, not imposed as an additional hypothesis.

Let \(m\) be the number of distinct unordered endpoint pairs. For the edge at \(a\), with endpoints \(i_a=c(a,0)\), \(j_a=c(a,1)\), define

\[
D(e)=\{a\in V\setminus\{0\}:e_{i_a}\ne e_{j_a}\},
\qquad Q_z=\{a\in V:a\cdot z=1\}\quad(z\ne0).
\]

Let \(\mathcal B\) be the event that \(D(e)\) is contained in none of the \(Q_z\), and set \(p=\Pr(\mathcal B)\). The empty support is good. All probabilities below use the same original independent class bits.

## 2. A uniform support bound from the six exact statements

We show, conditional only on the candidate dependency `D1`, that

\[
p\geq\frac38.
\tag{4}
\]

If \(m\leq13\) or \(C\leq6\), apply promoted `D5`, `INC-DENSE-SUPPORT-001` version 1. The original class graph is connected and loopless, has fifteen distinct frequency-labelled edges, and has exactly the vertex count and endpoint-pair count appearing in its alternative hypothesis. Its independent vertex bits are precisely the original class bits. Its crossing support is exactly \(D(e)\). Restricting the definition of \(Q_z\) to nonzero frequencies does not change that set, because zero never has dot product one. The empty-support convention also agrees. Thus `D5` gives (4) on this entire domain, including all multiplicities there.

Suppose next that \(m=14\). Candidate `D1`, `INC-SINGLE-DOUBLE-001` version 1, applies to the same original finite connected loopless graph: it has exactly fifteen edges, exactly fourteen distinct unordered endpoint pairs, the required bijective nonzero frequency labelling, and the required original independent uniform vertex bits. Its event is exactly \(\mathcal B\), with the same empty-support convention. Its exact candidate conclusion therefore gives (4), without a restriction on \(C\) or any score or orientation assumption. This invocation is the sole unpromoted external premise of the draft.

The remaining graphs have \(m=15\) and \(C\geq7\). Since there are fifteen edges, \(m=15\) means each unordered endpoint pair occurs once, so the graph is simple.

For \(C\in\{7,8,9\}\), define \(K\) as the number of four-element subsets of the original vertex set whose six pairs are edges. The finite connected simple undirected graph with fifteen edges satisfies every hypothesis of promoted `D2`, `INC-CLIQUE-BOUND-001` version 1. Its subset count is exactly this \(K\), without counting vertex orderings. The same graph, its original bijective frequency labelling, and its original independent class bits satisfy every hypothesis of promoted `D6`, `INC-CLIQUE-PROBABILITY-001` version 1. Its clique count is exactly the same \(K\), and its support probability is exactly \(p\). That statement requires no additional bound on \(K\). Combining these two exact statements gives

\[
\begin{aligned}
C=7&:\quad K\leq9,\quad
p\geq\frac{41-K}{64}\geq\frac{41-9}{64}
=\frac12\geq\frac38,\\
C=8&:\quad K\leq6,\quad
p\geq\frac{59-K}{128}\geq\frac{59-6}{128}
=\frac{53}{128}\geq\frac{48}{128}=\frac38,\\
C=9&:\quad K\leq5,\quad
p\geq\frac{120-2K}{256}\geq\frac{120-2\cdot5}{256}
=\frac{110}{256}\geq\frac{96}{256}=\frac38.
\end{aligned}
\]

For \(C=10\), promoted `D3`, `INC_RANK_NINE_TREE_v1`, applies. The graph is connected and loopless, has ten vertices and fifteen edges, and has at least fourteen distinct endpoint pairs, since it is currently simple. Its labelling and bit law are the required original ones. Therefore

\[
p\geq\frac{201}{512}\geq\frac{192}{512}=\frac38.
\]

For \(C\geq11\), promoted `D4`, `INC-SPARSE-SHORT-CYCLES-001` version 1, applies. The original graph is loopless, has no isolated vertices, fifteen edges, and at least fourteen endpoint pairs. It has one connected component, so the expression required in that contract is \(C-1\geq10\). The frequency labelling and vertex-bit law again coincide exactly. Consequently

\[
p\geq\frac{13}{32}\geq\frac38.
\]

These cases exhaust every original class graph. Thus (4) holds under the one exact candidate premise stated above. No local-score hypothesis has been transferred to a modified graph or partition.

## 3. Complementation and expected score ranges

For a fixed original assignment, define its global range by

\[
R(e)=\max_{x\in V}f_e(x)-\min_{x\in V}f_e(x).
\]

Let \(\bar e\) replace every original bit by its opposite. The two token functions at a fixed frequency sum to one at every row. Hence

\[
f_{\bar e}(x)=15-f_e(x)\qquad(x\in V).
\]

Complementation is a bijection preserving the uniform original assignment law. Taking maxima, minima, and expectations gives

\[
\mathbb E\max_x f_e(x)=15-\mathbb E\min_x f_e(x),
\qquad
\mathbb E R(e)=2A_4(\pi)-15.
\tag{5}
\]

For a frequency hyperplane \(H\), define on the same original assignment

\[
f_{H,e}(x)=\sum_{a\in H\setminus\{0\}}\sum_{b\in\mathbb F_2}
e_{c(a,b)}\bigl(a\cdot x+b\bmod2\bigr),
\qquad
r_H(e)=\max_{x\in V}f_{H,e}(x)-\min_{x\in V}f_{H,e}(x).
\]

Every linear functional on \(H\) extends to one on \(V\): extend a basis of \(H\) to a basis of \(V\), and choose the value on the added vector. Every functional on \(V\) is dot product with one vector \(x\), by evaluating it on the standard basis. Thus maximizing or minimizing \(f_{H,e}\) over all sixteen ambient rows gives exactly its extrema over every local functional, including zero.

The surviving original class bits have precisely the independent uniform joint marginal required by the definition of \(A(H)\). Deleting unused bits does not change that marginal, and no class has been split or merged. Therefore

\[
\mathbb E\max_x f_{H,e}(x)=A(H).
\]

Each hyperplane contains seven nonzero frequencies, so \(f_{H,\bar e}=7-f_{H,e}\). The same complementation calculation as above gives, using (2),

\[
\mathbb E r_H(e)=2A(H)-7\leq3.
\tag{6}
\]

There are fifteen distinct frequency hyperplanes. Over the binary field each nonzero normal determines a different one: if two nonzero linear functionals have the same kernel, they agree on that kernel and have value one on its complement, hence are equal. There are fifteen nonzero normals. Summing (6) by linearity of expectation, without asserting independence between different restrictions, yields

\[
\mathbb E\sum_H r_H(e)\leq45.
\tag{7}
\]

## 4. The pointwise incidence loss

For every original assignment we prove

\[
\sum_H r_H(e)\geq7R(e)+\mathbf 1_{\mathcal B}(e).
\tag{8}
\]

Choose a maximizing row \(x_+\) and a minimizing row \(x_-\) that are distinct. If \(R(e)>0\), any such maximizing and minimizing rows differ. If \(R(e)=0\), every row is both maximizing and minimizing, and two distinct rows can still be chosen. Put

\[
z=x_++x_-\ne0,
\qquad
\Delta_H=f_{H,e}(x_+)-f_{H,e}(x_-).
\]

Each \(r_H(e)\) is at least \(\Delta_H\), including when the latter is negative. Every nonzero frequency lies in exactly seven of the hyperplanes: the equation \(a\cdot z=0\) for fixed nonzero \(a\) has eight normal solutions, since one coordinate is determined by the other three; deleting the zero normal leaves seven. Thus every token contribution is counted seven times and

\[
\sum_H\Delta_H=7\bigl(f_e(x_+)-f_e(x_-)\bigr)=7R(e).
\tag{9}
\]

For \(H_z\), the two rows induce the same local functional, because \(a\cdot(x_++x_-)=0\) for every \(a\in H_z\). Hence

\[
\Delta_{H_z}=0.
\tag{10}
\]

If \(e\in\mathcal B\), its support is not contained in \(Q_z\), so some nonzero frequency \(a_0\) belongs to \(D(e)\cap H_z\). We prove that this makes the local score nonconstant. For \(a\in H_z\setminus\{0\}\) and \(\lambda\in H_z^*\), put \(\chi_a(\lambda)=(-1)^{\lambda(a)}\). The local score is exactly

\[
\frac12\sum_{a\in H_z\setminus\{0\}}
\bigl(e_{c(a,0)}+e_{c(a,1)}\bigr)
+
\frac12\sum_{a\in H_z\setminus\{0\}}
\bigl(e_{c(a,1)}-e_{c(a,0)}\bigr)\chi_a(\lambda).
\tag{11}
\]

For every nonzero \(a\), choose a functional taking value one on \(a\) by extending \(a\) to a basis. Translation by that functional pairs opposite character values, so the uniform average of \(\chi_a\) is zero. Moreover \(\chi_a\chi_b=\chi_{a+b}\). The average product is therefore zero for distinct \(a,b\), and one for \(a=b\). Multiplying a constant function by \(\chi_{a_0}\) and averaging gives zero. Multiplying (11) by \(\chi_{a_0}\) and averaging instead gives

\[
\frac12\bigl(e_{c(a_0,1)}-e_{c(a_0,0)}\bigr)\ne0,
\]

since \(a_0\) crosses. This proves nonconstancy. The local score is integer-valued, so \(r_{H_z}(e)\geq1\).

By (9),

\[
\sum_H r_H(e)-7R(e)=\sum_H\bigl(r_H(e)-\Delta_H\bigr).
\]

Every summand is nonnegative. On \(\mathcal B\), the \(H_z\) summand is at least one by (10) and the preceding nonconstancy argument. This proves (8). Empty supports remain good and have zero indicator in (8); no case is discarded when the global range vanishes.

## 5. Conclusion

Taking expectations in (8), then using (7) and the support bound (4), gives

\[
45\geq7\mathbb E R(e)+p
\geq7\mathbb E R(e)+\frac38.
\]

All terms use the same original assignment law. Therefore

\[
\mathbb E R(e)\leq\frac{45-3/8}{7}=\frac{51}{8}.
\]

By (5),

\[
A_4(\pi)=\frac{15}{2}+\frac12\mathbb E R(e)
\leq\frac{15}{2}+\frac{51}{16}=\frac{171}{16}.
\]

This proves the full connected all-separated, all-actual-local-scores-at-most-five theorem conditional on the exact candidate single-double statement `D1`. The proof retains every original bit assignment and row, every local functional, zero ranges, absent local classes, arbitrary original class counts and multiplicities, and arbitrary frequency placements and endpoint orientations. Distinct local restrictions are not assumed independent. No score rounding or punctured-domain statement is used.

The new single-double module and this assembly remain **candidate** until their respective full cadences pass. No change is made to the frozen all-low version 3, and no claim about the full campaign target or infinite game is made here.
