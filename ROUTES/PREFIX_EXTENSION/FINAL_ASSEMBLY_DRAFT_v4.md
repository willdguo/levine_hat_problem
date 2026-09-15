# Final finite assembly and infinite-game consequence — draft version 4

Status: **candidate**. This is a proof-author preparation artifact, not a frozen final-cadence contract. Every new assertion and deduction in this draft has status **candidate**. The finite assembly has one explicitly unpromoted ingredient, `D-LOW`, whose exact theorem statement is recorded below. No claim is promoted by this draft, and the campaign completion condition is not satisfied by its existence.

This work combines the already independently matured `PREFIX_EXTENSION`, `INCIDENCE`, and `LOCAL_STRUCTURE` families. The root's assignment records the novelty check: closest prior route `INC-BLOCK-001`, recorded as `F-0005`, differs materially because the promoted local catalogue, nine-seed extension, and combinatorial modules now permit a complete assembly. This author did not read `FAILED.md`, `REGISTRY.md`, `PROVED.md`, or any audit. This bounded preparation earns no independent-wave credit.

## 1. Fixed objects and the exact conclusion

Let \(V=\mathbb F_2^4\), encode \(a=(a_1,a_2,a_3,a_4)\) by \(a_1+2a_2+4a_3+8a_4\), and put
\[
\Omega_4=(V\setminus\{0\})\times\mathbb F_2.
\]
A partition \(\pi\) has \(C\) nonempty classes and class map \(c_\pi\). For one independent uniform bit \(e_c\) per original class, set
\[
L_{a,b}(x)=(a\cdot x+b\pmod2)\in\{0,1\},\qquad
F_{\pi,e}(x)=\sum_{a\ne0}\sum_{b\in\mathbb F_2}e_{c_\pi(a,b)}L_{a,b}(x),
\]
\[
A_4(\pi)=\mathbb E_e\max_{x\in V}F_{\pi,e}(x).
\]
Every maximum includes the zero row. Complementary tokens remain distinct even when their classes coincide. All separation means \(c_\pi(a,0)\ne c_\pi(a,1)\) for every nonzero \(a\). No other identification is prohibited.

For nonzero \(z\in V\), let \(H_z=\{a\in V:a\cdot z=0\}\). These are precisely the fifteen three-dimensional linear subspaces of \(V\). Restriction to \(H_z\) intersects each original class with \((H_z\setminus\{0\})\times\mathbb F_2\), deletes empty intersections, and neither splits nor merges surviving classes. Its score is the rank-three version of the displayed expectation, using all eight functionals on \(H_z\). A restriction is sharp precisely when its score equals \(81/16\).

The deductions below prove, conditional on the explicitly marked `D-LOW` ingredient,
\[
\forall\pi\text{ a partition of }\Omega_4,\qquad A_4(\pi)\le\frac{171}{16},
\qquad
\max_{\pi}A_4(\pi)=\frac{171}{16}.
\]
In particular they prove the fixed none-sharp all-separated target. They also prove, for the measurable two-player game defined in `STATEMENT.md`,
\[
V_2\le\frac{57}{160}.
\]
There are finitely many partitions of the fixed thirty-token set, so the maximum above is an actual maximum.

## 2. Exact ingredient statements, scope, and status

The statuses in this section are supplied explicitly by the root's bounded assignments, including the promotion of `BALANCED_MATRIX_BOUND_v1` as `P-0012` in the current assignment. They are not inferred from the immutable contracts' original status headers, several of which still say candidate. This author observed the exact contract bytes and SHA256 values in Section 10 but was prohibited from opening promotion or audit records. Before freezing the eventual final-cadence package, the root must retain the existing exact promotion bindings and bind the eventual `D-LOW` version. No older candidate version gains status through this draft.

### `D-CATALOG`: local high catalogue

Status: **promoted**, as supplied by the assignment. Exact object: `CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/CLAIM_CONTRACT_v2.md`, SHA256 `1558f7385cdbc4ad7ffb22f9d45f7aee27b554150805d20664ee9e576095333a`.

Let \(W=\mathbb F_2^3\), with nonzero frequencies encoded as \(1,\ldots,7\) in low-bit-first order. The domain is every all-separated partition of the fourteen tokens \((W\setminus\{0\})\times\mathbb F_2\), with \(2\le C\le14\), arbitrary shared class identifications, independent fair bits on its actual classes, and all eight rows. For a seven-bit word \(q=(q_a)_{a\ne0}\), let
\[
\mathcal H=\left\{q:\sum_{a\ne0}q_a a=0\right\}.
\]
The sum is over \(\mathbb F_2\). The exact allowed action is
\[
c'(Ma,b)=c(a,b+q_a),\qquad M\in GL(3,2),\quad q\in\mathcal H,
\]
together with an arbitrary bijective renaming of all classes. These actions preserve \(A_3\).

Every partition in this domain with \(A_3>5\) belongs either to the score-\(81/16\) sharp catalogue defined below or to the equivalence orbit of one of the following nine literal ordered seeds. No other value above five occurs. The nine orbits are disjoint. In each pair \(uv\), the first entry is the class at \((a,0)\) and the second the class at \((a,1)\); pairs are never sorted.

