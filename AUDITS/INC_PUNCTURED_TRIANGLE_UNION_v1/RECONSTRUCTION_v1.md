# Independent reconstruction — INC-PUNCTURED-TRIANGLE-UNION-001 version 1

Status of this argument and every lemma below: **candidate**.

This is a proof-blind, self-contained reconstruction of the exact contract. It is not a verdict on the unseen candidate proof. Promoted dependencies: none. No computational or external-source dependencies are used.

## Exact input binding

The complete input manifest is `RECON_INPUT_MANIFEST_v1.md` in this directory. The mathematical inputs are:

- `STATEMENT.md`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- `CANDIDATES/INC_PUNCTURED_TRIANGLE_UNION_v1/CLAIM_CONTRACT.md`, SHA256 `41211e7a078b7f827a5ca69d0187c2642c38ed577dab2ea5b183c022d62908f9`.
- `CANDIDATES/INC_PUNCTURED_TRIANGLE_UNION_v1/RECONSTRUCTION_BRIEF.md`, SHA256 `24c6c4795ff3ac8ff1e89589b585cad1afaa22f8c7750a92e9cb37b792985b3f`.

Only these files were read. All subsequent work below was derived from their definitions. The argument implements the accepted brief through binary linear algebra and affine constraints on the original dual space.

## Statement and definitions

Let \(V=\mathbb F_2^4\), let \(a,b\in V\setminus\{0\}\) be distinct, and let \(X=V\setminus\{0,a,b\}\). Let \(f:X\to W\setminus\{0\}\) span the finite-dimensional binary vector space \(W\), and write \(r=\dim W\).

A triangle is a set \(T=\{x,y,x+y\}\subseteq X\), where \(x\ne y\). Its three domain points are distinct and nonzero. Write
\[
\delta_T=f(x)+f(y)+f(x+y),
\qquad
D_T=\operatorname{span}\{f(x),f(y),f(x+y)\}.
\]
Call the triangle defective when \(\delta_T\ne0\). Define
\[
F_T=\{\lambda\in W^*: \lambda(f(t))=1\text{ for every }t\in T\}.
\]
The event in the contract is exactly \(E_f=\bigcup_T F_T\), with uniform probability on \(W^*\).

We prove
\[
r\ge5\implies\Pr(E_f)\ge\frac18,
\qquad
r\ge6\implies\Pr(E_f)\ge\frac7{32}.
\]

## 1. Which triangle events are nonempty

For three nonzero vectors \(u,v,w\), prescribing the value \(1\) on all three is consistent with a linear functional if and only if \(u+v+w\ne0\).

Indeed, any obstruction is a linear relation among these three vectors with an odd number of nonzero coefficients. A relation with one nonzero coefficient is impossible because each vector is nonzero. The only other odd relation is \(u+v+w=0\). Conversely, in the absence of an odd relation, the prescription sends every relation to zero and therefore defines a linear functional on their span. It extends to the ambient space by extending a basis.

Consequently, \(F_T\) is nonempty exactly for defective triangles. For a defective triangle it has the form
\[
F_T=\{\lambda\in W^*: \lambda|_{D_T}=\alpha_T\}
\]
for a uniquely specified linear functional \(\alpha_T\in D_T^*\). If \(d_T=\dim D_T\), restriction to \(D_T\) is surjective with fibers of size \(2^{r-d_T}\), so
\[
\Pr(F_T)=2^{-d_T}\ge\frac18.
\]
This includes repeated values of \(f\): no injectivity was used.

## 2. If no triangle is defective, the image rank is at most four

The two distinct nonzero vectors \(a,b\) are linearly independent. Thus there exists a linear functional \(\ell\in V^*\) with \(\ell(a)=\ell(b)=1\). Its kernel \(H\) has dimension three and satisfies \(H\setminus\{0\}\subseteq X\).

Assume every triangle has zero defect. Set \(g(0)=0\) and \(g(h)=f(h)\) for nonzero \(h\in H\). Then \(g:H\to W\) is additive: for distinct nonzero arguments this follows from the triangle relation, and for equal or zero arguments it follows directly from the definition and characteristic two. Hence \(g\) is linear and \(\dim g(H)\le3\).

