# Exact promoted dependency statements — FINAL-ASSEMBLY-001 version 1

The statements below are scope-preserving excerpts of the eight indicated promoted theorems. Source-contract paths, SHA256 identities, and current theorem statuses are stated with each excerpt.

## Common rank-four objects

Let \(V=\mathbb F_2^4\), with \(a=(a_1,a_2,a_3,a_4)\) encoded as \(a_1+2a_2+4a_3+8a_4\), and let
\[
\Omega_4=(V\setminus\{0\})\times\mathbb F_2.
\]
A partition \(\pi\) of \(\Omega_4\) has \(C\) nonempty classes, with \(1\le C\le30\), and class map \(c_\pi(a,b)\). The thirty labelled tokens are distinct objects even when their classes coincide. One independent uniform bit \(e_c\in\mathbb F_2\) is assigned to each original class and is shared by all tokens of that class. For every \(x\in V\), let
\[
L_{a,b}(x)=(a\cdot x+b\pmod2)\in\{0,1\},
\]
where the value of the affine expression is interpreted as the integer zero or one, and define
\[
A_4(\pi)=2^{-C}\sum_{e\in\{0,1\}^C}
\max_{x\in V}\sum_{a\ne0}\sum_{b\in\mathbb F_2}
 e_{c_\pi(a,b)}L_{a,b}(x).
\]
All sixteen rows, including zero, and all class-bit assignments are included.

The partition is all-separated if
\[
c_\pi(a,0)\ne c_\pi(a,1)\qquad(a\in V\setminus\{0\}).
\]
No restriction is imposed on identifications between different frequencies. At a frequency \(a\), an ordered pair \(uv\) means exactly \((c_\pi(a,0),c_\pi(a,1))=(u,v)\). Thus the first entry is the class of the constant-zero token and the second is the class of the constant-one token. A displayed ordered pair is not sorted.

For a three-dimensional linear subspace \(P\le V\), the restriction \(\pi|P\) intersects each original class with \((P\setminus\{0\})\times\mathbb F_2\) and deletes empty intersections. It neither splits surviving classes nor merges distinct original classes. The rank-three score on this restriction uses one independent fair bit per surviving class and every linear functional on \(P\).

## Common rank-three objects and literal catalogue

Let \(W=\mathbb F_2^3\), with vectors encoded as \(a_1+2a_2+4a_3\), and let
\[
\Omega_3=(W\setminus\{0\})\times\mathbb F_2.
\]
A rank-three partition \(\rho\) is a partition of these fourteen distinct labelled tokens into \(C\) nonempty classes, with class map \(c_\rho\). It is all-separated when \(c_\rho(a,0)\ne c_\rho(a,1)\) for every \(a=1,\ldots,7\); thus its separated domain has \(2\le C\le14\). Apart from separation, every class identification is allowed. With one independent fair bit for each class, shared by all its tokens,
\[
A_3(\rho)=2^{-C}\sum_{e\in\{0,1\}^C}
\max_{x\in W}\sum_{a=1}^{7}\sum_{b\in\mathbb F_2}
 e_{c_\rho(a,b)}(a\cdot x+b\pmod2),
\]
where each affine value is an integer zero or one. All eight rows, including zero, and all assignments, including the zero assignment, are included. A separated rank-three partition is sharp exactly when \(A_3(\rho)=81/16\).

The canonical token order is
\[
(1,0),(1,1),\ldots,(7,0),(7,1).
\]
Canonicalizing class names replaces them by \(0,1,\ldots\) at their first appearances in this scan. Equality of canonical fourteen-entry tuples is equality of the labelled partitions up to class names. At each frequency, an ordered pair \(uv\) specifies \((c_\rho(a,0),c_\rho(a,1))=(u,v)\).

For a seven-bit integer \(q\), let \(q_a\) be bit \(a-1\), and define
\[
\mathcal H=\left\{q:\sum_{a\ne0}q_a a=0\text{ in }W\right\}
=\{0,7,25,30,42,45,51,52,75,76,82,85,97,102,120,127\}.
\]
The equivalence action on the entire partition is
\[
c'(Ma,b)=c_\rho(a,b+q_a),
\qquad M\in GL(3,2),\quad q\in\mathcal H,
\]
together with arbitrary bijective class renaming. Linear transport retains the constant label except for the displayed mask.

