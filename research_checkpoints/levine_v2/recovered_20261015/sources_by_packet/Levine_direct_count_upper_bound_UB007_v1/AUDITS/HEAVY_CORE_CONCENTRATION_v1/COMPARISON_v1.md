# Exact-version comparison: heavy-core concentration

Version: 1. Date: 2026-10-08 UTC.

## 1. Verdict and exact scope

**PASS** for mathematical correctness of the supplied reconstruction and for agreement of that reconstruction with the exact supplied contract and author proof, under PROTOCOL_AMENDMENT_EQUIVALENCE_v1.md.

This verdict is bound to these exact bytes:

- CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/CONTRACT_v1.md: SHA-256 90f805b615e2b26036fac28a562738fae4e4e536be6afe36d35d73d08f346b8fc7 is NOT the input hash; the correct hash is recorded immediately below to avoid any ambiguity.
- Contract, actual verified SHA-256: 90f805b615e2b26036fac28a562738fae4e536be6afe36d35d73d08f346b8fc7.
- CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/PROOF_v1.md: SHA-256 50147aef9a1ea446d66a7517cb0d33481aa2829874d358cbf9e8bf7dbb5e5823.
- AUDITS/HEAVY_CORE_CONCENTRATION_v1/RECONSTRUCTION_v1.md: SHA-256 79c1b238c8754baf6799d39878fb6888a373451d0311106297d16a7febdca609.
- AUDITS/HEAVY_CORE_CONCENTRATION_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md: SHA-256 b9882d7d91b1651ecdf6015628825375a5526171d7aba62f1fc24fc92f8032ca.
- PROTOCOL_AMENDMENT_EQUIVALENCE_v1.md: SHA-256 bdc20a8d0c1ea5112d1f1ec3e86ddc2ced2281f13ef4724925a5a1523c59a441.

The complete input inventory is in COMPARISON_INPUT_MANIFEST_v1.md. The author input manifest is also version-bound there. No changed mathematical bytes inherit this verdict.

The reconstruction is independently checked here, rather than accepted on its own assertion of success. Both arguments establish every contracted output. Their central crossing-label lemmas are exact algebraic reorganizations, not a replacement proof of an unrelated intermediate fact. All additional concentration and graph-counting ingredients needed for the outputs are present and correct in both arguments. No missing substantive step was supplied by importing another candidate or a promoted premise.

This is a comparison verdict only. It does not confer promotion, hostile-audit success, leakage clearance, or completion of the infinite-game conjecture. No inaccessible gate or history was consulted.

## 2. Hypothesis, quantifier, and object correspondence

References P and R below mean the exact PROOF_v1.md and RECONSTRUCTION_v1.md identified above. C means the exact CONTRACT_v1.md.

1. **Dimension and labels.** C, P Section 1, and R Section 1 all quantify over every integer d >= 1, use N = 2^d and q = N-1, and have exactly one edge for each a in A = F_2^d minus {0}. The label map is injective as a map from edges to A even when endpoints repeat. Both arguments use that distinct-label fact in bounding W(S), and neither assumes independently sampled labels. All logarithms are natural. Neither extends a log N formula to d = 0.

2. **Graph domain.** The vertex set V is finite and otherwise arbitrary. Every ordered edge (u_a,v_a) has distinct endpoints; orientations are fixed and arbitrary. Parallel unordered endpoint pairs and isolated vertices are allowed. Every degree and edge count includes multiplicity. P Section 1 and R Section 1 exactly match C. Distinct endpoints are used to obtain the 1/4 conditional mean on an edge with two outside endpoints; this would not hold for loops, which are excluded.

3. **Probability law and order of operations.** Every vertex receives an independent fair F_2 bit. The loss L_e(x) in both arguments is precisely the specified count of edges satisfying e_{u_a} = a dot x and e_{v_a} = 1+a dot x. Every minimum is over all N ambient rows, including x = 0. The object E delta is the expectation of min_x L_e(x), not min_x E L_e(x). P Sections 2 and 4 and R Sections 2 and 3 explicitly control the gap rather than interchanging these operations.

