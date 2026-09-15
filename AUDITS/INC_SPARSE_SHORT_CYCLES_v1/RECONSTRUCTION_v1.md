# Proof-blind reconstruction — `INC-SPARSE-SHORT-CYCLES-001` v1

Status: **candidate**. Every mathematical claim in this record carries this status. This is an independently written argument for the contract, not a verdict on the unseen candidate.

## Exact claim and conventions

Let \(G=(W,E)\) be an arbitrary finite loopless multigraph with no isolated vertices, \(|E|=15\), and at least fourteen distinct unordered endpoint pairs. Write \(n=|W|\) and let \(\kappa\) be its number of connected components. Assume \(n-\kappa\geq10\). Let \(\lambda:E\to\mathbb F_2^4\setminus\{0\}\) be an arbitrary bijection. Distinct parallel edges remain distinct elements of \(E\).

For independent uniform bits \((e_w)_{w\in W}\), put
\[
D(e)=\{\lambda(uv):uv\in E,\ e_u\ne e_v\},
\qquad Q_z=\{a\in\mathbb F_2^4:a\cdot z=1\}
\]
for each \(z\in\mathbb F_2^4\setminus\{0\}\). The required conclusion is
\[
\Pr\bigl(D(e)\not\subseteq Q_z\text{ for every }z\ne0\bigr)
\geq \frac{13}{32}.
\]
There are no promoted dependencies. All vector spaces and ranks below are over \(\mathbb F_2\).

## Cycle spaces and short supports

For any finite loopless multigraph \(J=(W_J,E_J)\), including graphs with isolated vertices, let \(\mathcal C(J)\subseteq\mathbb F_2^{E_J}\) consist of the edge indicator vectors that give even degree at every vertex. Its dimension is
\[
\dim\mathcal C(J)=|E_J|-|W_J|+\kappa(J).
\tag{1}
\]
To verify this formula, the incidence linear map sends an edge \(uv\) to the vector with ones at \(u,v\). Its image lies in the subspace whose coordinate sum is zero in every connected component, a subspace of dimension \(|W_J|-\kappa(J)\). A spanning forest has \(|W_J|-\kappa(J)\) edges and their incidence vectors are independent: a nonempty subset of the forest has a component with a leaf, whose coordinate sum in that subset is one. The image therefore has exactly that dimension, and its kernel is \(\mathcal C(J)\), proving (1).

We first bound triangles in a finite simple graph \(S\). Write \(s=\dim\mathcal C(S)\) and let \(T(S)\) be the number of its triangles. Then
\[
T(S)\leq \frac{s(s+1)}2.
\tag{2}
\]
Also, for each fixed edge \(uv\) of \(S\), the number of triangles containing that edge is at most \(s\). Indeed, such triangles are indexed by common neighbors \(w\) of \(u,v\). Their cycle vectors are linearly independent: the edge \(uw\) occurs in the triangle indexed by \(w\) and in none of the other triangles containing \(uv\). Thus their number cannot exceed the dimension \(s\).

To prove (2), induct on \(s\), allowing arbitrary numbers of components and isolated vertices. If \(s=0\), a triangle would supply a nonzero cycle vector, so \(T(S)=0\). If \(s>0\), a spanning forest omits some edge, and that edge \(f\) belongs to a cycle. Deleting \(f\) leaves the number of components unchanged, and (1) gives \(\dim\mathcal C(S-f)=s-1\). Every triangle either survives the deletion or contains \(f\). The induction hypothesis and the bound just established give
\[
T(S)\leq \frac{(s-1)s}{2}+s
=\frac{s(s+1)}2.
\]
This proves both asserted triangle bounds for every finite simple graph.

Now write
\[
t=\dim\mathcal C(G)=15-n+\kappa.
\]
The hypotheses imply \(0\leq t\leq5\). Let \(B\) be the number of nonzero vectors in \(\mathcal C(G)\) with support of size at most three. We will prove
\[
B\leq \frac{t(t+1)}2\leq15.
\tag{3}
\]
No nonzero cycle vector has support size one because there are no loops. A cycle vector of support size two must consist of two parallel edges. A cycle vector of support size three must be a triangle on three distinct vertices. For the latter assertion, every vertex incident with the support has positive even degree, and the sum of these degrees is six. There can be at most three incident vertices. Two incident vertices would each have degree three, which is odd; one incident vertex is excluded by the absence of loops. Hence there are three vertices, each of degree two, and the support is a triangle.

There are exactly two possibilities for the endpoint-pair multiplicities of \(G\):

