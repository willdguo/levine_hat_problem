# Exact comparison of `INC-SMALL-COMPRESSION-001` — version 2

Comparison verdict: **NONVALIDATING**.

The exact candidate and reconstruction retain **candidate** status. Every mathematical assertion assessed or made in this comparison has that same status; this record confers no promotion, verifier-backed status, or outside-family audit status. The verdict is a mechanism mismatch, not a mathematical refutation of either argument.

Version note: the earlier `COMPARISON_v1.md` is preserved unchanged. Serialized inspection found that its inline math delimiter backslashes were lost while writing it. This version restores those delimiters; its mathematical analysis and NONVALIDATING verdict are unchanged. This version is the operative comparison record.

## Exact version binding and inputs

This comparison binds the following seven files, whose hashes were checked before review. No promoted dependencies were specified.

- `STATEMENT.md`, revision `S-0001`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- `CANDIDATES/INC_SMALL_COMPRESSION_v1/CANDIDATE_PROOF_v1.md`, SHA256 `f8368751bc88979143d3b2c35f71750521312df70185d1c803f6c533d7f4699a`.
- `CANDIDATES/INC_SMALL_COMPRESSION_v1/CLAIM_CONTRACT_v1.md`, SHA256 `7890d3c3ac86a47785acdb188d93fe5c643dabf074f09104214e89c269687220`.
- `CANDIDATES/INC_SMALL_COMPRESSION_v1/PREAUDIT_BRIEF_v1.md`, SHA256 `2d966d730eb7630a4af2f6cbead1480338eecd763d50bc9b4aafb6d6bd52bb10`.
- `CANDIDATES/INC_SMALL_COMPRESSION_v1/INPUT_MANIFEST_v1.md`, SHA256 `21f87e3ad9702a90fe3fc7348c5f7f973d79d989bbd63ffb265eb531a0d0de48`.
- `AUDITS/INC_SMALL_COMPRESSION_v1/RECONSTRUCTION_v1.md`, SHA256 `97801421ce0f4a3e971c63a8c62b0bbd21c6814ef502df72cb1537a5937563f1`.
- `AUDITS/INC_SMALL_COMPRESSION_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md`, SHA256 `e3e112fc3b6ba1035d71fa1b4c2f8acebc99364c70d7e82fcf920f8b3a776775`.

The accompanying `COMPARISON_INPUT_MANIFEST_v2.md` records the isolation and execution details. No referenced file beyond these seven inputs was opened. In particular, this comparator has seen no hostile verdict, leakage verdict, search discussion, route record, or author defense.

## Contract and quantified-object comparison

The contract, candidate theorem, and reconstruction's opening statement all concern the same field \(V=\mathbb F_2^4\), the same class of finite connected simple graphs \(G=(B,E)\), the exact edge count \(\lvert E\rvert=15\), and all three possibilities \(C=\lvert B\rvert\in\{7,8,9\}\). Neither proof silently restricts to a particular graph, ordering, isomorphism class, degree sequence, or labeling orbit.

All three quantify over every bijection \(\ell:E\to V\setminus\{0\}\). The reconstruction uses distinct labels to identify cuts with distinct label supports and to bound the dimension spanned by the six labels of a four-clique. It imposes no linear compatibility condition on the full labeling. The graph compression is explicitly applied only to an unlabelled clique-count bound, so it requires no extension or transportation of \(\ell\).

The independent uniform vertex bits, support \(D_\varepsilon\), nonzero witness range \(z\in V\setminus\{0\}\), affine sets \(Q_z=\{a:a\cdot z=1\}\), and event defining \(p(G,\ell)\) agree exactly. The candidate counts complement classes of assignments; the reconstruction counts graph cuts. Connectedness makes these objects bijective: equal cuts correspond precisely to identical or complementary assignments. Thus both count \(2^{C-1}\) equally likely objects, each arising from exactly two original assignments, and use
\[
p(G,\ell)=1-\frac{U}{2^{C-1}}.
\]
Both constant assignments are included. Their empty support lies in every \(Q_z\), so the empty cut is included in \(U\), as required.

Both proofs retain all vertices when forming \(G_z\), count isolated vertices as components, and allow disconnected hyperplane subgraphs. No independence of different \(G_z\) or their witness events is assumed. The count of exactly fifteen witnesses and seven edges in each \(G_z\) follows from the fixed binary dimension and label bijection.

The required outputs \(p(G,\ell)\ge1/2\), \(p(G,\ell)\ge53/128\), and \(p(G,\ell)\ge101/256\), respectively, are all stated and implied by the reconstruction. It additionally obtains \(p(G,\ell)\ge110/256\) for \(C=9\). That additional conclusion does not change the required claim's quantifiers, but its derivation is relevant to the mechanism mismatch below. Neither proof asserts a token-score result or resolves the full fixed hat-problem statement. Both specify no promoted dependency, external theorem, or computational certificate.