Define a literal catalogue \(\mathcal S_W\) using the five ordered templates
\[
\begin{aligned}
T_0&=(01,01,23,02,12,13,03),\\
T_1&=(01,01,02,03,13,13,03),\\
T_2&=(01,01,23,04,14,14,04),\\
T_3&=(01,02,03,04,14,24,34),\\
T_4&=(01,02,03,04,14,24,45).
\end{aligned}
\]
For a seven-bit integer \(m\), swap the two endpoints at frequency \(a\) exactly when bit \(a-1\) is one. Here \(\operatorname{par}\) is the parity of set bits, and \(\mathbin{\&}\) denotes bitwise AND. For \(T_0,T_1,T_2\), the allowed masks are exactly those satisfying
\[
\operatorname{par}(m\mathbin{\&}75)=\operatorname{par}(m\mathbin{\&}51)=0.
\]
For \(T_3\), they are exactly those satisfying
\[
\operatorname{par}(m\mathbin{\&}75)=\operatorname{par}(m\mathbin{\&}45)=\operatorname{par}(m\mathbin{\&}30)=0.
\]
For \(T_4\), they are exactly those satisfying
\[
\operatorname{par}(m\mathbin{\&}75)=1,\qquad
\operatorname{par}(m\mathbin{\&}45)=\operatorname{par}(m\mathbin{\&}30)=0.
\]
Each template's catalogue set consists of its allowed endpoint-mask images, followed by every \(GL(3,2)\) frequency transport and class canonicalization in the specified token order. The union of these five sets is \(\mathcal S_W\).

For a three-dimensional subspace \(P\le V\), transport these labelled partitions through a linear isomorphism \(W\to P\), retaining endpoint bit \(b\), to obtain \(\mathcal S_P\). The resulting set is independent of the chosen linear isomorphism.

## `LOCAL_HIGH_CATALOGUE_v2` — `LHC-1`

Status: **promoted**.

Source contract: `CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/CLAIM_CONTRACT_v2.md`.

SHA256: `1558f7385cdbc4ad7ffb22f9d45f7aee27b554150805d20664ee9e576095333a`.

Scope-preserving excerpt: the exact rank-three domain, equivalence action, high-score classification, seed scores and sharp-catalogue identity.

For every all-separated partition \(\rho\) in the common rank-three domain, the stated \(GL(3,2)\), \(\mathcal H\)-mask and bijective class-renaming actions preserve \(A_3(\rho)\). The condition
\[
5<A_3(\rho)<\frac{81}{16}
\]
holds if and only if \(\rho\) is equivalent to exactly one of the following nine literal ordered seeds. The displayed seeds have the exact scores stated in the table, and their equivalence orbits are pairwise disjoint.

| Seed | Ordered endpoint pairs at frequencies \(1,\ldots,7\) | Exact score |
|---|---|---|
| \(M_1\) | \((01,01,02,03,04,31,41)\) | \(161/32\) |
| \(M_2\) | \((01,01,02,03,13,43,23)\) | \(161/32\) |
| \(M_3\) | \((01,01,02,03,31,41,04)\) | \(161/32\) |
| \(M_4\) | \((01,01,23,02,12,13,42)\) | \(161/32\) |
| \(M_5\) | \((01,02,03,04,12,24,34)\) | \(161/32\) |
| \(M_6\) | \((01,02,12,03,13,24,04)\) | \(161/32\) |
| \(N_3\) | \((01,02,03,04,14,24,35)\) | \(161/32\) |
| \(N_7\) | \((01,02,35,04,14,24,03)\) | \(161/32\) |
| \(U\) | \((01,02,12,03,14,15,06)\) | \(321/64\) |

Every separated partition with score greater than five lies either in this nine-orbit union or in the sharp set. In particular, no separated partition has score greater than \(81/16\). The sharp set equals exactly the literal catalogue defined above:
\[
\{\rho:\rho\text{ is all-separated and }A_3(\rho)=81/16\}=\mathcal S_W.
\]
This equality concerns the labelled partitions with their constant-token labels and class equivalences.

## `NINE_SEED_EXTENSION_v1` — `NINE-SEED-EXTENSION-001`

Status: **promoted**.

Source contract: `CANDIDATES/NINE_SEED_EXTENSION_v1/CLAIM_CONTRACT_v1.md`.