4. **Fixed H.** The fixed-set claims hold for every deterministic H subset V selected independently of the random bits. H may be chosen from the graph, labels, and orientations. Neither argument optimizes H after seeing bits. In particular H_400 is an admissible deterministic set. No hypothesis restricts the size of H for the universal fixed-set bound.

5. **Partition and degree data.** B, C, and M count, respectively, edges with two, one, and zero endpoints in H, so B+C+M = q. S is exactly the set of C crossing labels. For v outside H, D_v is the original degree. P deletes internal edges before concentration, but deletion affects no D_v for v outside H. R retains all edges for concentration and uses those same D_v. Both use T = sum_{v outside H} D_v^2, W(S) = max_t |{a in S:a dot t=1}|, and D(S) = C-W(S). R's auxiliary w_S(t) is the count inside P's definition of W(S). D(S) and D_v have different types and are never interchanged.

6. **Crossing-edge orientation objects.** P's j(a) and R's p(a) are the unique endpoint in H. P's r_a and R's b_a are the same offset: zero when that endpoint is u_a and one when it is v_a. P's heavy configuration h and R's conditioned configuration h have the same uniform law. R sometimes writes e_{p(a)} within a formula conditioned on h; there it is the fixed coordinate h_{p(a)}.

7. **Simple graphs.** Simplicity is imposed only for the simple-graph conclusions and means at most one edge for each unordered pair, irrespective of orientation. There is no maximum-degree or degeneracy assumption in that conclusion. Both arguments enforce exactly that condition when bounding the number of internal edges by the number of unordered pairs.

8. **Degenerate graphs.** For each integer k >= 1, the separate degeneracy conclusion assumes every nonempty induced subgraph has a vertex of degree at most k, counting parallel edges. P Section 6 and R Section 7 use precisely this iterative-removal hypothesis. They do not substitute degeneracy of the underlying simple support. The constant C(k) is independent of d, V, labels, and orientations.

9. **Deficit parameter and logical direction.** The quantitative core implication is for every real r > 0 satisfying E delta <= q/20-r. Both proofs preserve its non-strict conclusion. The implication from E delta < q/20 has a strict conclusion. Neither treats either necessary core condition as sufficient.

## 3. Independent correctness check of the reconstruction

### 3.1 Conditional bounded differences, including constants

R Section 2 proves a finite-bit-cube lemma for n >= 2 functions indexed by J and uniform independent bits. A bound c_i on the absolute change under a flip bounds the difference between the two conditional future means by c_i: the two expectations average over identical remaining-bit configurations. Given the prefix, the martingale increment is a fair symmetric pair of values whose absolute value is at most c_i/2. Its conditional moment-generating function is therefore at most exp(lambda^2 c_i^2/8).

The displayed cosh bound is justified by the power-series coefficient comparison (2r)! >= 2^r r!. Applying the estimate to either sign and successively conditioning gives E exp(lambda(mu_j-f_j)) <= exp(lambda^2 R/8), with R = sum c_i^2. Exponentiating the maximum, bounding it by the sum of n exponentials, and applying finite Jensen gives the error (log n)/lambda + lambda R/8. Finite Jensen is an explicitly invoked elementary background inequality, not a hidden candidate dependency.

For R > 0, lambda = sqrt(8 log n/R) is positive and the error is sqrt(R log n/2). The pointwise inequality min_j f_j >= min_j mu_j-max_j(mu_j-f_j) has the correct direction. For R = 0, every function is constant on the connected finite bit cube, including the zero-coordinate cube. Thus the zero-error case is valid. No independence between the different functions or rows is needed.

In the graph application, conditioning on h leaves the outside bits independent and fair. A flip at v outside H changes at most D_v indicators, each by at most one, even with parallel edges. Applying the lemma with n = N and R = T gives R Section 3 equation (1). The internal-edge count I_h(x) is fixed under those outside flips and causes no change to the concentration constant.