| Seed | Ordered pairs at frequencies \(1,\ldots,7\) | Classes | Exact local score |
|---|---|---:|---|
| \(M_1\) | \((01,01,02,03,04,31,41)\) | \(5\) | \(161/32\) |
| \(M_2\) | \((01,01,02,03,13,43,23)\) | \(5\) | \(161/32\) |
| \(M_3\) | \((01,01,02,03,31,41,04)\) | \(5\) | \(161/32\) |
| \(M_4\) | \((01,01,23,02,12,13,42)\) | \(5\) | \(161/32\) |
| \(M_5\) | \((01,02,03,04,12,24,34)\) | \(5\) | \(161/32\) |
| \(M_6\) | \((01,02,12,03,13,24,04)\) | \(5\) | \(161/32\) |
| \(N_3\) | \((01,02,03,04,14,24,35)\) | \(6\) | \(161/32\) |
| \(N_7\) | \((01,02,35,04,14,24,03)\) | \(6\) | \(161/32\) |
| \(U\) | \((01,02,12,03,14,15,06)\) | \(7\) | \(321/64\) |

The sharp set is exactly the following literal catalogue \(\mathcal S_W\); this is an equality of labelled partitions, not just equality of cardinalities. Start with
\[
\begin{aligned}
T_0&=(01,01,23,02,12,13,03),\\
T_1&=(01,01,02,03,13,13,03),\\
T_2&=(01,01,23,04,14,14,04),\\
T_3&=(01,02,03,04,14,24,34),\\
T_4&=(01,02,03,04,14,24,45).
\end{aligned}
\]
For a seven-bit integer \(m\), bit \(a-1\) swaps the endpoints at frequency \(a\). For \(T_0,T_1,T_2\), retain exactly the masks with
\[
\operatorname{par}(m\mathbin{\&}75)=\operatorname{par}(m\mathbin{\&}51)=0.
\]
For \(T_3\), retain exactly those with
\[
\operatorname{par}(m\mathbin{\&}75)=\operatorname{par}(m\mathbin{\&}45)=\operatorname{par}(m\mathbin{\&}30)=0.
\]
For \(T_4\), retain exactly those with
\[
\operatorname{par}(m\mathbin{\&}75)=1,\qquad
\operatorname{par}(m\mathbin{\&}45)=\operatorname{par}(m\mathbin{\&}30)=0.
\]
Here \(\operatorname{par}\) denotes parity of set bits and \(\mathbin{\&}\) denotes bitwise AND. Apply every linear frequency map in \(GL(3,2)\), retaining the constant token label except for the stated swaps, then canonicalize class names by first occurrence in the ordered scan \((1,0),(1,1),\ldots,(7,0),(7,1)\). The resulting union is \(\mathcal S_W\). It consists of exactly the all-separated partitions with score \(81/16\). Transport through any linear isomorphism \(W\to P\) defines \(\mathcal S_P\) for a three-dimensional frequency subspace \(P\); closure under all linear frequency maps makes the set independent of the isomorphism.

Only universal high-score coverage, the permitted equivalence action, the literal seed identities, and the exact equality of the sharp set with this catalogue are used below. The source contract also proves orbit sizes and exact retained catalogue outputs; those are not additional premises or numerical shortcuts in this assembly. In particular, no separately admitted rank-three gap theorem is used.

### `D-SEEDS`: every separated extension of each literal seed

Status: **promoted**, with its binding reconciled according to the assignment. Exact object: `CANDIDATES/NINE_SEED_EXTENSION_v1/CLAIM_CONTRACT_v1.md`, SHA256 `e9f999fca7449aacb816b2e50bab31769cdb69bec8df3eb631764075c3b9554c`.

Set \(H_0=\{a\in V:a_4=0\}\), whose nonzero frequencies are \(1,\ldots,7\). For each of the nine literal seeds in the preceding table, every all-separated partition \(\sigma\) of \(\Omega_4\) whose induced restriction to \(H_0\) is that seed as an equivalence relation satisfies
\[
A_4(\sigma)\le\frac{171}{16}.
\]
The literal ordered seeds in the two observed contracts coincide entry by entry. In particular, \(N_7\)'s noncanonical displayed class names are retained.

If a seed has \(r\) classes, the theorem includes every \(r\le C\le r+16\): \(5\le C\le21\) for each \(M_i\), \(6\le C\le22\) for \(N_3,N_7\), and \(7\le C\le23\) for \(U\). Existing seed classes may grow, new classes may be reused arbitrarily, and all outside identifications consistent with separation are included. There is no connectedness hypothesis, no assumption about other hyperplanes, and no smaller final-class cutoff. The score is the original thirty-token expectation with independent bits on the actual full classes.

### `D-LOW`: the one candidate dependency

Status: **candidate**. Present theorem statement only: `CANDIDATES/ALL_LOW_CONNECTED_v2/CLAIM_CONTRACT.md`, SHA256 `35ec42693af94e92d57e9aaf91cb5f151723d25d17bddc8c3170f5bab647ed2f`.