SHA256: `e9f999fca7449aacb816b2e50bab31769cdb69bec8df3eb631764075c3b9554c`.

Scope-preserving excerpt: all nine universal extension inequalities on their exact literal seed domains and full class-count ranges.

Let \(H_0=\{a\in V:a_4=0\}\), whose nonzero frequencies are \(1,\ldots,7\). The nine literal ordered seeds in this theorem are precisely the nine tuples displayed in the preceding theorem. Their names denote equality classes; only bijective renaming of those classes is immaterial. Pair orientation is literal. The first six seeds have \(r=5\) classes, \(N_3\) and \(N_7\) have \(r=6\), and \(U\) has \(r=7\). The displayed names in \(N_7\) are not in first-appearance order and specify the displayed equivalence relation.

For each one of these nine literal seeds \(\rho\), for every all-separated partition \(\pi\) of the full set \(\Omega_4\) whose induced restriction on \(H_0\) is exactly \(\rho\) as an equivalence relation,
\[
A_4(\pi)\le\frac{171}{16}.
\]
Every final class count \(r\le C\le r+16\) is included: \(C=5,\ldots,21\) for each \(M_i\), \(C=6,\ldots,22\) for \(N_3,N_7\), and \(C=7,\ldots,23\) for \(U\). Empty classes are forbidden. Classes meeting \(H_0\) may grow but retain every prescribed seed equality and inequality. New classes may contain arbitrary outside tokens and may be reused arbitrarily. Disconnected class graphs, parallel frequency edges, singleton classes and any number of other sharp restrictions are included. There is no further hypothesis on identifications, connectedness or other restrictions.

## `COMPONENT_AVERAGING_v1` — `COMPONENT-AVERAGING-001`

Status: **independently audited**.

Source contract: `CANDIDATES/COMPONENT_AVERAGING_v1/CLAIM_CONTRACT_v1.md`.

SHA256: `5289efdb4eed18034caebb7b64b253dff59b06107905be06e9bede28095576c8`.

Scope-preserving excerpt: the exact convex representation for every all-separated partition of the same thirty labelled tokens.

A class graph has one vertex for every nonempty partition class and one edge occurrence labelled \(a\) joining the classes of \((a,0)\) and \((a,1)\) for every \(a\in V\setminus\{0\}\). Parallel edges are permitted. Connectivity is ordinary undirected graph connectivity.

For every all-separated partition \(\pi\) of \(\Omega_4\), there exist finitely many all-separated partitions \(\pi_1,\ldots,\pi_m\) of the same set \(\Omega_4\) and nonnegative rational weights \(\lambda_1,\ldots,\lambda_m\) such that
\[
\sum_{i=1}^m\lambda_i=1,\qquad
A_4(\pi)=\sum_{i=1}^m\lambda_i A_4(\pi_i),
\]
and every \(\pi_i\) has connected class graph and at most sixteen nonempty classes. Every score uses independent fair bits on its actual original classes and all sixteen rows. The quantifiers include every allowed class count, number of components, endpoint orientation and cross-frequency identification.

## `ATTAINMENT_v1` — `ATTAINMENT-001`

Status: **independently audited**.

Source contract: `CANDIDATES/ATTAINMENT_v1/CLAIM_CONTRACT_v1.md`.

SHA256: `50d253cd7784156dd3dd011574faeedca964a39c52eb341ac753562954ad88a7`.

Scope-preserving excerpt: the exact partition witness, its nonempty-class and separation properties, and its original score.

In the common rank-four token and score conventions, the class labels \(0,\ldots,5\) and the following ordered endpoint pairs at frequencies \(1,\ldots,15\) in low-bit-first order define a partition \(\pi_*\):
\[
\begin{aligned}
&(2,0),(2,1),(1,0),(3,5),(5,3),(3,5),(5,3),\\
&(3,4),(4,3),(3,4),(4,3),(5,4),(4,5),(5,4),(4,5).
\end{aligned}
\]
This is a partition of all thirty labelled tokens into six nonempty classes, every complementary pair is separated, and its exact original score is
\[
A_4(\pi_*)=\frac{171}{16}.
\]
The score averages over the complete six-class-bit cube and maximizes over all sixteen rows, including zero. No sharpness hypothesis or conclusion is imposed.

