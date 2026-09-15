# Punctured frequency-triangle union — version 1

Status: **candidate**. Every mathematical assertion in this package has this status. The proof below is self-contained and uses no promoted dependencies, numerical experiment, exhaustive computation, or external lemma as a premise.

## Exact statement

Let \(V=\mathbb F_2^4\), let \(a,b\) be distinct nonzero vectors, and set \(X=V\setminus\{0,a,b\}\). Let \(W\) be a finite-dimensional vector space over \(\mathbb F_2\), and let \(f:X\to W\setminus\{0\}\) have values spanning \(W\). Set \(r=\dim W\). A frequency triangle is an unordered set \(T=\{x,y,x+y\}\subseteq X\), with \(x\ne y\). Its three entries are distinct and nonzero. For uniform \(\lambda\in W^*\), define

\[
E_T=\{\lambda:\lambda(f(t))=1\text{ for every }t\in T\},
\qquad E_f=\bigcup_T E_T.
\]

We prove

\[
r\geq5\implies\Pr(E_f)\geq\frac18,
\qquad
r\geq6\implies\Pr(E_f)\geq\frac7{32}.
\]

All linear algebra, sums, and evaluations below are over \(\mathbb F_2\), except for cardinalities, dimensions, and probabilities.

## 1. Extension of an additive map on the punctured domain

We first prove the following internal statement. If \(Z\) is any binary vector space and \(h:X\to Z\) satisfies

\[
h(x)+h(y)=h(x+y)
\]

whenever \(x,y,x+y\) all belong to \(X\), then \(h\) extends to a linear map from \(V\) to \(Z\). The values of \(h\) are permitted to be zero.

Put \(c=a+b\), \(P=\operatorname{span}\{a,b\}\), and \(C_0=h(c)\). The vectors \(a,b\) are independent, so \(P\) is two-dimensional and \(c\in X\). For \(x\notin P\), put

\[
A_x=h(x)+h(x+a).
\]

If \(x,y\) lie in different nonzero cosets of \(P\), all of \(x,y,x+a,y+a,x+y\) lie outside \(P\), hence belong to \(X\). Applying the assumed additivity to the pairs \((x,y)\) and \((x+a,y+a)\) gives

\[
h(x)+h(y)=h(x+y)=h(x+a)+h(y+a),
\]

so \(A_x=A_y\). If \(x,y\) lie in the same nonzero coset, choose \(z\) in a different nonzero coset and apply the preceding conclusion to \((x,z)\) and \((y,z)\). Such a coset exists because \(V/P\) has three nonzero elements. Thus \(A_x\) has a common value \(A_0\) for every \(x\notin P\).

For every \(x\notin P\), the given relation on \(\{x,x+c,c\}\) gives

\[
h(x+c)=h(x)+C_0.
\]

The definition of \(A_0\) gives the corresponding shift by \(a\). Shifting first by \(a\) and then by \(c\), which keeps both intermediate points outside \(P\), also gives the shift by \(b=a+c\):

\[
h(x+a)=h(x)+A_0,
\qquad
h(x+b)=h(x)+A_0+C_0.
\]

Define \(g:V\to Z\) by

\[
g(0)=0,\quad g(a)=A_0,\quad g(b)=A_0+C_0,
\quad g(c)=C_0,
\quad g(x)=h(x)\text{ for }x\notin P.
\]

This agrees with \(h\) on \(X\). Its restriction to \(P\) is linear. The displayed shift relations show

\[
g(x+p)=g(x)+g(p)\qquad(x\notin P,\ p\in P).
\]

It remains to check sums of two points outside \(P\). If they have different nonzero \(P\)-cosets, their sum is outside \(P\) and additivity is one of the assumed relations for \(h\). If they have the same coset, write \(y=x+p\) with \(p\in P\). The shift relation gives \(g(x)+g(y)=g(p)=g(x+y)\). These cases, the linearity on \(P\), and the shift relations cover every pair in \(V\). Therefore \(g\) is additive, and hence linear over \(\mathbb F_2\). This proves the internal extension statement, including the possibility of zero values.

## 2. Empty events and affine geometry