For every all-separated partition \(\pi\) of \(\Omega_4\) into \(2\le C\le16\) nonempty classes, form the undirected loopless class multigraph with one vertex per original class and one edge at every nonzero frequency \(a\), joining \(c_\pi(a,0)\) and \(c_\pi(a,1)\). If this graph is connected and every one of its fifteen actual hyperplane restrictions has score at most five, then
\[
A_4(\pi)\le\frac{171}{16}.
\]
Parallel edges, arbitrary endpoint orientations and class sizes, and every cross-frequency identification are included. Local restriction retains original class identities and uses all functionals on the actual hyperplane. This statement does not cover disconnected partitions or partitions with a local score greater than five.

This is the sole unpromoted mathematical ingredient used by the assembly. Its forthcoming modular replacement must complete its own cadence, and its exact promoted statement must imply every quantified case just stated, before the final proof is frozen. The present old contract is not asserted to become promoted automatically. No proof or evidence from that candidate was read here.

### `D-COMP`: component averaging

Status: **independently audited**, as supplied by the assignment. Exact object: `CANDIDATES/COMPONENT_AVERAGING_v1/CLAIM_CONTRACT_v1.md`, SHA256 `5289efdb4eed18034caebb7b64b253dff59b06107905be06e9bede28095576c8`.

For every all-separated partition \(\pi\) of the same thirty-token set \(\Omega_4\), there are finitely many all-separated partitions \(\pi_1,\ldots,\pi_m\) of \(\Omega_4\) and nonnegative rational numbers \(\lambda_1,\ldots,\lambda_m\) such that
\[
\sum_{i=1}^m\lambda_i=1,\qquad
A_4(\pi)=\sum_{i=1}^m\lambda_i A_4(\pi_i),
\]
and every \(\pi_i\) has connected class graph and at most sixteen nonempty classes. The graph uses one edge occurrence for each frequency and allows parallel edges. The score of every leaf is taken with independent fair bits on that leaf's actual classes. Sharpness is neither an assumption nor a preserved conclusion of this theorem.

### `D-SHARP`: the selected-plane theorem

Status: **independently audited**, as supplied by the assignment. Exact object: `PROOF_WEAK/propositions/P-SELECTED-ONE-001/CLAIM_CONTRACT_v2.md`, SHA256 `204c995ab0846d23a963f394ea5bf810592f2fd1e651944b29f3fd4ad5b6e191`.

For every all-separated partition \(\pi\) of \(\Omega_4\), if at least one three-dimensional frequency subspace \(P\) has induced restriction in the literal catalogue \(\mathcal S_P\) defined under `D-CATALOG`, then
\[
A_4(\pi)\le\frac{171}{16}.
\]
The two source contracts give exactly the same five templates, token order, mask predicates, frequency transport and canonicalization. Hence the catalogue premise here is literal object identity. The source theorem requires membership, not an independently assumed intrinsic classification; `D-CATALOG` supplies the required identification with numerical sharpness.

The selected-plane quantifier includes one or several eligible planes, arbitrary shared global bits, and all sixteen rows. Its possible catalogue class counts are \(4,5,6\); all extensions through \(C\le r+16\) are covered. Only the stated score consequence from the exact source contract is used; its internal loss identity and exhaustive output counts are not new premises of this draft.

### `D-NONSEP`: the non-all-separated theorem

Status: **independently audited**, as supplied by the assignment. Exact object: `PROOF_WEAK/propositions/P-SLE14-001/CLAIM_CONTRACT_v1.md`, SHA256 `fa89b80d718cf9c0a4401e5c0b031740e8a2838459ecd3a1b13d6d75cb9ee0fd`.

For every partition \(\pi\) of \(\Omega_4\), put
\[
s_\pi=\left|\{a\in V\setminus\{0\}:c_\pi(a,0)\ne c_\pi(a,1)\}\right|.
\]
If \(s_\pi\le14\), then \(A_4(\pi)\le171/16\). Every \(1\le C\le30\), every loop or parallel-edge pattern, every shared class identification, and all sixteen rows are included. The theorem excludes precisely the all-separated case as far as this assembly is concerned.

### `D-ATTAIN`: an exact matching partition

Status: **independently audited**, as supplied by the assignment. Exact object: `CANDIDATES/ATTAINMENT_v1/CLAIM_CONTRACT_v1.md`, SHA256 `50d253cd7784156dd3dd011574faeedca964a39c52eb341ac753562954ad88a7`.

The ordered endpoint pairs at frequencies \(1,\ldots,15\)
\[
\begin{aligned}
&(2,0),(2,1),(1,0),(3,5),(5,3),(3,5),(5,3),\\
&(3,4),(4,3),(3,4),(4,3),(5,4),(4,5),(5,4),(4,5)
\end{aligned}
\]
define a partition \(\pi_*\) into exactly the six nonempty classes \(0,\ldots,5\), with all complementary pairs separated, and its original score is
\[
A_4(\pi_*)=\frac{171}{16}.
\]
This is an unrestricted optimum-attainment witness; no claim that it has no sharp restriction is needed or made.

### `D-MATRIX`: the balanced-matrix bound

Status: **promoted**, identified as `P-0012` by the current assignment. Exact object: `CANDIDATES/BALANCED_MATRIX_BOUND_v1/CLAIM_CONTRACT_v1.md`, SHA256 `818977f64bd09c722ca4ce90f3f3ff2bbe87cd08d4ff1960d711d012a906cd8a`.