## `P-SELECTED-ONE-001` version 2 — `R-WALSH-SELECTED-ONE-001`

Status: **independently audited**.

Source contract: `PROOF_WEAK/propositions/P-SELECTED-ONE-001/CLAIM_CONTRACT_v2.md`.

SHA256: `204c995ab0846d23a963f394ea5bf810592f2fd1e651944b29f3fd4ad5b6e191`.

Scope-preserving excerpt: the contracted original-score conclusion under literal selected-catalogue membership, with the source's exact objects and existential quantifier.

A global relation \(H\) is an equivalence relation on the thirty tokens \(\Omega_4\), equivalently a partition into nonempty classes, with the common rank-four score and all-separation convention. Its token \((a,0)\) is the tail and \((a,1)\) the head of the directed edge labelled \(a\). Its literal selected catalogue is exactly \(\mathcal S_P\) defined above, with the same five ordered templates, template-specific mask equations, frequency transport, constant labels and class canonicalization.

For every all-separated global relation \(H\), if there exists at least one three-dimensional linear subspace \(P\le V\) such that
\[
H|_{(P\setminus\{0\})\times\mathbb F_2}\in\mathcal S_P,
\]
then
\[
A_4(H)\le\frac{171}{16}.
\]
The existential quantifier includes relations with exactly one catalogue-plane restriction and relations with two or more. Global class bits are shared wherever the same original class occurs, including across the chosen plane and its complement; restriction deletes absent classes but never splits or merges surviving original classes. No uniqueness or independence among local witnesses is assumed. Every row, including zero, is included. All allowed extensions of the literal catalogue restrictions are covered; no extra bound on identifications is imposed.

## `P-SLE14-001` version 1

Status: **independently audited**.

Source contract: `PROOF_WEAK/propositions/P-SLE14-001/CLAIM_CONTRACT_v1.md`.

SHA256: `fa89b80d718cf9c0a4401e5c0b031740e8a2838459ecd3a1b13d6d75cb9ee0fd`.

Scope-preserving excerpt: the contracted original-score inequality for every partition with at most fourteen separated complementary pairs.

For every partition \(\Pi\) of all thirty distinct affine tokens in the common rank-four domain, define
\[
s_\Pi=\left|\left\{a\in V\setminus\{0\}:c_\Pi(a,0)\ne c_\Pi(a,1)\right\}\right|.
\]
Then
\[
\forall\Pi,\qquad s_\Pi\le14\ \Longrightarrow\ A_4(\Pi)\le\frac{171}{16}.
\]
The quantifier includes every \(1\le C\le30\), every arrangement of nonempty classes, every shared class-bit identification, loops and parallel class edges, all class-bit states, and all sixteen rows including zero. A loop means only that the two distinct complementary tokens share a class; the tokens themselves remain distinct. No assertion for \(s_\Pi=15\) is part of this theorem.

## `BALANCED_MATRIX_BOUND_v1`

Status: **promoted**.

Source contract: `CANDIDATES/BALANCED_MATRIX_BOUND_v1/CLAIM_CONTRACT_v1.md`.

SHA256: `818977f64bd09c722ca4ce90f3f3ff2bbe87cd08d4ff1960d711d012a906cd8a`.

Scope-preserving excerpt: the single contracted inequality with every matrix, partition, bit, row, game and measurability hypothesis.

Let \(m\) be any positive even integer and \(n\) any positive integer. Let \(M=(M_{rj})\) be any matrix in \(\{0,1\}^{m\times n}\) such that its \(n\) labelled columns are pairwise distinct and
\[
\sum_{r=1}^{m}M_{rj}=\frac m2\qquad\text{for every }j\in\{1,\ldots,n\}.
\]
Rows are labelled by \(\{1,\ldots,m\}\); repeated rows are permitted.

Let \(\mathcal P_n\) denote the set of all set partitions of \(\{1,\ldots,n\}\) into nonempty classes. For \(\tau\in\mathcal P_n\), let \(C(\tau)\) be its number of classes and let \(c_\tau(j)\) denote the class containing column \(j\). Associate one independent fair bit \(e_c\in\{0,1\}\) to each actual class \(c\) of \(\tau\). Define
\[
A_M(\tau)=\mathbb E_e\max_{1\le r\le m}\sum_{j=1}^{n}M_{rj}e_{c_\tau(j)}.
\]
The maximum uses every row, and each class has its one shared original bit, regardless of its size. Every partition is allowed, including the one-class partition, the partition into singleton classes, and all intermediate class counts \(1\le C(\tau)\le n\).