For a triangle \(T=\{t_1,t_2,t_3\}\), consider the evaluation map

\[
\Phi_T:W^*\longrightarrow\mathbb F_2^3,
\qquad
\Phi_T(\lambda)=\bigl(\lambda(f(t_1)),\lambda(f(t_2)),\lambda(f(t_3))\bigr).
\]

The vector \((1,1,1)\) fails to belong to its image exactly when some linear functional on \(\mathbb F_2^3\) vanishes on the image but takes the value one at \((1,1,1)\). This follows by extending a basis of the image when the vector lies outside it; the converse is immediate. Such a functional is specified by a vector \(\alpha\in\mathbb F_2^3\) satisfying

\[
\sum_{i=1}^3\alpha_i f(t_i)=0,
\qquad
\sum_{i=1}^3\alpha_i=1.
\]

The second condition means that \(\alpha\) has odd weight. Weight one is impossible because the original values \(f(t_i)\) are all nonzero. Consequently

\[
E_T=\varnothing
\quad\Longleftrightarrow\quad
f(t_1)+f(t_2)+f(t_3)=0.
\tag{1}
\]

If \(E_T\) is nonempty, it is an affine subspace of \(W^*\). Its normal space and direction are

\[
N_T=\operatorname{span}\{f(t):t\in T\}\subseteq W,
\qquad
D_T=N_T^\perp\subseteq W^*.
\]

Its codimension is \(s_T=\dim N_T\leq3\), and its probability is \(2^{-s_T}\). Here the annihilator notation means that \(N_T^\perp\) is the set of functionals vanishing on \(N_T\). The normal space of a nonempty affine subspace is intrinsically the annihilator of its direction, so it does not depend on the chosen defining equations.

We will use one consequence of Section 1. Let \(L\subseteq W\) be a linear subspace containing \(N_T\) for every nonempty triangle event. Reduce \(f\) modulo \(L\), obtaining \(\bar f:X\to W/L\). On an empty-event triangle, equation (1) gives the additive relation after reduction. On a nonempty-event triangle, all three reduced values vanish by the assumption on \(L\), so the additive relation also holds. Section 1 therefore supplies a linear extension

\[
\bar g:V\longrightarrow W/L.
\]

The values of \(\bar f\) span \(W/L\), because those of \(f\) span \(W\). Thus \(\bar g\) is surjective. Moreover, every vector in any nonempty-event triangle has reduced value zero, so the frequency subspace generated by that triangle lies in \(\ker\bar g\). In particular, if a subspace \(U\subseteq V\) is spanned by frequency triangles with nonempty events, then

\[
U\subseteq\ker\bar g,
\qquad
r-\dim L=\operatorname{rank}\bar g\leq4-\dim U.
\tag{2}
\]

This deduction permits zero reduced values throughout. It uses the nonzero hypothesis only for the original map in equation (1).

## 3. The first probability threshold

Suppose \(r\geq5\). If every \(E_T\) were empty, equation (1) would make \(f\) itself additive on all permitted triangles. Its linear extension from Section 1 would have image containing all values of \(f\), and would therefore surject from the four-dimensional space \(V\) onto \(W\). This would force \(r\leq4\), a contradiction.

There is consequently a nonempty event. Its codimension is at most three, so its probability is at least \(1/8\). This proves the first implication.

## 4. Two distinct nonempty events at the second threshold

Now suppose \(r\geq6\). If any nonempty triangle event has codimension at most two, then \(\Pr(E_f)\geq1/4\geq7/32\), as required. It remains to treat the case in which every nonempty event has codimension exactly three and probability exactly \(1/8\). There is at least one nonempty event by Section 3.

These events cannot all be the same affine set \(E_1\). Indeed, if they were, their normal spaces would all be the same three-dimensional space \(L=N(E_1)\). Choose any triangle generating \(E_1\). Its frequency span has dimension two. Formula (2) would give \(r-3\leq4-2\), contradicting \(r\geq6\).