Let \(m\) be any positive even integer and \(n\) any positive integer. Let \(M\in\{0,1\}^{m\times n}\) have pairwise distinct labelled columns and exactly \(m/2\) ones in every column. Rows are labelled by \(1,\ldots,m\), and repeated rows are allowed. For every partition \(\tau\) of the column indices \(1,\ldots,n\) into nonempty classes, give each actual class one independent fair bit and define
\[
A_M(\tau)=\mathbb E_e\max_{1\le r\le m}\sum_{j=1}^nM_{rj}e_{c_\tau(j)}.
\]
Every row and every class count \(1\le C(\tau)\le n\) are included, with the same one class bit shared by all occurrences of that class. Let \(\mathcal P_n\) be the set of all such partitions.

For \(S=\{-1,1\}^{\mathbb N}\), with \(\mathbb N=\{1,2,\ldots\}\), the fair product law \(\nu\) and its product sigma algebra, let \(X,Y\) be independent with law \(\nu\). For arbitrary measurable functions \(f,g:S\to\mathbb N\), define
\[
V_2=\sup_{f,g}\mathbb P(X_{f(Y)}=1\text{ and }Y_{g(X)}=1).
\]
There is no bound on the chosen coordinates and no finite-input-dependence assumption. The theorem also covers strategies measurable for the completion of \(\nu\), or specified only almost everywhere, by taking measurable versions. Its exact conclusion is
\[
V_2\le\frac1n\max_{\tau\in\mathcal P_n}A_M(\tau).
\]
The theorem has no promoted mathematical dependencies and does not assert any numerical specialization or attainment. Its hypothesis verification for the particular affine matrix is supplied in Section 8 below.

## 3. Linear coordinates and actual local class-bit laws

Let \(T:V\to V\) be invertible. Transport the partition by the token bijection
\[
(a,b)\longmapsto(Ta,b),\qquad c_{\pi_T}(Ta,b)=c_\pi(a,b).
\]
Every original class has exactly one transported class and retains its single original bit. For every assignment \(e\) and row \(y\),
\[
\begin{aligned}
F_{\pi_T,e}(y)
&=\sum_{a\ne0,b}e_{c_\pi(a,b)}\bigl((Ta)\cdot y+b\pmod2\bigr)\\
&=F_{\pi,e}(T^{\mathsf T}y).
\end{aligned}
\]
The transpose is invertible, so all sixteen rows, including zero, are permuted. Thus every assignment's maximum and hence the original expectation are unchanged:
\[
A_4(\pi_T)=A_4(\pi).
\]
This bijection also preserves separation, nonempty classes, repeated edges and class identity.

Any linear isomorphism \(P\to H_0\) between three-dimensional frequency subspaces extends to an invertible \(T\) on \(V\): choose a basis of \(P\), map it to its prescribed basis of \(H_0\), choose one vector outside each subspace, and map the resulting fourth basis vectors to each other. The same extension applies to any prescribed \(GL(3,2)\) map on \(H_0\).

For precision about local rows, let \(i:W\to P\) be a linear isomorphism. The restrictions \(a\mapsto a\cdot x\), for \(x\in V\), realize every linear functional on \(P\). Indeed, any functional on a basis of \(P\) extends by assigning an arbitrary value to a fourth basis vector, and the nondegenerate dot product identifies every functional on \(V\) with a unique vector \(x\). Pulling back along \(i\) gives exactly all eight functionals on \(W\). The local maximum therefore is the rank-three maximum used by the contracts, independent of the chosen coordinates.

Every surviving local class is the nonempty intersection of exactly one original global class with the local token set. Different surviving local classes come from different original global classes. Their bits are therefore a subcollection of the original independent fair bits, so they have exactly the independent fair distribution required for the local score. Absent original classes do not contribute to that score. This is a marginal-law assertion for one restriction; it asserts no independence between restrictions in different planes.

## 4. The entire local mask group has an ambient score-preserving lift

Define the linear map
\[
K:\mathbb F_2^7\to W,\qquad K(q)=\sum_{a\ne0}q_a a.
\]
Its columns include the three coordinate vectors, so it is surjective and its kernel \(\mathcal H\) has dimension four. For \(t\in W\), set
\[
h_t=(a\cdot t)_{a\ne0}.
\]
If \(t\ne0\), the support of \(h_t\) is the four-point affine plane \(\{a:a\cdot t=1\}\). Writing it as \(a_0+\operatorname{span}(u,v)\), the sum of its vectors is
\[
a_0+(a_0+u)+(a_0+v)+(a_0+u+v)=0.
\]
Thus \(K(h_t)=0\); the assertion also holds for \(t=0\). The map \(t\mapsto h_t\) is injective because its entries at the coordinate frequencies recover \(t\). Its image has dimension three and its nonzero words have weight four.

Let \(\mathbf j\) be the word with all seven entries equal to one. Each coordinate is one at four of the seven nonzero vectors of \(W\), so \(K(\mathbf j)=0\). Its weight seven shows it is not an evaluation word \(h_t\). Consequently
\[
\mathcal H=\{h_t+\varepsilon\mathbf j:t\in W,\ \varepsilon\in\mathbb F_2\},
\]
with a unique such representation. This identifies every allowed mask in `D-CATALOG`.