1. All fifteen endpoint pairs are distinct. Then \(G\) is simple, there is no support of size two, and \(B=T(G)\). Inequality (2) proves (3).
2. Exactly fourteen endpoint pairs are distinct. Then exactly one pair \(uv\) is doubled, and every other pair has multiplicity one. Let \(S\) be the simple graph obtained by removing one of the two copies of \(uv\), retaining all vertices. This removal does not change the components, so \(s=\dim\mathcal C(S)=t-1\), where \(0\leq s\leq4\). Let \(c\) count triangles of \(S\) that contain \(uv\). In \(G\) there is one cycle support of size two. Each triangle of \(S\) not containing \(uv\) gives one support of size three, and each triangle containing \(uv\) gives two such supports, one for each copy. Consequently
\[
B=1+T(S)+c
\leq1+\frac{s(s+1)}2+s
=\frac{(s+1)(s+2)}2
=\frac{t(t+1)}2.
\]
Here the estimates on \(T(S)\) and \(c\) are exactly the two simple-graph triangle bounds proved above.

This exhausts the allowed multiplicities and proves (3).

## Hyperplane incidence and the probability bound

For each nonzero \(z\in\mathbb F_2^4\), define
\[
H_z=\{a\in\mathbb F_2^4\setminus\{0\}:a\cdot z=0\},
\qquad E_z=\lambda^{-1}(H_z).
\]
The nonzero linear functional \(a\mapsto a\cdot z\) has a kernel of size eight. Removing zero gives \(|H_z|=|E_z|=7\).

Let \(G_z=(W,E_z)\), retaining any isolated vertices, and write \(\kappa_z=\kappa(G_z)\) and \(\nu_z=\dim\mathcal C(G_z)=7-n+\kappa_z\). Let \(F_z\) denote the event \(D(e)\subseteq Q_z\). This event holds exactly when \(e_u=e_v\) on every edge \(uv\in E_z\), or equivalently when the bits are constant on each connected component of \(G_z\). Exactly \(2^{\kappa_z}\) of the \(2^n\) equally likely assignments satisfy these constraints. Thus
\[
\Pr(F_z)=2^{\kappa_z-n}=2^{-7}2^{\nu_z}.
\tag{4}
\]
This count includes isolated vertices and the all-constant assignments, and it does not assume independence between different events \(F_z\).

Extend vectors in \(\mathcal C(G_z)\) by zero outside \(E_z\). This identifies \(\mathcal C(G_z)\) with precisely the vectors in \(\mathcal C(G)\) whose support is contained in \(E_z\): both conditions say that the selected edges have even degree at every vertex. Hence \(2^{\nu_z}\) counts those vectors.

For a nonzero vector \(c\in\mathcal C(G)\), let \(\rho(c)\) be the dimension of the span of the frequency labels \(\lambda(f)\) for \(f\in\operatorname{supp}(c)\). The number of nonzero \(z\) with \(\operatorname{supp}(c)\subseteq E_z\) is exactly
\[
2^{4-\rho(c)}-1,
\tag{5}
\]
because these \(z\) form the annihilator of that span, with the zero vector deleted. Double-counting the pairs consisting of \(z\ne0\) and a cycle vector supported in \(E_z\) gives
\[
\sum_{z\ne0}2^{\nu_z}
=15+\sum_{0\ne c\in\mathcal C(G)}\left(2^{4-\rho(c)}-1\right).
\tag{6}
\]
The zero cycle vector accounts for the first term, since it is supported in every \(E_z\).

Every nonzero cycle vector has at least two edges. Since \(\lambda\) is injective and its values are nonzero, any two of their labels are linearly independent over \(\mathbb F_2\), so \(\rho(c)\geq2\). If \(|\operatorname{supp}(c)|\geq4\), its labels cannot all lie in a two-dimensional subspace, which has only three nonzero elements. Therefore \(\rho(c)\geq3\) in this case. Equation (5) is consequently at most three for the \(B\) short supports and at most one for every other nonzero cycle vector. There are exactly \(2^t-1\) nonzero cycle vectors. Using (3) in (6),
\[
\sum_{z\ne0}2^{\nu_z}
\leq15+(2^t-1)+2B
\leq15+31+30
=76.
\tag{7}
\]
In the last inequality we used \(t\leq5\) and \(B\leq15\) separately; no condition on the actual frequency labeling beyond its bijectivity has been added.

Finally, (4), (7), and the union bound imply
\[
\Pr\left(\bigcup_{z\ne0} F_z\right)
\leq\sum_{z\ne0}\Pr(F_z)
\leq \frac{76}{128}
=\frac{19}{32}.
\]
Taking complements yields the contracted inequality
\[
\boxed{\Pr\bigl(D(e)\not\subseteq Q_z\text{ for every }z\ne0\bigr)
\geq\frac{13}{32}.}
\]
If \(D(e)=\varnothing\), all the events \(F_z\) occur, exactly as required by the contract. Disconnected graphs, arbitrary degrees, bridges, the sole possible doubled pair, and every bijective labeling have all been included. No sharpness, orientation, or score assumption was used.

## Dependencies and reconstruction scope

The argument uses only definitions, elementary finite-dimensional linear algebra proved or explained above, and the finite union bound. Its mechanisms are graph triangle counts controlled by cycle-space dimension and incidence with frequency hyperplanes, the two mechanisms named by the accepted brief. This record proves the exact auxiliary contract; it does not claim that the overall target in `STATEMENT.md` follows from this auxiliary result alone. The candidate proof and all other research and verification records remained unseen.