Choose distinct nonempty events \(E_1,E_2\), with normal spaces \(N_1,N_2\). If they are disjoint, their union has probability \(1/4\), which suffices. Suppose their intersection is nonempty and put \(L=N_1+N_2\). The intersection is an affine subspace with normal space \(L\), so

\[
\Pr(E_1\cup E_2)=\frac14-2^{-\dim L}.
\]

If \(\dim L\geq5\), this is at least \(7/32\), which also suffices. The possibility \(\dim L=3\) would mean \(N_1=N_2\), and two cosets with the same direction and nonempty intersection are equal, contradicting our choice. The only remaining case is therefore

\[
\dim L=4,
\qquad
\Pr(E_1\cup E_2)=\frac3{16}.
\tag{3}
\]

## 5. The union in the remaining case cannot cover every event

Continue under (3), and write \(D_1,D_2\) for the directions of \(E_1,E_2\). Their common direction has dimension

\[
\dim(D_1\cap D_2)=r-4.
\]

We first prove that any codimension-three affine event \(F\) contained in \(E_1\cup E_2\) has its normal space contained in \(L\). The assertion holds directly if \(F\) equals \(E_1\) or \(E_2\). Otherwise, each intersection \(F\cap E_i\) is a proper affine subspace of \(F\), or is empty: containment of \(F\) in a single \(E_i\) would force equality, since their dimensions agree.

Each intersection thus contains at most half of \(F\). Because the two intersections cover \(F\), they must both contain exactly half, and be disjoint. They are affine hyperplanes of \(F\). Two affine hyperplanes with different directions intersect, since their two independent defining linear equations have a solution; hence the two disjoint hyperplanes have the same direction. Call that common direction \(D'\). Its dimension is \(r-4\), and it is contained in both \(D_1\) and \(D_2\). It follows that

\[
D'=D_1\cap D_2\subseteq D(F).
\]

Taking annihilators reverses the inclusion and gives

\[
N(F)\subseteq(D_1\cap D_2)^\perp=N_1+N_2=L.
\tag{4}
\]

This proves the asserted normal containment.

If every nonempty triangle event were contained in \(E_1\cup E_2\), equation (4) would allow formula (2) with this four-dimensional \(L\). Let \(T_1,T_2\) be frequency triangles giving the two distinct events \(E_1,E_2\). These triangles are distinct: a fixed triangle defines only one event. A frequency triangle is exactly the set of nonzero vectors of its two-dimensional linear span, so distinct triangles have distinct two-dimensional spans. The subspace generated by both triangles therefore has dimension at least three. Formula (2) would imply

\[
r-4\leq4-3=1,
\]

again contradicting \(r\geq6\). Thus some nonempty triangle event \(E_3\) is not contained in \(E_1\cup E_2\).

## 6. The third event adds the required probability

The event \(E_3\) has codimension three and probability \(1/8\). Each intersection \(E_3\cap E_i\), for \(i\in\{1,2\}\), is a proper affine subspace of \(E_3\), or is empty. Thus each occupies at most half of \(E_3\).

If either intersection occupies at most one quarter, their union occupies at most three quarters. Otherwise, both intersections occupy exactly half, because proper affine-subspace proportions are reciprocal powers of two. They are then affine hyperplanes of \(E_3\). They cannot be disjoint, as that would cover \(E_3\), contrary to its selection. If equal, their intersection occupies half of \(E_3\); if distinct and intersecting, their independent defining equations show that their intersection occupies one quarter. In either case their union occupies at most three quarters.

In all cases at least one quarter of \(E_3\) remains outside \(E_1\cup E_2\), and consequently

\[
\Pr\bigl(E_3\setminus(E_1\cup E_2)\bigr)\geq
\frac14\Pr(E_3)=\frac1{32}.
\]

Together with (3), this yields

\[
\Pr(E_f)\geq\Pr(E_1\cup E_2\cup E_3)
\geq\frac3{16}+\frac1{32}=\frac7{32}.
\]

This proves the second implication and completes the candidate proof. The original map was never assumed injective, the uniform probability space was never replaced, and the quotient extension explicitly allowed zero values. The theorem is an auxiliary statement only; its status remains **candidate** until the required verification cadence passes for this exact version.