An evaluation mask on a three-dimensional frequency subspace is a linear functional there and extends to \(a\mapsto a\cdot s\) on \(V\), by the basis-extension argument in Section 3. Define the corresponding global endpoint swap by
\[
c_{\pi_s}(a,b)=c_\pi(a,b+a\cdot s).
\]
For a fixed assignment, substituting \(b'=b+a\cdot s\) in the thirty-token sum gives
\[
F_{\pi_s,e}(x)=F_{\pi,e}(x+s).
\]
Translation permutes every row of \(V\), so it preserves each assignment's maximum and \(A_4\).

The remaining word \(\mathbf j\) lifts by reversal of every global complementary pair. Put
\[
c_{\pi_R}(a,b)=c_\pi(a,b+1),\qquad
B(e)=\sum_{a\ne0,b}e_{c_\pi(a,b)}.
\]
The sum \(B(e)\) counts token occurrences, including multiple occurrences of a single class. Since \(L_{a,b+1}(x)=1-L_{a,b}(x)\),
\[
F_{\pi_R,e}(x)=B(e)-F_{\pi,e}(x).
\]
For every row, the two complementary affine tokens at a fixed frequency sum to one. Hence
\[
\sum_{a\ne0,b}L_{a,b}(x)=15,\qquad
F_{\pi,1-e}(x)=15-F_{\pi,e}(x).
\]
The two preceding identities imply
\[
\max_xF_{\pi_R,e}(x)=\max_xF_{\pi,1-e}(x)+B(e)-15.
\]
Complementing every original class bit is a bijection of the full fair class-bit cube. Moreover each of the thirty token occurrences has bit expectation \(1/2\), even when its class appears elsewhere, so \(\mathbb EB=15\). Taking expectations proves
\[
A_4(\pi_R)=A_4(\pi).
\]
This reversal is an expectation identity; it does not claim equal maxima for a fixed original bit assignment. No independence between repeated occurrences of a class was used. Both endpoint operations are token bijections, preserve all class identities and separation, and introduce no empty class.

Combining a global evaluation swap and global reversal lifts every allowed local mask. In coordinates where the selected plane is \(H_0\), the decomposition \(q_a=a\cdot t+\varepsilon\) is lifted explicitly by \(s=(t_1,t_2,t_3,0)\) and the same \(\varepsilon\), so the resulting global class map before a frequency map is
\[
c'(a,b)=c_\pi(a,b+a\cdot s+\varepsilon).
\]
Its restriction realizes the exact local mask. The effects on outside frequencies are allowed by `D-SEEDS`, which imposes no fixed outside pattern.

## 5. Literal orbit transport, including inverses and renaming

For a local class map, denote the prescribed action by \((M,q)\), namely
\[
c'(Ma,b)=c(a,b+q_a).
\]
These actions form a group on token partitions with masks in \(\mathcal H\). To check the exact convention, applying \((M,q)\) and then \((N,r)\) gives the action with linear map \(NM\) and source mask
\[
u_a=q_a+r_{Ma}.
\]
Its frequency sum is
\[
\sum_{a\ne0}u_a a=K(q)+M^{-1}K(r)=0.
\]
The inverse of \((M,q)\) has linear map \(M^{-1}\) and mask \(\widetilde q_u=q_{M^{-1}u}\), which satisfies
\[
K(\widetilde q)=M K(q)=0.
\]
Thus membership in an equivalence orbit provides a transformation in the needed direction from the given local restriction to its literal seed, not merely from a seed to the restriction. Class renamings commute with token permutations and are invertible.

Let an all-separated global partition \(\pi\) have an actual restriction on some plane \(P\) with score greater than five and different from \(81/16\). Choose an ambient linear map sending \(P\) to \(H_0\). By Section 3 this preserves \(A_4\), and its induced local restriction has the same local score and class equivalences. By `D-CATALOG`, that local partition is equivalent to one of the nine nonsharp literal seeds; the stronger catalogue statement rules out every other score above five.

Choose the allowed action \((M,q)\) in the direction that sends the current local partition to this seed, followed by its necessary class renaming. Extend \(M\) to an ambient invertible map \(T\) preserving \(H_0\), and use Section 4 to lift \(q\). Applying the mask first and then the frequency map yields exactly
\[
c_{\sigma}(Ta,b)=c_{\pi'}(a,b+a\cdot s+\varepsilon),
\]
where \(\pi'\) denotes the partition after the initial plane transport. On \(H_0\) this is \(c_{\sigma}(Ma,b)=c_{\pi'}(a,b+q_a)\), the precise catalogue action. Each ambient operation preserves the full score.

A local class name labels one actual full class whenever that class meets \(H_0\). Rename these full classes consistently by the bijection supplied by the local orbit equivalence. Rename each remaining global class with a distinct fresh name, disjoint from the seed names. This is a bijection of the original global classes; it never merges different global classes or splits one class into several. Carry each original independent fair bit along this bijection. The full bit distribution and every token contribution are thereby preserved. This also covers the noncanonical displayed names of \(N_7\).

The resulting all-separated partition \(\sigma\) restricts to exactly the displayed literal seed as an equivalence relation and satisfies
\[
A_4(\sigma)=A_4(\pi).
\]
If the seed has \(r\) classes, every additional class contains at least one of the sixteen tokens outside \(H_0\). Hence \(r\le C\le r+16\), with no further bound needed. Every possible outside identification, including identifications with seed classes, is in `D-SEEDS`' domain. Applying that theorem gives
\[
A_4(\pi)=A_4(\sigma)\le\frac{171}{16}.
\]
No assertion is needed about the other fourteen local scores after transport. This entire argument applies to any such high nonsharp restriction, without assuming connectedness.

## 6. Every connected all-separated leaf is covered

Let \(\pi\) be a connected all-separated partition of \(\Omega_4\). Its class graph is loopless with fifteen edge occurrences and has at least two vertices. A connected finite graph on \(C\) vertices contains a spanning tree with \(C-1\) edge occurrences, so
\[
2\le C\le16.
\]
Parallel edges do not affect this argument. Consider the fifteen actual local scores of this partition.

1. If some score equals \(81/16\), that restriction is in \(\mathcal S_P\) by the exact sharp-set identification in `D-CATALOG`. Every local restriction is all-separated, and its nonempty class count is between two and fourteen, so the catalogue's hypotheses hold. Its literal templates, masks and coordinates coincide with `D-SHARP`'s catalogue, so `D-SHARP` yields \(A_4(\pi)\le171/16\). One eligible plane suffices, regardless of how many other planes are sharp.

2. Suppose no score equals \(81/16\), and all fifteen scores are at most five. The graph and class count meet every hypothesis of the candidate ingredient `D-LOW`, and the local rows and class-bit laws are those checked in Section 3. Therefore, conditional on that ingredient, \(A_4(\pi)\le171/16\).

3. Suppose no score equals \(81/16\), and at least one score exceeds five. Section 5 applies to that actual high nonsharp restriction and yields \(A_4(\pi)\le171/16\).

The three cases are disjoint and exhaustive: either an equality score exists or none does; in the latter alternative either every local score is at most five or at least one exceeds five. The equality endpoints are included in the first and second cases respectively. The classification is applied to actual induced restrictions of the current partition, never to independently selectable local partitions. No independence of the fifteen local restrictions is asserted.

## 7. Arbitrary partitions and exact finite optimum

Let \(\pi\) be any all-separated partition, with no connectedness assumption. Apply `D-COMP` and then Section 6 to each connected leaf:
\[
A_4(\pi)=\sum_{i=1}^m\lambda_i A_4(\pi_i)
\le\sum_{i=1}^m\lambda_i\frac{171}{16}
=\frac{171}{16}.
\]
The convex representation is exact, uses the same thirty labelled tokens at every leaf, and has nonnegative weights summing to one. Each leaf is judged using its own full classes and actual local restrictions. In particular, a none-sharp original partition may yield a sharp leaf, and such a leaf is covered by Case 1 rather than by any asserted preservation of none-sharpness. This resolves the arbitrary-class-count and disconnected-graph cases, conditional only on `D-LOW`.

If \(\pi\) is not all-separated, at least one of the fifteen complementary pairs has equal endpoint classes. Therefore \(s_\pi\le14\), and `D-NONSEP` gives the same upper bound. These two alternatives exhaust all partitions, including the one-class partition and every possible loop pattern. Hence
\[
\max_{\pi\in\mathcal P_4}A_4(\pi)\le\frac{171}{16}.
\]
The exact six-class witness in `D-ATTAIN` belongs to \(\mathcal P_4\) and has the matching score, so
\[
\boxed{\max_{\pi\in\mathcal P_4}A_4(\pi)=\frac{171}{16}.}
\]
This unrestricted equality uses no none-sharp hypothesis for the witness. The universal upper bound includes, in particular, every none-sharp all-separated partition required by `STATEMENT.md`.

## 8. The exact affine matrix and application of `D-MATRIX`

The general measurable-game bound is the exact promoted theorem `D-MATRIX`. Its finite matrix hypotheses and score identity are verified here for the present objects.

Index all sixteen rows by \(x\in V\), or equivalently by \(r(x)=1+x_1+2x_2+4x_3+8x_4\in\{1,\ldots,16\}\). Index the thirty columns by the tokens \((a,b)\in\Omega_4\), or equivalently by
\[
j(a,b)=2(a-1)+b+1\in\{1,\ldots,30\},
\]
where \(a\in\{1,\ldots,15\}\) is its low-bit-first encoding. These row and column index maps are bijections. Set
\[
M_{r(x),j(a,b)}=L_{a,b}(x)=(a\cdot x+b\pmod2)\in\{0,1\}.
\]
Thus \(M\) is a binary matrix with \(m=16\), a positive even integer, and \(n=30\), a positive integer. The row indexed by \(x=0\) is included.

For a fixed column \((a,b)\), the nonzero vector \(a\) has some coordinate \(a_i=1\). Let \(u\) be the corresponding coordinate vector, so \(a\cdot u=1\). Translation by \(u\) is a fixed-point-free involution on \(V\) and partitions all sixteen rows into eight pairs. In each pair,
\[
L_{a,b}(x+u)=1-L_{a,b}(x).
\]
Exactly one row in each pair has value one, so every column has exactly eight ones, equal to \(m/2\).

The labelled columns are pairwise distinct. Indeed, if the columns of \((a,b)\) and \((a',b')\) agree on all rows, their values at zero give \(b=b'\). Their equality at every other row then gives
\[
(a+a')\cdot x=0\qquad\text{for every }x\in V.
\]
Taking each coordinate vector for \(x\) proves \(a+a'=0\), so \(a=a'\). Hence equality of columns forces equality of their original tokens. This verifies the exact distinctness hypothesis without deleting any row or column.

There is a bijection between the full set \(\mathcal P_{30}\) of partitions of \(\{1,\ldots,30\}\) and the full set \(\mathcal P_4\) of partitions of \(\Omega_4\). Given \(\tau\in\mathcal P_{30}\), define its pullback \(\pi\) by
\[
(a,b)\sim_\pi(a',b')\quad\Longleftrightarrow\quad
j(a,b)\sim_\tau j(a',b').
\]
The column index map is a bijection, so its inverse sends every partition of \(\Omega_4\) to exactly one such \(\tau\). Nonempty actual classes correspond bijectively, without splitting or merging any class. This covers every class count from one through thirty, with no separation hypothesis.

Carry each actual class bit along this class bijection. The independent fair-bit law is preserved exactly, and multiple tokens in one class retain the same bit. For every assignment \(e\) and every row \(x\),
\[
\sum_{j=1}^{30}M_{r(x),j}e_{c_\tau(j)}
=\sum_{a\ne0}\sum_{b\in\mathbb F_2}L_{a,b}(x)e_{c_\pi(a,b)}.
\]
Both maxima use exactly the same sixteen rows via the bijection \(r\), including zero; both expectations use the same complete class-bit cube. Therefore
\[
A_M(\tau)=A_4(\pi),\qquad
\max_{\tau\in\mathcal P_{30}}A_M(\tau)=\max_{\pi\in\mathcal P_4}A_4(\pi).
\]
The game in `D-MATRIX` is the game of `STATEMENT.md`: the two stacks are independent fair sign sequences, Player 1 chooses \(f(Y)\) on \(X\), Player 2 chooses \(g(X)\) on \(Y\), and success requires both selected signs to equal one. Arbitrary measurable choices are covered. Applying the promoted theorem with the verified values \(m=16\) and \(n=30\) gives
\[
V_2\le\frac1{30}\max_{\tau\in\mathcal P_{30}}A_M(\tau)
=\frac1{30}\max_{\pi\in\mathcal P_4}A_4(\pi).
\]
Substituting the finite optimum from Section 7, still conditional on the explicitly candidate ingredient `D-LOW`, yields
\[
V_2\le\frac{171}{16\cdot30}=\frac{171}{480}=\boxed{\frac{57}{160}}.
\]

## 9. Dependency-use map and final-cadence boundary

| Ingredient or source | Exact mathematical use | Scope limitation respected |
|---|---|---|
| `STATEMENT.md` | Fixed partition, restriction, score, sharpness and game conventions | The target is not changed; all original class counts and rows remain included |
| `D-CATALOG` | Sharp-set equality in Section 6, and universal high nonsharp orbit coverage plus allowed action in Section 5 | Used only for actual separated rank-three restrictions; orbit cardinalities alone never identify a partition |
| `D-SEEDS` | Bounds the literal transported extension in Section 5 | Every outside identification and full class count is within the original seed-extension scope |
| `D-LOW` | Case 2 of Section 6 only | Used only for a connected separated graph with at most sixteen classes and all actual local scores at most five; still candidate |
| `D-COMP` | Exact convex reduction in Section 7 | No sharpness or local-score preservation assumed |
| `D-SHARP` | Case 1 of Section 6 | A literal catalogue witness is supplied by `D-CATALOG`; one or many selected planes are permitted |
| `D-NONSEP` | The non-all-separated branch of Section 7 | At least one equal complementary pair gives the required bound on \(s_\pi\) |
| `D-ATTAIN` | The matching lower bound in Section 7 | Supplies an unrestricted partition, with no none-sharp claim |
| `ROOT_GLOBAL_ASSEMBLY_v2.md` | Preparation mechanism and outline | Its historical candidate assertions are rederived here or replaced by the exact ingredient statements; it is not an extra premise |
| `FINAL_ASSEMBLY_DEPENDENCY_DECISION_v1.md` | Preparation boundary and source identification | No promotion is inferred from this preparation artifact |
| `D-MATRIX` | The exact general measurable-game inequality applied in Section 8 | Positive even row count, column balance, pairwise distinctness, full row set, actual class-bit correspondence and all column partitions are explicitly checked |

The ambient coordinate, mask, reversal, bit-law and class-renaming transport, and the exact affine-matrix hypothesis and score-identity verification, are parts of the full candidate argument. The general measurable balanced-matrix inequality itself is the exact promoted dependency `D-MATRIX`. They must be checked in the eventual final hostile audit and proof-blind reconstruction; they do not acquire the statuses of their ingredient theorems automatically.

No final claim contract or pre-audit reconstruction brief is frozen here. The root must first replace the sole candidate ingredient by the exact promoted connected-all-low version, retain exact existing ingredient bindings and statements, freeze a new full-theorem candidate version, and run the complete final cadence. This draft itself may not be substituted for that cadence or for an outside-family audit. Any mathematical edit to this draft requires a new versioned file.

## 10. Actual-input manifest

The author received the root's bounded assignments supplying the authorized input lists, reported exact dependency statuses, and novelty check. The current assignment additionally reports promotion of `BALANCED_MATRIX_BOUND_v1` as `P-0012` and authorizes only its exact claim contract and the author's prior assembly and dependency-statement artifacts beyond the existing context. No promotion record or audit was opened. No child, inventory, web search, mathematical experiment, or other pre-existing research source was consulted.

The following complete file bytes were exposed in the existing author context or the current continuation. The weak-source contract was displayed in full by the initial earlier batched read; only its Section 2 source-balanced-matrix premise was admitted mathematically for the prior version, and no assertion from that contract is a mathematical dependency of this version. Only the named source-line excerpt was displayed from the source text; it also is historical exposure, not a mathematical dependency of this version. No embedded references were followed.

| Actual input | Bytes | Observed SHA256 |
|---|---:|---|
| `STATEMENT.md` | `6546` | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `ROUTES/PREFIX_EXTENSION/ROOT_GLOBAL_ASSEMBLY_v2.md` | `9538` | `7585624b324da915ed61ecf8d284869ef9f716e2fd004c313492fbdcc760880b` |
| `ROUTES/PREFIX_EXTENSION/FINAL_ASSEMBLY_DEPENDENCY_DECISION_v1.md` | `3368` | `b9652d65eed79117ec69a6c02bb334c609ec73c972355a88c427620e7ddaed49` |
| `CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/CLAIM_CONTRACT_v2.md` | `5347` | `1558f7385cdbc4ad7ffb22f9d45f7aee27b554150805d20664ee9e576095333a` |
| `CANDIDATES/NINE_SEED_EXTENSION_v1/CLAIM_CONTRACT_v1.md` | `3415` | `e9f999fca7449aacb816b2e50bab31769cdb69bec8df3eb631764075c3b9554c` |
| `CANDIDATES/COMPONENT_AVERAGING_v1/CLAIM_CONTRACT_v1.md` | `1429` | `5289efdb4eed18034caebb7b64b253dff59b06107905be06e9bede28095576c8` |
| `CANDIDATES/ATTAINMENT_v1/CLAIM_CONTRACT_v1.md` | `1113` | `50d253cd7784156dd3dd011574faeedca964a39c52eb341ac753562954ad88a7` |
| `PROOF_WEAK/propositions/P-SELECTED-ONE-001/CLAIM_CONTRACT_v2.md` | `8405` | `204c995ab0846d23a963f394ea5bf810592f2fd1e651944b29f3fd4ad5b6e191` |
| `PROOF_WEAK/propositions/P-SLE14-001/CLAIM_CONTRACT_v1.md` | `2175` | `fa89b80d718cf9c0a4401e5c0b031740e8a2838459ecd3a1b13d6d75cb9ee0fd` |
| `PROOF_WEAK/verification/R-ZEROSHARP-AVG-WEAK-001-v2/candidate/CLAIM_CONTRACT_v2.md` | `5897` | `372a56237be4519c46b51ef8d6cc75beb60b2bb4e5f4bd13e339571310a09842` |
| `CANDIDATES/ALL_LOW_CONNECTED_v2/CLAIM_CONTRACT.md` | `1866` | `35ec42693af94e92d57e9aaf91cb5f151723d25d17bddc8c3170f5bab647ed2f` |
| `PROOF_WEAK/latex/main.tex`, lines `307`–`364` inclusive, exact concatenated source-line bytes | `2482` | `2985653f6e9d9c3ddd0b96290af70525c464fc839fe84542a0fb2dcba88046a0` |
| `ROUTES/PREFIX_EXTENSION/FINAL_ASSEMBLY_DRAFT_v3.md` | `37238` | `2b1ad966427b7019985030a75229f108d8f4a7f98fc726a64ba71922c5f2f2e7` |
| `ROUTES/PREFIX_EXTENSION/FINAL_DEPENDENCY_STATEMENTS_DRAFT_v1.md` | `13692` | `9738b8b429f6127e7ab6d128efb44f7ad9dcd050c5fe982e876ef55505fc2613` |
| `ROUTES/PREFIX_EXTENSION/FINAL_DEPENDENCY_STATEMENTS_MANIFEST_v1.md` | `9446` | `aefe3bd7c911576885717c2bc26fb9ee20bdf8040f32464bfc1c7fde6656d592` |
| `CANDIDATES/BALANCED_MATRIX_BOUND_v1/CLAIM_CONTRACT_v1.md` | `2416` | `818977f64bd09c722ca4ce90f3f3ff2bbe87cd08d4ff1960d711d012a906cd8a` |

The source-excerpt digest identifies only the stated source lines. The prior working-directory response and administrative hashing results were also in context. Current file reads and hashing are confined to the authorized exact matrix contract and this author's existing or newly written artifacts. Status assertions are attributed to the assignments, not to newly inspected status records. This version preserves the complete previous transport and finite coverage argument, introduces no claim of connected-all-low promotion, and is written by exclusive creation followed by inspection of its actual serialized bytes. Every mathematical edit requires a new version.