### 3.2 Conditional means and the crossing-label estimate

For a crossing edge the fixed endpoint must satisfy h_{p(a)} = a dot x+b_a. If it does, the fair outside endpoint succeeds with probability 1/2. The character identity

(1/2)1{h_{p(a)} = a dot x+b_a}
= [1+(-1)^(h_{p(a)}+b_a)(-1)^(a dot x)]/4

therefore verifies R's exact conditional mean

mu_h(x) = I_h(x)+M/4+C/4+F_h(x)/4.

The term I_h(x) is nonnegative for each h and x, so dropping it gives a valid lower bound after taking the minimum. Linearity of expectation suffices: no unsupported independence among edge indicators is used.

For any rows x,y, exactly w_S(x+y) crossing characters can differ. Each corresponding signed summand changes by at most two in absolute value. Hence the range of F_h across rows is at most 2W(S). Complementing every heavy bit changes all crossing signs simultaneously and preserves the uniform distribution on h. Consequently E_h min F_h = -E_h max F_h, and the range bound gives E_h min F_h >= -W(S). This remains valid when S is empty, because F_h is then identically zero. It proves the first fixed-set bound with its exact coefficient 1/4.

For nonzero t, the involution a -> a+e_j with t_j = 1 pairs the full F_2^d into opposite dot-product values. Exactly N/2 vectors give dot product one, and zero is not among them. Thus W(S) <= min(C,N/2). It follows that D(S) >= (C-N/2)_+. Also M+(C-N/2)_+ >= M+C-N/2 = (q-1)/2-B. Dividing by four gives both remaining fixed-set inequalities with no missing case or constant.

### 3.3 Core thresholds and strictness

Rearranging the last fixed-set bound under E delta < q/20 gives

B+sqrt(8T log N) > 3q/10-1/2.

The identity 4sqrt(T log N/2) = sqrt(8T log N) accounts for the constant. Under E delta <= q/20-r the same algebra gives the corresponding >= bound with +4r.

For tau = q/(400 log N), q and log N are positive. The strict degree threshold and the degree sum 2q imply |H_400| < 800 log N, including the empty-core case. Outside the core, D_v <= tau, so

T <= tau sum_{v outside H_400} D_v <= 2q tau = q^2/(200 log N).

Thus sqrt(8T log N) <= q/5 and sqrt(T log N/2) <= q/20. Subtraction yields B_400 > q/10-1/2 or, with deficit r, B_400 >= q/10-1/2+4r. All multiplicities are counted. A threshold below one does not invalidate the argument: then all positive-degree vertices belong to H_400 and the outside degree sum is zero.

### 3.4 Simple-graph conclusion

Simplicity gives B_400 <= h(h-1)/2 <= h^2/2 < 320000(log N)^2 < 320000d^2, using log 2 < 1. The strict estimate also holds at h = 0. The elementary dimension estimate 2^d-6 >= 3200000d^2 holds at d = 32 by the displayed exact integer comparison and propagates because 2d^2 >= (d+1)^2 for d >= 3. Therefore B_400 < (2^d-6)/10 = q/10-1/2 for all d >= 32. This contradicts the necessary core bound if E delta < q/20, proving E delta >= q/20.

For 1 <= d <= 31, nonnegativity of every realized loss gives E delta >= 0, and q <= 2^31-1. This proves the all-dimension additive bound. These are analytical integer comparisons, not executed computations or a finite-enumeration substitute.

### 3.5 Degeneracy conclusion

Successively removing a vertex of current induced degree at most k charges each internal edge once, and at most k edges per removed vertex. Thus an induced subgraph on h vertices has at most kh edges with multiplicity. It follows that B_400 <= 800k log N. The universal bound and the concentration threshold give

E delta >= 3q/40-1/8-200k log N.

Equivalently,

q/20-E delta <= 200k log N-N/40+3/20.

For u = N/(8000k) > 0, the internally justified inequality log u <= u-1 gives