There are six points of \(X\) outside \(H\). Fix one, \(t\). For every other such point \(s\), the vector \(s+t\) is nonzero and belongs to \(H\), and the triangle relation gives
\[
f(s)=f(t)+g(s+t).
\]
Every image value therefore belongs to \(g(H)+\operatorname{span}\{f(t)\}\). Since these values span \(W\), we have \(r\le4\).

In particular, if \(r\ge5\), a defective triangle exists. Its event already proves the first required implication by Section 1.

## 3. The span of defective-triangle values loses at most one dimension

Suppose at least one defective triangle exists, and define
\[
M=\operatorname{span}\{f(t):t\in T\text{ for some defective triangle }T\}
=\sum_{T\text{ defective}}D_T.
\]
We show
\[
\dim W\le\dim M+1.
\]

Fix a defective triangle \(T_0=\{u,v,u+v\}\) and let \(U=\operatorname{span}\{u,v\}\). Thus \(\dim U=2\), \(U\setminus\{0\}=T_0\), and
\[
f(u)+f(v)+f(u+v)\ne0.
\]
Both deleted points \(a,b\) lie outside \(U\), because every nonzero point of \(U\) belongs to \(T_0\subseteq X\).

There are three cosets of \(U\) other than \(U\) itself. For one such coset \(C\), write \(Y=C\cap X\); its size is at least two. If distinct \(d,e\in Y\) satisfy \(f(d)\notin M\), the triangle \(\{d,e,d+e\}\) cannot be defective, since otherwise the definition of \(M\) would put \(f(d)\) in \(M\). Because \(d+e\in U\setminus\{0\}\), we obtain
\[
f(e)=f(d)+f(d+e),
\qquad f(d+e)\in M,
\qquad f(e)\notin M.
\]
Thus, if any point of \(Y\) has image outside \(M\), all points of \(Y\) do, and all their pair triangles have zero defect.

If \(Y\) has at least three distinct points \(d,e,h\), those zero-defect relations would give
\[
\begin{aligned}
f(d)+f(e)&=f(d+e),\\
f(e)+f(h)&=f(e+h),\\
f(h)+f(d)&=f(h+d).
\end{aligned}
\]
Adding them yields
\[
f(d+e)+f(e+h)+f(h+d)=0.
\]
The three arguments on the left are distinct nonzero elements of \(U\), hence are exactly \(u,v,u+v\). This contradicts the defect of \(T_0\). Therefore, every coset containing at least three surviving points has all its image values in \(M\).

A coset can have only two surviving points if it contains both deleted points \(a,b\); hence there is at most one such coset. If it exists, denote its two surviving points by \(d,e\). If both image values are in \(M\), no extra dimension is needed. Otherwise the preceding pair relation applies and gives \(f(e)\in f(d)+M\), so those two image values add at most one dimension to \(M\).

The image values on \(U\setminus\{0\}\) already belong to \(M\). All other cosets have now been covered. Since the full image spans \(W\), the desired dimension bound follows. In particular,
\[
r\ge6\implies\dim M\ge5.
\]

## 4. An affine-subspace union bound

We establish a binary linear-algebra lemma. Let \(D_i\le W\) be a finite family of three-dimensional subspaces, let \(\alpha_i\in D_i^*\), and define
\[
F_i=\{\lambda\in W^*: \lambda|_{D_i}=\alpha_i\},
\qquad M=\sum_iD_i.
\]
If \(\dim M\ge5\), then
\[
\Pr\left(\bigcup_iF_i\right)\ge\frac7{32}.
\]