## Analytic correctness check of the complete reconstruction

No mathematical error was found in the reconstruction's complete argument. The following checks account for its steps, including the new step that prevents it from validating this candidate version.

### Cuts, component unions, and charging small cuts

Equality of cuts satisfies
\[
\delta_G(S)=\delta_G(T)\iff\delta_G(S\mathbin\triangle T)=\varnothing.
\]
Connectedness then gives \(S\mathbin\triangle T\in\{\varnothing,B\}\), proving the stated two-to-one assignment count. The event \(D_\varepsilon\subseteq Q_z\) says exactly that the assignment is constant on every component of \(G_z\), yielding \(2^{c_z-1}\) cuts. This is the same counting identity as candidate equations `(1.1)`–`(1.3)`.

A singleton subset is a union of components exactly when its vertex is isolated. A two-element subset is a union of components exactly when it consists of two isolated vertices or is an entire component of order two. For \(C\ge7\), subsets of sizes one and two cannot be complements of each other or of another such subset; hence their cuts are mutually distinct except for equality of the original subsets. They are also nonempty because \(G\) is connected and they are proper nonempty subsets. Therefore the reconstruction's local counts \(i_z\) and \(\binom{i_z}{2}+j_z\) are exact.

Charging all globally possible cuts in the chosen small families once, then taking a union bound only over cuts outside those families, proves reconstruction equations `(1)` and `(2)` with the stated upper-bound direction. It remains valid when some charged cuts are absent from the union. No incompatible selections of local cuts are asserted, and additional overlap only improves the upper bound.

### Component ranks and exceptional hyperplanes

For positive component ranks \(r_i\), simplicity gives
\[
7\le\sum_i\binom{r_i+1}{2}\le\binom{1+\sum_i r_i}{2}.
\]
The last inequality has difference \(\sum_{i<j}r_ir_j\ge0\). Thus the total rank is at least four. The partitions of four other than \(4\) and \(3+1\) have edge capacities at most six. The two remaining cases give precisely Type A, with one component of order five, and Type B, with a \(K_4\) and a \(K_2\), plus isolated vertices. These reproduce candidate Section 2.

The six distinct nonzero labels of a \(K_4\) cannot lie in a binary space of dimension at most two. If they occur inside one \(H_z\), they therefore span its entire three-dimensional space. Over \(\mathbb F_2\), a nonzero linear functional is determined by its kernel, so the \(K_4\) fixes \(z\). This proves the injection from Type B hyperplanes to four-cliques and \(b\le k_4(G)\), exactly as in candidate equation `(2.3)`.

### Neighbor transfers and the clique bounds

The reconstruction uses the same transfer as candidate Section 3: for adjacent \(u,v\), move the edges from \(v\) to its neighbors outside \(N(u)\cup\{u\}\) onto \(u\). The added edges were absent and cannot be loops or duplicates. The retained edge \(uv\) supplies a replacement walk for every deleted edge, proving connectedness. Each destroyed four-clique excludes \(u\); replacing \(v\) by \(u\) gives a new four-clique. Its other three vertices determine its unique preimage, and an added edge ensures the image was not a surviving old clique. This verifies the injection without requiring clique surjectivity.

If \(u\) is not universal, the first two edges of a shortest path to a nonneighbor allow a nonempty transfer. Each step strictly increases the bounded integer degree of \(u\), so termination is established. Removing the resulting universal vertex leaves a graph with \(m=16-C\in\{7,8,9\}\) edges, and every four-clique is counted exactly by \(t(R)+k_4(R)\).

The reconstruction supplies a different elementary proof of the same small-edge estimates. Its triangle table is valid. After isolated vertices are removed, a nonempty graph with at most five edges has a vertex of degree one or two, and one with at most nine edges has a vertex of degree at most three. Deletion removes at most \(\binom d2\) triangles and exactly \(d\) edges. For edge counts \(m=3,4,5,6,7,8,9\), the maxima of the permitted induction bounds \(T_{m-d}+\binom d2\) are, respectively,
\[
1,1,2,4,4,5,7,
\]
which agree with the claimed table. Counts at most two are the triangle-free base cases. This checks all permitted degree choices rather than assuming the table as a recurrence without proof.

Two distinct four-cliques share at most three edges, so their union requires at least nine. At exactly nine edges, two such cliques must share three vertices and exhaust all edges, giving \(K_5\) minus one edge together with any isolated vertices. Only its two four-element subsets omitting an endpoint of the missing edge are cliques. Thus \(k_4(R)\le1,1,2\) for \(m=7,8,9\), respectively, and the triangle bounds give the required \(k_4(G)\le5,6,9\) in the corresponding order. This matches the candidate's clique-count conclusions and preserves the universal-vertex compression mechanism.