200k log N-N/40 <= 200k[log(8000k)-1].

This proves the exact C(k) for every d >= 1. There is no asymptotic remainder, missing small-dimension case, or simple-support substitution.

**Independent reconstruction correctness: PASS.**

## 4. Central-mechanism equivalence, with an explicit transformation

### 4.1 Common intermediate and its exact dictionary

The common intermediate is a lower bound [M+D(S)]/4 on the heavy-bit average of the minimum conditional mean after discarding nonnegative internal contributions. Both obtain it by complement symmetry of the same crossing targets and the same diameter of the restricted row code. Both then subtract the same outside-bit concentration penalty.

Let c_x(a) = a dot x and z_h(a) = 1+h_{p(a)}+b_a. Since r_a = b_a and j(a) = p(a), this z_h is exactly P's target word. Define, for a general word w in F_2^S,

F_w(x) = sum_{a in S} [-(-1)^(w(a))](-1)^(c_x(a)).

For w = z_h this is precisely R's F_h(x). Coordinate by coordinate,

dist(w,c_x) = [C+F_w(x)]/2.

Consequently

d(w,C_S) = [C+min_x F_w(x)]/2,
d(bar w,C_S) = [C-max_x F_w(x)]/2,

d(w,C_S)+d(bar w,C_S)
= C-[max_x F_w(x)-min_x F_w(x)]/2.

Since D(S) = C-W(S), P's central pointwise inequality

d(w,C_S)+d(bar w,C_S) >= D(S)

is exactly equivalent to R's pointwise range inequality

max_x F_w(x)-min_x F_w(x) <= 2W(S).

This equivalence holds for every word w, not merely after averaging and not merely for target words realized by one graph. It uses the same row set, labels, and orientation offsets. P proves the pointwise inequality through separation from the complemented code and the Hamming triangle inequality. R proves the equivalent range bound by summing changes over differing coordinates. The identity min_{x,y} dist(c_x,bar c_y) = C-W(S) in P is the complemented form of the identical restricted-row diameter W(S) used in R; every difference x+y ranges over the full row space.

Under h -> h+1_H, z_h is complemented and F_h is negated. Thus P's averaged conclusion E_h d(z_h,C_S) >= D(S)/2 translates exactly into R's E_h min_x F_h(x) >= -W(S). The conditional-mean expressions M/4+(1/2)dist(z_h,c_x) and M/4+C/4+F_h(x)/4 are identical. This is an exact reorganization of the same central lemma and mechanism, allowed by the amendment; it is not validation based only on matching final constants.

### 4.2 Deleting internal edges versus retaining them