For a contradiction, suppose the union probability is strictly less than \(7/32\). Each individual event has probability \(1/8\). For any pair, if the two prescribed functionals disagree on the intersection of their domains, the events are disjoint and their union has probability \(1/4\), a contradiction. Otherwise the prescriptions combine into one functional on \(D_i+D_j\), and
\[
\Pr(F_i\cap F_j)=2^{-\dim(D_i+D_j)}.
\]
If \(\dim(D_i+D_j)\ge5\), their union consequently has probability at least \(1/4-1/32=7/32\), another contradiction. Therefore every pair of prescriptions is compatible and
\[
\dim(D_i+D_j)\le4,
\qquad
\dim(D_i\cap D_j)\ge2
\]
for every pair.

We next show that all the \(D_i\) contain the same two-dimensional subspace. Since their total span has dimension at least five, they are not all equal. Choose distinct \(D_1,D_2\), and put
\[
H=D_1+D_2,
\qquad K=D_1\cap D_2.
\]
Then \(\dim H=4\) and \(\dim K=2\). Choose \(D_3\not\subseteq H\), which exists because the total span has dimension at least five. The intersections \(D_3\cap D_1\) and \(D_3\cap D_2\) each have dimension at least two. Since \(D_3\not\subseteq H\), its intersection with \(H\) has dimension at most two. Both intersections must therefore equal \(D_3\cap H\); their common value is contained in \(K\) and has dimension two. Thus
\[
D_3\cap H=K.
\]

For any \(D_j\subseteq H\), its intersection with \(D_3\) has dimension at least two and is contained in \(D_3\cap H=K\), so \(K\subseteq D_j\). For any \(D_j\not\subseteq H\), the same argument used for \(D_3\) shows that \(D_j\cap D_1=D_j\cap D_2=K\). Hence \(K\subseteq D_j\) in this case also.

Compatibility of each pair of prescriptions now implies that all \(\alpha_i\) have one common restriction \(\alpha_0\) on \(K\). Since \(\dim(M/K)\ge3\), and the one-dimensional subspaces \(D_i/K\) span \(M/K\), choose three of them that are linearly independent in the quotient. Relabel these as \(D_{i_1},D_{i_2},D_{i_3}\), and select \(v_j\in D_{i_j}\setminus K\). Then
\[
D_{i_j}=K\oplus\operatorname{span}\{v_j\},
\]
and the vectors \(v_1,v_2,v_3\) are independent modulo \(K\).

The event \(\lambda|_K=\alpha_0\) has probability \(1/4\). Conditional on that event, the three bits \(\lambda(v_1),\lambda(v_2),\lambda(v_3)\) are uniform and independent: a basis of \(K\), followed by those three vectors, is linearly independent and can be extended to a basis of \(W\). Within that conditional space, each event \(F_{i_j}\) fixes just its corresponding bit to the specified value \(\alpha_{i_j}(v_j)\). Exactly one of the eight bit patterns misses all three events. It follows that
\[
\Pr(F_{i_1}\cup F_{i_2}\cup F_{i_3})
=\frac14\left(1-\frac18\right)
=\frac7{32}.
\]
This contradicts the assumed union bound and proves the lemma.

## 5. Completion of the second implication

Assume \(r\ge6\). Section 2 guarantees a defective triangle, and Section 3 gives \(\dim M\ge5\), where \(M\) is the span of all defective-triangle image values.

If any defective triangle satisfies \(\dim D_T\le2\), Section 1 gives
\[
\Pr(E_f)\ge\Pr(F_T)\ge\frac14\ge\frac7{32}.
\]
Otherwise all defective-triangle spaces have dimension three. Their prescribed evaluation functionals and their total span \(M\) satisfy the hypotheses of Section 4, so
\[
\Pr(E_f)
=\Pr\left(\bigcup_{T\text{ defective}}F_T\right)
\ge\frac7{32}.
\]
Together with Section 2, this proves both implications of the exact contract.

## Scope and dependencies

The argument uses only elementary binary linear algebra and the explicitly proved lemmas above. It allows arbitrary finite-dimensional \(W\), arbitrary noninjective nonzero-valued maps whose images span \(W\), and all positions of the two distinct deleted nonzero points. All probability calculations remain on the original uniform dual space \(W^*\); restriction and conditioning were justified by extending independent vectors to a basis. No graph-realizability hypothesis or result about the full hat-problem target is used or concluded.