### Final class-count cases

For \(C=7\), the rank bound gives \(c_z\le3\). At \(c_z=3\), Type A and Type B have two and one isolated vertices; otherwise \(2^{c_z-1}-1-i_z\le1\). Thus the reconstruction obtains \(U\le1+7+15+b\le32\), matching candidate Section 4 exactly in its final counting mechanism.

For \(C=8\), one has \(c_z\le4\). At \(c_z=4\), Type A and Type B have three and two isolated vertices; otherwise the residual count is at most three. Consequently \(U\le1+8+60+b\le75\), matching candidate Section 5.

For \(C=9\), the reconstruction's new residual count is
\[
R_z=2^{c_z-1}-1-i_z-\binom{i_z}{2}-j_z.
\]
When \(c_z\le3\), this is at most three. When \(c_z=4\), absence of isolated vertices would force component orders \(3,2,2,2\), with at most six edges, contradicting the known seven; hence \(R_z\le7-i_z\le6\). When \(c_z=5\), the exact Type A counts \(i_z=4,j_z=0\) give \(R_z=5\), and Type B counts \(i_z=3,j_z=1\) give \(R_z=8\). These exhaust the cases and prove \(R_z\le6+2b_z\).

The new pair-cut charging inequality therefore gives
\[
U\le1+9+\binom92+15\cdot6+2b\le46+90+10=146,
\]
and \(p(G,\ell)\ge110/256\ge101/256\). Every term and denominator has been checked. This is a complete alternate argument for this class count, with no additional assumption or external dependency.

## Mechanism comparison and exact nonvalidation evidence

The accepted brief supplies two collections of notions: neighbor transfers and universal vertices; singleton-vertex cuts, hyperplane component ranks, and isolated vertices. The reconstruction genuinely implements all those notions. The broad wording of the brief does not by itself reveal the difference between the final nine-vertex arguments.

The central candidate mechanism for \(C=9\) is nevertheless not reconstructed. In candidate Section 6, the global incidence total \(T=\sum_z i_z=\sum_v t_v\) is bounded by \(38\), using the affine systems on labels incident with individual vertices and constraints on the numbers of degree-one and degree-two vertices. Candidate Section 7 then introduces the number \(a\) of rank-four hyperplanes and uses
\[
4a-b\le T\le38,\qquad b\le5,\qquad a\le10.
\]
Only after obtaining this global restriction does the candidate sum its singleton residuals to obtain
\[
\sum_z f_z\le90+5a+b\le145,\qquad U\le155.
\]
These are the steps in candidate equations `(6.1)`–`(6.3)` and `(7.1)`–`(7.5)`.

The reconstruction proves none of the incidence bound \(T\le38\), the degree-count constraints leading to it, or the rank-four-count bound \(a\le10\). Instead it changes the global counting inequality by charging all two-vertex cuts as well as singleton cuts. Reconstruction equation `(2)` and its \(C=9\) calculation then bound a different residual \(R_z\) separately on every hyperplane. This avoids any aggregate control of the number \(a\). Its bound \(U\le146\) arises from that replacement mechanism, not from the candidate's \(U\le155\) argument.

This is a substantive change in the final mathematical mechanism, even though it proves the same required conclusion, proves a stronger additional conclusion, and retains the compression and singleton-incidence ingredients in common. The candidate's most specialized incidence step has been bypassed, not independently reconstructed. No prior audit was read, so this record does not identify any unseen objection as disputed; it identifies the exact bypass visible in the two proofs.

The small-edge triangle proof variation is not the reason for nonvalidation: there both arguments prove the same intermediate clique estimates through the same universal-vertex reduction. The nine-vertex change replaces the global inequality and eliminates a central quantitative dependency. It therefore requires a new candidate version with its own contract, brief, and full verification cadence under the stated comparison rule.

## Result and required handling

The exact comparison is **NONVALIDATING** for `CANDIDATE_PROOF_v1.md` at the hash above. Agreement on the quantified claim and mathematical correctness of the alternate reconstruction do not validate the original version's omitted incidence mechanism. No status advances through this comparison.

The reconstruction may be packaged as a new candidate proof, explicitly retaining its two-vertex-cut counting step, and then submitted to its own cadence. This report neither creates that candidate nor approves it. A repair to the existing comparison cannot consist of resubmitting the same candidate and reconstruction unchanged. Any changed proof or brief must receive its own immutable version and the required checks. The root should reconcile this exact verdict in the durable registry without marking either the route or target refuted.

This review was analytic. No mathematical computation, external source, or different-family participant was used.