P writes L'_e(x) = L_e(x)-I_h(x), mu'_h(x) = E[L'_e(x)|h], and uses delta_e >= min_x L'_e(x). R instead concentrates L_e(x) directly and only then uses I_h(x) >= 0. The exact relation is

mu_h^R(x) = I_h(x)+mu_h^P(x),
mu_h^R(x)-L_e(x) = mu_h^P(x)-L'_e(x).

The centered deviations are identical for every h, outside-bit pattern, and x. Their flip bounds and T are therefore identical. Also min_x mu_h^R(x) >= min_x mu_h^P(x). Either ordering yields the same contracted lower bound. Keeping I_h until after concentration introduces no compatibility assumption and does not replace the central proof.

### 4.3 Concentration presentations

P Section 4 proves the interval-length exponential bound for arbitrary finite-support centered variables, then applies it to the conditional reveal martingale. R Section 2 proves its fair-two-point specialization directly using cosh. The actual increments here are exactly the fair-two-point variables in R, so no stronger hypothesis is needed. Both produce the identical conditional bound exp(lambda^2 T/8), followed by a finite-row exponential maximum estimate, the same lambda optimization, and a separate zero-variance treatment. P's generality beyond fair two-point increments is additional internally proved breadth, not a contract obligation missing from R.

P proves finite logarithmic averaging directly; R invokes elementary finite Jensen. These are equivalent elementary averaging steps. Neither treats a concentration result from another candidate as an assumed lemma.

### 4.4 Threshold, simple-graph, and degeneracy presentations

P Section 5 establishes a family of thresholds H_K for all real K > 0. R Section 5 derives directly its K = 400 specialization, which is the entire threshold family required by C. The unrestricted fixed-H bound in R is still universal, so this specialization changes no contracted quantifier. P's additional K-family is verified by its own degree-sum argument and is not an omitted contract output.

For simple graphs, P Section 7 substitutes the internal-edge cap into the expectation lower bound. R Section 6 argues by contradiction against the necessary core consequence of that same bound. The dimension inequality is identical after rearrangement: 2^d >= 3200000d^2+6. The two routes are direct and contrapositive presentations of the same bound and core counting, with the same threshold and small-dimension fallback.

P Section 6 and R Section 7 use the identical multiplicity-counting removal argument and the identical logarithmic optimization, merely solving for opposite sides of the final inequality. Changing the order of the simple and degenerate applications introduces no dependency cycle.

**Central-mechanism agreement under the amendment: PASS.**

## 5. Dependency and shared-lemma bookkeeping

There is no admitted promoted mathematical premise in either checked argument. The contract specifies what must be proved; its conclusions are not premises. The frozen game statement supplies only context, and its background bounds are unused.

The following exact-version internal matches record the shared mathematical ingredients. Every P reference is to proof hash 50147aef9a1ea446d66a7517cb0d33481aa2829874d358cbf9e8bf7dbb5e5823; every R reference is to reconstruction hash 79c1b238c8754baf6799d39878fb6888a373451d0311106297d16a7febdca609.

- Crossing conditional-mean identity: P Section 2, equation (6); R Section 3, the displayed mu_h identity. Proved internally in both; orientation dictionary is in Section 2 above.
- Complement/diameter lemma: P Section 3, equations (7)-(10); R Section 3, equations (2)-(4). Central equivalent presentations; exact algebraic equivalence is in Section 4 above.
- Conditional bounded-difference minimum lemma: P Section 4, equations (12)-(16); R Section 2 and Section 3 equation (1). Incidental shared concentration ingredient, internally proved in both with the exact needed constant; no external lemma is assumed.
- Half-space count and D(S) simplification: P Section 3, equations (9) and (11); R Section 4. Same internally proved pairing argument and algebra.
- Threshold/core estimate: P Section 5, equations (17)-(19) with K = 400; R Section 5, equations (6)-(8). Internally proved degree-sum bound and rearrangement.
- Degeneracy edge count and deficit optimization: P Section 6; R Section 7. Internally proved charging argument and log u <= u-1 optimization.
- Simple-core count and dimension threshold: P Section 7, equations (21)-(23); R Section 6, equations (9)-(10). Internally proved pair count, base comparison, and induction.

The author manifest discloses an exposed candidate source with SHA-256 e031770df06238d17f5209ef74cdb41dabbad77ef50a982cf94d1fd8e9190057 and describes it as guidance, not an admitted premise. That disclosure was seen only inside the allowlisted author manifest. The named source itself and all other files merely named there were not opened. The author's proof supplies its own derivations of all needed ingredients, so correctness here does not depend on accepting that source. This comparison does not independently verify the source's provenance or adjudicate its relationship to an unexamined candidate family.

The reconstruction manifest reports that its only campaign reads were STATEMENT.md, CONTRACT_v1.md, and BRIEF_v1.md, with the matching hashes. Its mathematical content is consistent with a complete standalone reconstruction. This comparator verifies its mathematical argument and the supplied exposure record; it does not claim a separate forensic or leakage audit.

No shared incidental lemma has been silently granted mathematical status merely because its provenance is recorded. No proof link in this comparison gives retroactive author exposure to the reconstruction worker.

## 6. Output-by-output comparison verdicts

1. Universal fixed-set chain for every admissible object and every fixed H: P equations (1), (10), (11), (16); R equations (4), (5). Same three expressions, coefficients, T penalty, and direction. **PASS.**
2. Necessary inequality for every fixed H when E delta < q/20: P Section 5; R equation (6). Same strict bound B+sqrt(8T log N) > 3q/10-1/2. **PASS.**
3. Unconditional size |H_400| < 800 log N and conditional B_400 > q/10-1/2: P Section 5 at K = 400; R Section 5. Same deterministic core and multiplicity. **PASS.**
4. For every r > 0, E delta <= q/20-r implies B_400 >= q/10-1/2+4r: P Section 5 final paragraph; R equations (7), (8) and following implication. Same non-strict conclusion. **PASS.**
5. Every simple object satisfies E delta >= q/20 for every d >= 32 without other graph assumptions: P Section 7; R Section 6. Same dimension threshold and permitted domain. **PASS.**
6. Every simple object in every d >= 1 satisfies E delta >= q/20-(2^31-1)/20: P Section 7; R Section 6. Same additive constant and full small-dimension coverage. **PASS.**
7. For every integer k >= 1, every multiplicity-counting k-degenerate object in every d >= 1 satisfies E delta >= q/20-C(k), C(k) = 200k[log(8000k)-1]+3/20: P Section 6; R Section 7. Same constant and quantifier order. **PASS.**
8. Finite-object boundary, with no universal unrestricted-multigraph q/20 theorem or infinite-game correspondence: C boundary; P Sections 1 and 8; R scope and Section 8. Same limitation. **PASS.**

## 7. Edge-case and boundary checks

- Empty H implies S is empty; all unconditioned edges have two outside endpoints. Both conditioning and complement arguments remain valid.
- Empty S gives W(S) = D(S) = 0, a unique empty restricted word, and F_h = 0. No injectivity of restriction is required.
- H = V or no positive-degree vertex outside H gives T = 0. P's retained loss is zero; R's loss is deterministic conditional on h. Neither divides by T in this branch.
- Repeated restricted row words remain among the full N row indices. Minima and maxima are unaffected by duplicates; the exponential sum uses N, which is a valid upper bound with duplicates. The zero row is never removed.
- Isolated vertices contribute zero to D_v and T; revealing or complementing their bits does not change any required identity.
- Parallel edges may correlate losses but are included separately in every flip bound, degree sum, and removal count. No edge-independence assumption occurs. Simplicity is invoked only in its designated application.
- Every d >= 1 gives q > 0 and log N > 0, so the threshold and optimized positive lambda are well-defined when T > 0. The d = 1 case is within every universal argument. The small-dimension simple bound is handled by nonnegativity.
- The d = 0 aside in P is expressly outside the theorem's logarithmic claims; R and C likewise make no such claim.
- No selection of bits, conditioning on a rare favorable event, loss of original probability mass, or adaptation of H to e is present.
- The infinite Levine target in STATEMENT.md requires additional obligations that are not supplied by either finite argument. This PASS does not assert those obligations.

## 8. Immutable equivalence-group record and final disposition

For this comparison only, record the central-mechanism equivalence class HEAVY_CORE_CONCENTRATION_v1-PROOF-RECONSTRUCTION. Its exact members are P Section 3 and R Section 3, identified by their full-file hashes above. Its common central lemma is the restricted-row complement/diameter bound and its complement-symmetric averaged conditional-mean consequence. The exact transformation is recorded in Section 4. The controlling amendment is hash bdc20a8d0c1ea5112d1f1ec3e86ddc2ced2281f13ef4724925a5a1523c59a441.

This immutable record groups two presentations within one candidate packet. It does not merge different candidate directories, assess unlisted candidate families, rewrite any original artifact, erase any historical verdict, or change the status of an external shared lemma. Every original input remains unchanged.

Final exact-version verdict: **PASS**. No mathematical mismatch, missing contracted output, changed probability law, unproved compatibility, or genuinely replaced central mechanism was found. No promotion was performed.