Let \(S=\{-1,1\}^{\mathbb N}\), where \(\mathbb N=\{1,2,\ldots\}\), with its product sigma algebra and fair product probability measure \(\nu\). Let \(X,Y\) be independent random elements of \(S\), each of law \(\nu\). A strategy pair consists of arbitrary measurable functions \(f,g:S\to\mathbb N\); no bound on their values and no dependence on only finitely many input coordinates is assumed. Player 1 selects coordinate \(f(Y)\) of \(X\), and Player 2 selects coordinate \(g(X)\) of \(Y\). Define
\[
V_2=\sup_{f,g}\mathbb P\bigl(X_{f(Y)}=1\text{ and }Y_{g(X)}=1\bigr),
\]
where the supremum is over all such pairs. Allowing strategies measurable for the completion of \(\nu\), or specified only almost everywhere, is included by taking measurable versions; the asserted bound covers these conventions as well.


For every matrix satisfying these hypotheses,
\[
V_2\le\frac1n\max_{\tau\in\mathcal P_n}A_M(\tau).
\]

## `ALL_LOW_CONNECTED_v4` — `ALL-LOW-CONNECTED-001`

Status: **promoted**.

Source contract: `CANDIDATES/ALL_LOW_CONNECTED_v4/CLAIM_CONTRACT_v4.md`.

SHA256: `3eb97fd9d65e898da60d6193bb429edd2b76cdbf548852d98b52b8c0e7923f45`.

Scope-preserving excerpt: the complete connected all-separated theorem with every actual local score at most five, including its full global and local object, bit, row and unrestricted-class conventions.

Let \(V=\mathbb F_2^4\) and \(\Omega=(V\setminus\{0\})\times\mathbb F_2\). Let \(\pi\) be any partition of the thirty labelled tokens in \(\Omega\) into \(C\) nonempty classes, and write \(c_\pi(a,b)\) for the class of \((a,b)\). Assume

\[
c_\pi(a,0)\ne c_\pi(a,1)\qquad(a\in V\setminus\{0\}).
\]

Form the undirected class multigraph whose vertices are the original classes and whose edge labelled \(a\) joins \(c_\pi(a,0)\) to \(c_\pi(a,1)\). Assume this graph is connected.

Give each original class an independent uniform bit \(e_c\in\mathbb F_2\). For every \(x\in V\), define

\[
f_e(x)=\sum_{a\in V\setminus\{0\}}\sum_{b\in\mathbb F_2}
e_{c_\pi(a,b)}\bigl(a\cdot x+b\bmod2\bigr),
\qquad
A_4(\pi)=\mathbb E_e\max_{x\in V}f_e(x).
\]

Each binary value in parentheses is interpreted as the integer zero or one. The expectation includes all \(2^C\) original bit assignments, and the maximum includes all sixteen rows, including zero.

For each nonzero \(z\in V\), let \(H_z=\{a\in V:a\cdot z=0\}\). Restrict each original class by intersection with \((H_z\setminus\{0\})\times\mathbb F_2\), deleting empty intersections without splitting surviving classes or merging different classes. For any such hyperplane \(H\), let \(J_H\) be its surviving class names, and give them independent uniform bits \(\eta_c\in\mathbb F_2\), for \(c\in J_H\). Define its actual restricted score by

\[
A(H)=\mathbb E_\eta\max_{\lambda\in H^*}
\sum_{a\in H\setminus\{0\}}\sum_{b\in\mathbb F_2}
\eta_{c_\pi(a,b)}\bigl(\lambda(a)+b\bmod2\bigr),
\]

where \(H^*\) is the full space of binary linear functionals on \(H\), and the binary values are again interpreted as integers. Every local functional is included. Assume

\[
A(H_z)\leq5\qquad(z\in V\setminus\{0\}).
\]

Then, for every partition satisfying these hypotheses,

\[
A_4(\pi)\leq\frac{171}{16}.
\]

There is no additional restriction on the original class count, class sizes, edge multiplicities, frequency placement, or endpoint orientations.
