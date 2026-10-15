# Levine quantized upper bound UB004 v1

Administrative delivery packet, assembled 2026-10-07. This packet reproduces existing records; it performs no mathematical execution, review, or promotion.

## Result and recorded status

The exact promoted bound is

V_2 <= 57/160 - 247/972160 - 19/249984 - 15/802816.

The included promotion record identifies UB004 as promoted in P0035 after its recorded verification cadence. Its full scope covers every deterministic measurable strategy pair f,g: {-1,1}^N -> N, including infinite-coordinate dependence and unbounded output ranges; no attainment is assumed. The finite conclusions apply to every complete partition, not only separated partitions:

- B_4 <= 57/160
- B_5 <= 57/160 - 247/972160
- B_6 <= 57/160 - 247/972160 - 19/249984

Frozen candidate-contract wording is reproduced unchanged and does not supersede the later promotion record. No new outside-family or human audit is claimed. The bound remains strictly above 7/20; the exact 7/20 target remains unresolved, and this packet does not complete S0001.

## Inherited limitations and extent of this packet

E4 historical computational correctness and isolated reconstructions are inherited rather than rerun. Some older selected-plane separate archival manifests are unavailable; embedded hashes and full reports are retained in the inherited archive. The narrowed E4 dependency closure excludes the older nonseparated mechanism-comparison limitation, and the missing balanced-transfer brief/author manifest does not affect the admitted interface. Historical human attestations provide provenance, not a new outside-family audit. A substantive inherited-premise defect requires retraction and dependent-version review.

This is not complete source closure. It contains the main proof, contract, promotion, four adjacent premise interfaces, the six specified dependency proofs with their contracts and promoted statements, the admitted E4 statement, and the main four gate reports and available input manifests. The six inherited graph interfaces and E4 source proofs are not reproduced except to the extent their content already appears in the named statements. References and hashes inside reproduced sources do not mean those referenced bodies are included or independently checked here.

Each source section records its exact repository-relative path, byte length, and SHA256. Its literal source body is reproduced without modification inside a fenced block. The companion JSON manifest records byte offsets and independent read-back checks for all bodies. Assembly validation establishes byte fidelity only, not mathematical correctness.

## Source inventory

1. `CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PROOF_v1.md`
2. `CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/CONTRACT_v1.md`
3. `AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/PROMOTION_v1.md`
4. `CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/E4_STATEMENT_v1.md`
5. `CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/PMT001_STATEMENT_v1.md`
6. `CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/QJD001_STATEMENT_v1.md`
7. `CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/R3S001_STATEMENT_v1.md`
8. `CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/PROOF_v1.md`
9. `CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/CONTRACT_v1.md`
10. `CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/PROMOTED_STATEMENT_v1.md`
11. `CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/PROOF_v1.md`
12. `CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/CONTRACT_v1.md`
13. `CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/PROMOTED_STATEMENT_v1.md`
14. `CANDIDATES/RANK_THREE_SHARP_DELETION_v1/PROOF_v1.md`
15. `CANDIDATES/RANK_THREE_SHARP_DELETION_v1/CONTRACT_v1.md`
16. `CANDIDATES/RANK_THREE_SHARP_DELETION_v1/PROMOTED_STATEMENT_v1.md`
17. `CANDIDATES/WEIGHTED_RANGE_AMPLIFICATION_v1/PROOF_v1.md`
18. `CANDIDATES/WEIGHTED_RANGE_AMPLIFICATION_v1/CONTRACT_v1.md`
19. `CANDIDATES/WEIGHTED_RANGE_AMPLIFICATION_v1/PROMOTED_STATEMENT_v1.md`
20. `CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/PROOF_v1.md`
21. `CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/CONTRACT_v1.md`
22. `CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/PROMOTED_STATEMENT_v1.md`
23. `CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/PROOF_v1.md`
24. `CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/CONTRACT_v1.md`
25. `CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/PROMOTED_STATEMENT_v1.md`
26. `EVIDENCE/UPPER_BOUND_AUDIT/ADMITTED_E4_STATEMENT_v1.md`
27. `AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/LEAKAGE_v1.md`
28. `AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/HOSTILE_v1.md`
29. `AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/RECONSTRUCTION_v1.md`
30. `AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/COMPARISON_v1.md`
31. `AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/HOSTILE_INPUT_MANIFEST_v1.md`
32. `AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md`
33. `AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/COMPARISON_INPUT_MANIFEST_v1.md`
34. `CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/AUTHOR_INPUT_MANIFEST_v1.md`

## Source 1: CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PROOF_v1.md

Original path: `CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PROOF_v1.md`

SHA256: `06d575908af99ddfebecd8a74bf9286955e023a8ae2bd08b58c2892adc216557`

Original bytes: 12000

````text
# Quantized universal upper bound: candidate proof v1

2026-10-07. Frozen candidate only. This package is not promoted, independently audited, or an exact-target completion. It is a new modular theorem and does not amend any earlier candidate.

## 1. Definitions and exact dependencies

For each integer d >= 1 let V_d = F_2^d, V_d* = V_d minus {0}, q_d = 2^d - 1, and J_d = V_d* times F_2. A complete partition pi partitions every token in J_d into nonempty actual classes. Distinct classes receive independent uniform integer bits E_C in {0,1}; all occurrences of one class share its bit. Write [a,b]_pi for the class of token (a,b). Define, with the dot product evaluated in F_2,

T_pi(x,E) = sum_{a in V_d*} E_[a,a dot x]_pi,
A_d(pi) = E max_{x in V_d} T_pi(x,E),
a_d(pi) = A_d(pi)/(2q_d),
B_d = sup_{all complete partitions pi of J_d} a_d(pi).

The zero evaluation row is included. A partition is separated when [a,0]_pi and [a,1]_pi differ for each a; there are no restrictions between distinct labels. Every quantity is finite, since the token set is finite.

For the infinite game, X and Y are independent fair product sign sequences on {-1,1}^N with the product sigma-algebra. Strategies f,g: {-1,1}^N -> N are deterministic measurable maps, with N discrete. Put v(f,g) = P[X_{f(Y)} = Y_{g(X)} = 1] and V_2 = sup_{f,g} v(f,g). Neither finite-coordinate dependence nor bounded output range nor attainment is assumed.

Only four mathematical premises are imported, in their unchanged adjacent copies:

- E4: PREMISES/E4_STATEMENT_v1.md, the all-separated rank-four upper interface.
- PMT001: PREMISES/PMT001_STATEMENT_v1.md, the verified separation, full-measurable game bridge, and parameterized multiscale transfer interface.
- QJD001: PREMISES/QJD001_STATEMENT_v1.md, the quantized joint range-defect interface.
- R3S001: PREMISES/R3S001_STATEMENT_v1.md, the rank-three sharp deletion interface.

The production gate for QJD001 was supplied as promotion P0033, and the exact promoted-interface bytes have SHA256 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd. This proof uses only the conclusions of the four admitted interfaces. It does not import an unpromoted high-rank probability statement, any other candidate theorem, or the user-stated background upper bound.

## 2. Expected-range normalization for every complete partition

For any complete partition, including nonseparated ones, define integer-bit random quantities

S_pi(E) = (1/2) sum_a (E_[a,0]_pi + E_[a,1]_pi),
c_a(E) = (E_[a,0]_pi - E_[a,1]_pi)/2,
F_pi(x,E) = sum_a c_a(E) (-1)^(a dot x).

If a dot x = 0 the corresponding summand of S_pi + F_pi is E_[a,0]_pi; if a dot x = 1 it is E_[a,1]_pi. Hence T_pi = S_pi + F_pi pointwise, and E S_pi = q_d/2 by linearity, without any assumption that the summands are independent.

Complement all actual-class bits simultaneously. Their joint uniform product law is unchanged and every c_a changes sign, so F_pi becomes -F_pi. Therefore E max_x F_pi = -E min_x F_pi. If range means maximum minus minimum over all V_d, this gives

A_d(pi) = q_d/2 + (1/2) E range(F_pi),
a_d(pi) = 1/4 + E range(F_pi)/(4q_d).                 (1)

These identities remain valid when a pair of endpoints belongs to one class: its coefficient is then zero. No strategy or graph premise is involved in (1).

## 3. General restriction identity

Fix d >= 2, put q = 2^d - 1 and k = 2^(d-1) - 1, and let H range over all distinct linear hyperplanes in V_d. There are q of them: every nonzero t defines H = t-perp, and over F_2 the defining nonzero functional is unique.

Restrict pi to the tokens (H minus {0}) times F_2 by intersecting each actual class with that token set and discarding empty intersections. This is a complete partition, written pi|H. Two remaining tokens have equal restricted classes exactly when their original classes agree. Thus the original independent bits on surviving classes have exactly the independent fair-class-bit law required for pi|H. They are not resampled separately for different H in the following joint calculation.

Choose any linear isomorphism iota: F_2^(d-1) -> H to identify its labels with the usual rank-(d-1) labels. The restrictions of x -> (a -> a dot x) to H run over all linear functionals on H: extend any functional from a basis of H to a basis of V_d, and use nondegeneracy of the standard dot product to represent the extension. Consequently, as x varies over V_d, the values of

F_{pi,H}(x,E) = sum_{a in H minus {0}} c_a(E) (-1)^(a dot x)

are exactly the values of the rank-(d-1) Fourier function of pi|H, with possible repetitions. In particular its range over V_d equals the range used in (1) at rank d-1. This proves that the restricted normalization is unaffected by basis choice or by evaluating on the full ambient space.

Write R_pi(E) = sum_H range(F_{pi,H}) - k range(F_pi). Applying (1) to pi and to each restricted partition gives the exact identity

(1/q) sum_H a_{d-1}(pi|H) - a_d(pi)
    = E R_pi / (4qk).                              (2)

Indeed the constant terms 1/4 cancel, while the first range term has denominator 4qk and the second is k E range(F_pi)/(4qk). This proves (2) internally for every complete partition, without separation, independence between restrictions, or a maximizing partition assumption.

Each restricted normalized value is at most B_(d-1). It follows that, whenever E R_pi >= D,

a_d(pi) <= B_(d-1) - D/(4qk).                      (3)

For a separated pi, form the loopless multigraph whose vertices are the actual classes and whose edge object labelled a joins [a,0]_pi to [a,1]_pi, oriented from the first to the second. Parallel edges and disconnected components are allowed; orientation is fixed before bits are sampled. The coefficient c_a is exactly the QJD001 coefficient. The shared bits, full-row ranges, hyperplanes, and R_pi are exactly those in QJD001. Thus QJD001 applies to every separated complete partition at every d >= 4.

PMT001 separately ensures B_d = sup_{separated pi} a_d(pi). A uniform bound (3) for all separated pi therefore bounds B_d for all complete partitions; it is not necessary to claim a defect bound for nonseparated pi.

## 4. Rank-four base and endpoint-token reversal

The E4 premise uses the functional

E max_x sum_{(a,b) in J_4} L_(a,b)(x) E_[a,b],
L_(a,b)(x) = (a dot x + b mod 2),

rather than T_pi. For each a, its nonzero term is the token b = 1 + a dot x.

Given any separated partition rho for T, define pi by the bijective endpoint reversal (a,b) -> (a,b+1): the class of (a,b) in pi corresponds to the class of (a,b+1) in rho. This induces a bijection on actual classes and preserves separation. Couple corresponding class bits. The E4 sum for pi then equals sum_a E_[a,a dot x]_rho = T_rho(x,E), for every x and every bit assignment. E4 yields A_4(rho) <= 171/16. PMT001's separation conclusion now yields the all-partition bound

B_4 <= (171/16)/30 = 171/480 = 57/160.             (4)

This supplies the base from E4, rather than treating the background bound in the campaign statement as a premise.

## 5. Rank-five and rank-six losses

For d=5, QJD001 gives E R_pi >= 741/1568 for every separated pi. Here q=31 and k=15. Equations (3), (4), and PMT001 separation give

B_5 <= B_4 - (741/1568)/(4 times 15 times 31)
    <= 57/160 - 247/972160.                         (5)

The fraction is exact: 4 times 15 times 31 = 1860; cancelling 3 from 741/1860 gives 247/620; and 1568 times 620 = 972160.

For d=6, QJD001 gives E R_pi >= 19/32, now with q=63 and k=31. The same argument gives

B_6 <= B_5 - (19/32)/(4 times 31 times 63)
    <= 57/160 - 247/972160 - 19/249984.             (6)

Here 4 times 31 times 63 = 7812 and 32 times 7812 = 249984. In particular (6) is an exact all-partition base, as required by the later PMT001 application. The QJD001 numerical conclusions are imported as promoted conclusions, not rederived from any unadmitted hypothesis.

## 6. Rank-three input, tail, and the complete infinite game

R3S001 states for every loopless multigraph with seven distinguishable edge occurrences bijectively labelled by F_2^3 minus {0}, under independent fair actual-vertex bits, that the probability of an odd-cardinality zero-sum subset of active labels is at least 3/16. Its graph class explicitly permits parallel edges, disconnected components, and isolated vertices. This is exactly PMT001's hypothesis L(3,3/16); no edge-independence assertion is substituted. Its sharpness statement and its additional expectation conclusion are not needed.

Apply PMT001 with r=3, p=3/16, s=6, and the all-partition base M from the right side of (6). The coefficient p/[4(2^r-1)] is (3/16)/28 = 3/448. For every integer d >= 6, the resulting bound is

B_d <= M - (3/448) sum_{n=6}^{d-1} (2^n-1)^(-3/2).

PMT001's verified infinite-game conclusion applies to the same measurable strategy class as defined in Section 1, and yields

V_2 <= M - (3/448) sum_{n=6}^{infinity} (2^n-1)^(-3/2).       (7)

In particular the passage to (7) is furnished by the admitted full-measurable bridge and convergent-tail conclusion. There is no extra assumption of finite-prefix strategies, finite output ranges, strategy attainment, or convergence of optimal strategies.

For completeness, the rational lower bound on the tail is purely elementary. For every positive integer n,

(2^n-1)^(3/2) < 2^(3n/2) <= 2^(n+ceil(n/2)),

so (2^n-1)^(-3/2) >= 2^(-n-ceil(n/2)). Pair n=6+2l and n=7+2l, for l >= 0. Their comparison exponents are respectively 9+3l and 11+3l. Thus

sum_{n=6}^{infinity} (2^n-1)^(-3/2)
    >= sum_{l=0}^{infinity} (2^(-9-3l) + 2^(-11-3l))
    = (1/512 + 1/2048)/(1-1/8)
    = (5/2048)(8/7)
    = 5/1792.

All terms are nonnegative; the paired series is geometric. Multiplication by 3/448 gives 15/(448 times 1792) = 15/802816, since 1792 times 448 = 802816. Combining with (7) proves the required universal bound

V_2 <= 57/160 - 247/972160 - 19/249984 - 15/802816.           (8)

Every measurable pair individually satisfies the same bound, since v(f,g) <= V_2. The permitted premise PMT001 also states this full scope directly.

## 7. Scope and limitations

Equations (4), (5), and (6) hold for all complete partitions, with arbitrary same-label or cross-label identifications, because PMT001 separation is applied before the graph arguments. Restricted partitions retain the original actual-class dependence; different restrictions are never presumed independent. Every evaluation includes zero. The endpoint-token convention has been reconciled pointwise. Both normalized rank losses and the tail coefficient have been checked by the displayed exact integer arithmetic, without mathematical execution.

The number in (8) is below 57/160 because all three subtractions are positive. It is still above 7/20: the base difference is 57/160 - 7/20 = 1/160, whereas each subtraction is less than 1/1000 (respectively 247000 < 972160, 19000 < 249984, and 15000 < 802816), and their sum is less than 3/1000 < 1/160. No equality with 7/20, lower-bound witness, or target completion follows. No numerical comparison to an unavailable older candidate is assumed or certified here.

E4 retains all inherited archival limits. Its historical computational correctness and isolated reconstructions are inherited, not rerun; certain older selected-plane separate archival manifests remain unavailable, with embedded hashes and full reports retained. The narrowed interface excludes the older nonseparated mechanism-comparison limitation. The missing balanced-transfer brief/author manifest does not affect that admitted interface. Historical human attestations are provenance, not a current outside-family audit. E4's dependency closure is the one recorded in its unchanged copy; none of those source proofs or archives was newly read or separately imported. A substantive defect in an inherited premise requires retraction and dependent-version review. This candidate acquires no status beyond its own subsequently completed review cadence.

````

## Source 2: CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/CONTRACT_v1.md

Original path: `CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/CONTRACT_v1.md`

SHA256: `549a7cadcf58f467dd97e4e24474fe7f0ff40aa5a9f4cb98cc8b8d97485df400`

Original bytes: 4203

````text
# Quantized universal upper bound: theorem contract v1

2026-10-07. Frozen candidate contract only. No promotion, independent outside-family audit, or exact-target completion is asserted.

## Definitions

For every integer d >= 1, let V_d = F_2^d with its standard dot product, V_d* = V_d minus {0}, q_d = 2^d - 1, and J_d = V_d* times F_2. A complete partition pi partitions all 2q_d labelled tokens of J_d into nonempty actual classes. No class-size restriction or token-identification restriction is imposed. In particular, the tokens (a,0) and (a,1) may share a class. Each distinct actual class C receives one independent uniform bit E_C in {0,1}; every occurrence of C uses that same bit. Let [a,b]_pi denote the actual class of (a,b). Define

T_pi(x,E) = sum_{a in V_d*} E_[a,a dot x]_pi,
A_d(pi) = E[max_{x in V_d} T_pi(x,E)],
B_d = sup_{complete partitions pi of J_d} A_d(pi)/(2q_d).

The dot product is evaluated in F_2, so its value selects token 0 or 1. The maximum is over every x, including zero. A separated partition means [a,0]_pi != [a,1]_pi for every a; identifications between distinct labels remain unrestricted.

Let N = {1,2,...}, S = {-1,1}^N with its product sigma-algebra and fair product probability measure, and X,Y independent samples from this measure. A strategy pair consists of deterministic measurable maps f,g:S -> N, where N has its discrete sigma-algebra. Define

v(f,g) = P[X_{f(Y)} = Y_{g(X)} = 1],
V_2 = sup_{all such measurable pairs (f,g)} v(f,g).

All countably infinite strategies are included, even with dependence on infinitely many coordinates and unbounded output ranges. Null-set modifications do not change the value; no supremum is assumed attained.

## Admitted hypotheses

The sole mathematical premises are the following four exact interfaces, supplied unchanged with this contract. Their complete definitions, hypotheses, conclusions, and limitations are part of these premise bindings:

- E4: PREMISES/E4_STATEMENT_v1.md. SHA256 7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc.
- PMT001: PREMISES/PMT001_STATEMENT_v1.md. SHA256 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2.
- QJD001: PREMISES/QJD001_STATEMENT_v1.md. SHA256 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd.
- R3S001: PREMISES/R3S001_STATEMENT_v1.md. SHA256 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d.

No other candidate, user-supplied background bound, source proof, probability theorem, strategy realization, or lower witness is admitted. The QJD001 promotion gate was supplied as P0033 with the exact binding above. Admitted interfaces may retain their originally frozen contract wording; this package does not alter those bytes or confer new status on them.

## Required numerical conclusions

For every complete partition at each indicated rank, its normalized expected maximum satisfies the corresponding bound below. Equivalently,

B_4 <= 57/160,
B_5 <= 57/160 - 247/972160,
B_6 <= 57/160 - 247/972160 - 19/249984.

Every measurable infinite strategy pair satisfies

v(f,g) <= V_2 <= 57/160 - 247/972160 - 19/249984 - 15/802816.

These conclusions require no attainment or finite-prefix hypothesis and include all complete finite partitions, not only separated partitions.

## Exclusions and inherited limits

No equality classification, optimality, lower-bound witness, or proof or refutation of V_2 = 7/20 is asserted. This is a new numerical theorem, not a revision or promotion of an earlier candidate.

The E4 archival limitations in its unchanged interface are retained: historical computational correctness and isolated reconstructions are inherited rather than rerun; some older selected-plane separate archival manifests are unavailable, with embedded hashes and full reports retained. Its narrowed dependency closure excludes the older nonseparated mechanism-comparison limitation, and the missing balanced-transfer brief/author manifest does not affect this interface. Historical human attestations are not a new outside-family audit. Any substantive inherited-premise defect requires retraction and dependent-version review. No outside-audit status is asserted for the present package.

````

## Source 3: AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/PROMOTION_v1.md

Original path: `AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/PROMOTION_v1.md`

SHA256: `a4a50f6f49473966125388090f85b75d85e2fe1e453d3d0f0ac8cb0e0872fa1a`

Original bytes: 3371

````text
# UB004 v1 promotion record
2026-10-07 23:02 UTC. Status: promoted. Exact proof and contract have passed the full verification cadence. Root fully read proof, contract, brief, author manifest, every gate and input manifest, checked all dependencies against their promoted bindings, and rehashed every current packet/gate file. No changed bytes or checklist additions were found.

## Exact SHA256 bindings
Proof v1: 06d575908af99ddfebecd8a74bf9286955e023a8ae2bd08b58c2892adc216557
Contract v1: 549a7cadcf58f467dd97e4e24474fe7f0ff40aa5a9f4cb98cc8b8d97485df400
Brief v1: b096ffc1ecedf6c796ab09731ea78cc4ca59dbb4529ad6d133ed7ec3215ffa21
Author manifest v1: 93943649b0fbf15b082f49202a1ff78df14bdf17795faa5eeea9ac591ab6164c
Leakage v1 PASS: 8f1afcbe0f80d2f252fe3ef46480c291b6662ba5cca25e50603be25b6b0e775b
Hostile v1 PASS: 40a2c9874f89c5e93815d118d8a35e2c977c71a551bc2497c4c1b2ca8c2d47e9
Hostile manifest: 898fdcf51adc2607c509952b915938ceb492e22d715ef647317936f32815414e
Reconstruction v1: 725a6fcdffb366aef2ac5fc3326b84991bc7c58c843bf268ee70945ee11fc2fa
Reconstruction manifest: 3f1a5ca42016ee66ba0359cabc5e0c90a391e4dc58f46ddbbd047e876e99d6d5
Comparison v1 PASS: 6607ca550f2e870349589aa9077b13e6e94abc0fdeae4981bed68ef6f5351dc3
Comparison manifest: 2341f78cfa2f2500ada0595e4dd7c40475c04c9de1fd74a66b6005c87cad00ed
Current checklist r6: 4210b558e7c438a1414db321ad4ef7f1e0359836bff6a74e99cfa9a2d50b42dd, identical to hostile audit; no supplemental audit needed.

## Sole promoted dependencies
E4: 7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc (P0014).
PMT001: 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2 (P0031).
QJD001: 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd (P0033).
R3S001: 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d (P0027).
The exact adjacent premise copies match these statements. Their full dependency closures and inherited limitations remain in force. No unpromoted half-probability theorem or user background bound was assumed.

## Decision, equivalence and limits
The exact theorem is verifier-backed and recorded in PROVED P0035 as promoted UB004. It includes all complete-partition B4/B5/B6 conclusions and the full measurable infinite-game bound
V2 <= 57/160 - 247/972160 - 19/249984 - 15/802816.
The comparator explicitly maps the shared restriction/range identity and all scope bridges. Its reconstruction proves the same sufficient tail lower bound by a stronger elementary geometric estimate; the central quantized-loss and measurable-transfer mechanism is unchanged. This passes the user's equivalence amendment without altering either proof.
No mathematical execution, new E4 replay or outside-family/human audit ran. E4 archival qualifications are inherited. This remains strictly above7/20 and does not complete S0001. The hostile report's FAIL-as-target-completion correctly records this exclusion and is not a failure of the frozen auxiliary numerical contract.

For an outside referee, check first (1) the inherited E4 certificate/dependency closure and archival limitations; (2) the full measurable PMT001 bridge with actual shared class bits; (3) QJD001's integer range/deletion argument and rank4 inherited graph interfaces; (4) restriction normalization, endpoint reversal and exact losses here. These are risk-ordered requests, not claims of external review.

````

## Source 4: CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/E4_STATEMENT_v1.md

Original path: `CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/E4_STATEMENT_v1.md`

SHA256: `7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc`

Original bytes: 3407

````text
# E4-SOURCE v1 — exact admitted source interface

Status: promoted, inherited unchanged from FINAL-ASSEMBLY-001 v1, restricted here to its all-separated upper conclusion. This is an admission of an existing recorded promotion, not a new proof, fresh replay, fresh reconstruction or outside-family review.

Let J=(F_2^4 minus {0}) x F_2. For every partition pi of all thirty labelled tokens into nonempty classes, assume (a,0) and (a,1) lie in different classes for each nonzero a. Assign one independent uniform bit e_c to each actual class, shared by all occurrences of that class. Set L_(a,b)(x)=(a dot x+b mod2), interpreted as an integer bit. Then

A_4(pi) = E_e max_{x in F_2^4} sum_{(a,b) in J} L_(a,b)(x)e_{c_pi(a,b)} <= 171/16.

All sixteen rows, every class count from two through thirty, disconnected class graphs, repeated edges, all orientations and identifications are included. No equality classification, strategy realization, lower witness, game transfer or numerical improvement is part of this admitted interface.

Exact source proof: EVIDENCE/UPPER_BOUND_AUDIT/REPOSITORY/CANDIDATES/FINAL_ASSEMBLY_v1/CANDIDATE_PROOF_v1.md, SHA256 beba89e10579a1a1bf81417d1f64f22b24cfff5734f3710e43d06114fcc11c5f, Section7 first paragraph using Sections3–6.
Source contract SHA256 a92b32f97f1c24fdbf37b7312387a216572647f782e93d76a4be300eca200aaf.
Exact historical promotion: REPOSITORY/AUDITS/FINAL_ASSEMBLY_v1/PROMOTION_RECORD_v1.md beneath the same audit directory, SHA256 2dee15d5f93d9611e41e84f5d5bdc2fd424cf8d1a8ac0d9983b95dee9bb2d720.

Recorded effective full cadence: leakage7479a2e6cf4812aa6aa4fd91f9c777b15721504b133dc588524872779ac96fe5; hostile83db259a11e3f3a0fe91eec02b347596a04e3784faea92e3ccf67f289ff25c73; reconstruction14772e0f252f5db8a7e4622c3546376727f580d5d23bf3c02d01c5db3c0a4c7e; comparison9c515e371b3278076ed7d2b24ce0e981694f40647eab91774643e23d500d59f9. Exact full records and input manifests are under CADENCE_SOURCE/AUDITS/FINAL_ASSEMBLY_v1.

Admission review: SOURCE_ADMISSION_REVIEW_v1.md SHA256 4cca6e740bff238fb65ecb3d3d92b88b8cdcffe111fd69c33f36ff0d771499ab. It records the current r6 applicability review, full read/exposure manifest, all32 final bindings, all80 lower audit bindings and30 proof/contract hashes. Prior source retrieval and cadence evidence: SOURCE_AUDIT_v1.md and CADENCE_IMPORT_AUDIT_v1.md, with their exact manifests.

Dependencies inherited from the same source proof: D-CATALOG, D-SEEDS, D-LOW, D-COMP and D-SHARP, plus D-LOW's six graph premises. No D-NONSEP, D-ATTAIN or D-MATRIX is used for this interface. The exact effective source versions and historical promotions are recorded in the admission review and IMPORT_READINESS_v1.json.

Limitations retained: historical computational correctness and isolated reconstructions are inherited, not rerun here; some older selected-plane separate archival manifests are unavailable, with embedded hashes and full reports retained. The older nonseparated mechanism-comparison limitation is excluded by the narrowed dependency closure. Missing balanced-transfer brief/author manifest likewise does not affect this interface. Historical human attestations are provenance, not a new current outside-family audit. No source bytes are changed. Any substantive defect in this inherited premise requires retraction and dependent-version review; no new proof receives a status beyond its own completed cadence.

````

## Source 5: CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/PMT001_STATEMENT_v1.md

Original path: `CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/PMT001_STATEMENT_v1.md`

SHA256: `0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2`

Original bytes: 4579

````text
# Parameterized multiscale transfer: theorem contract v1

2026-10-07. Candidate theorem only; no promotion, wave credit, or exact-target resolution is asserted.

## Definitions

For every integer d>=1 put V_d=F_2^d with its usual dot product, V_d*=V_d\{0}, q_d=2^d-1, and J_d=V_d* times F_2. A complete partition pi partitions all 2q_d tokens (a,b) into nonempty actual classes, without restrictions on class sizes or token identifications. In particular (a,0) and (a,1) may lie in the same class. Each distinct actual class C receives one independent uniform bit E_C in {0,1}; every occurrence of that class uses that same bit. For all x in V_d, including zero, define

T_pi(x,E)=sum_{a in V_d*} E_[a,a dot x]_pi,
A_d(pi)=E[max_{x in V_d}T_pi(x,E)],
B_d=sup_{complete partitions pi of J_d} A_d(pi)/(2q_d).

The notation [a,b]_pi denotes the actual class of (a,b). A partition is separated when [a,0]_pi != [a,1]_pi for every label a. Identifications between different labels remain unrestricted.

Let S={-1,1}^N have its product sigma-algebra and fair product measure, with N={1,2,...}. Let X,Y be independent samples. Define

v(f,g)=P[X_{f(Y)}=Y_{g(X)}=1],
V_2=sup_{deterministic measurable f,g:S->N}v(f,g),

where N is discrete. Strategies may depend on all coordinates and have unbounded ranges. No supremum is assumed attained.

For an integer r>=2 and p in [0,1], L(r,p) means the following universal graph hypothesis. Take any finite undirected loopless multigraph with exactly 2^r-1 edge occurrences, bijectively labelled by F_2^r\{0}, allowing parallel edges, disconnected components, and isolated vertices. Assign independent uniform bits to its distinct actual vertices. A label is active precisely when its edge has unequal endpoint bits. The probability that there exists an odd-cardinality subset of active labels with vector sum zero in F_2^r is at least p. No edge-activation independence is assumed. L(r,p) is an explicit hypothesis, not a claimed numerical probability theorem.

## Conclusions

For every d>=1 and every complete partition pi of J_d, there exists a separated partition rho of the same token set with A_d(pi)<=A_d(rho). Therefore

B_d=sup_{separated rho} A_d(rho)/(2q_d).

For every d>=1 and every measurable strategy pair in the stated infinite game,

v(f,g)<=V_2<=B_d.

For every integer r>=2 and every real p in [0,1] satisfying L(r,p), and every integer d>=max(r,2),

B_d<=B_(d-1)-p/[4(2^r-1)(2^(d-1)-1)^(3/2)].

For every such r,p, every integer s>=r, and every real M satisfying the exact all-partition base bound B_s<=M, for all integers d>=s,

B_d<=M-p/[4(2^r-1)] sum_{n=s}^{d-1}(2^n-1)^(-3/2).

The sum is zero for d=s. Moreover the series below converges and the full measurable infinite game satisfies

V_2<=M-p/[4(2^r-1)] sum_{n=s}^{infinity}(2^n-1)^(-3/2).

The statements include p=0 and r=2. L(2,p) can hold only for p=0. No positive local-probability hypothesis or numerical base bound is asserted here. No equality classification, lower-bound witness, optimality, or proof or refutation of V_2=7/20 is asserted.

## Mathematical interfaces permitted as premises

Only the following two general inequalities are imported. Everything in the conclusions beyond them must be established within the proof.

Weighted range inequality: For every integer d>=2, let V=F_2^d, let A be any subset of V\{0}, including the empty subset, and let (c_a)_{a in A} be arbitrary real coefficients, allowing zero. Put F(x)=sum_{a in A}c_a(-1)^(a dot x). For every distinct linear hyperplane H of V put F_H(x)=sum_{a in A intersect H}c_a(-1)^(a dot x). For any real function G on V let range(G)=max_{x in V}G(x)-min_{x in V}G(x). Every range is taken over all of V, including for F_H, and empty sums are zero. Then

sum_H range(F_H)-(2^(d-1)-1)range(F)
>=2 sqrt(min_{t in V\{0}} sum_{a in A, a dot t=0}c_a^2).

This includes identically zero F and imposes no graph or probability hypothesis.

Arbitrary-law subspace inequality: For integers d>=r>=2, let V=F_2^d and V*=V\{0}. Let A be a random subset of V* on any probability space, with each event {a in A} measurable. For p in [0,1], suppose every r-dimensional linear subspace U of V satisfies

P(there exists B subset of A intersect U with |B| odd and sum_{b in B} b=0)>=p.

For t!=0 put t-perp={a in V:a dot t=0}, and define tau(A)=min_{t in V*}|A intersect t-perp|. Then

E tau(A)>=p(2^d-1)/(2^r-1).

There is no additional independence, uniformity, finite-probability-space, graph, coefficient-sign, or common-subset hypothesis. This interface asserts only its displayed auxiliary inequality.

````

## Source 6: CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/QJD001_STATEMENT_v1.md

Original path: `CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/QJD001_STATEMENT_v1.md`

SHA256: `7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd`

Original bytes: 2341

````text
# Quantized joint range defect: theorem contract v1

Let d >= 4 be an integer, V = F_2^d with its standard dot product, V* = V minus {0}, q = 2^d - 1, and k = 2^(d-1) - 1. Let G be any finite loopless multigraph with vertex set B and exactly q distinguishable edge objects E. Parallel edges, isolated vertices, and disconnected components are allowed. Fix a bijection ell: E -> V* and an arbitrary fixed orientation (u_e,v_e) of each edge, with u_e != v_e.

Assign independent uniform bits epsilon_b in {0,1} to all vertices b in B. Interpret these bits as ordinary integers when defining, for a=ell(e),

    c_a(epsilon) = (epsilon_{u_e} - epsilon_{v_e})/2,
    chi_a(x) = (-1)^(a dot x),                         x in V,
    F_epsilon(x) = sum_{a in V*} c_a(epsilon) chi_a(x).

The vertex incidence row is

    f_b(x) = (1/2) [sum_{e: u_e=b} chi_{ell(e)}(x)
                         - sum_{e: v_e=b} chi_{ell(e)}(x)],

so that F_epsilon = sum_b epsilon_b f_b. An evaluation row means an index x in V. All sums count edge objects individually and empty sums are zero.

Let H range over all distinct codimension-one linear subspaces of V. Define

    F_{epsilon,H}(x) = sum_{a in H minus {0}} c_a(epsilon) chi_a(x),
    range(G) = max_{x in V} G(x) - min_{x in V} G(x),
    R(epsilon) = sum_H range(F_{epsilon,H}) - k range(F_epsilon),
    A(epsilon) = {ell(e): epsilon_{u_e} != epsilon_{v_e}},
    t-perp = {a in V: a dot t = 0},                    t in V*,
    tau(epsilon) = min_{t in V*} |A(epsilon) intersect t-perp|.

All ranges, including those of F_{epsilon,H}, are over the full set V. For every integer m >= 2 define

    alpha_m = min_{integers j with 2 <= j <= m}
                  (ceil(sqrt(j)) - 1)/(j - 1),

where sqrt is the nonnegative real square root and ceil is the least integer greater than or equal to its argument. Let 1_{tau>0} denote the indicator of the event tau>0.

Then for every bit assignment,

    R(epsilon) >= ceil(sqrt(tau(epsilon)))
        >= alpha_k tau(epsilon) + (1-alpha_k) 1_{tau(epsilon)>0}.

Moreover, for expectation with respect to the original independent fair vertex bits,

    E[R] >= alpha_k (3(2^d - 1)/112) + (1-alpha_k)(3/8).

The exact values alpha_7=1/3, alpha_15=3/14, and alpha_31=1/6 hold. In particular,

    d=4: E[R] >= 43/112,
    d=5: E[R] >= 741/1568,
    d=6: E[R] >= 19/32.

````

## Source 7: CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/R3S001_STATEMENT_v1.md

Original path: `CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/R3S001_STATEMENT_v1.md`

SHA256: `5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d`

Original bytes: 999

````text
# Frozen theorem contract v1

Let G be any finite loopless undirected graph with exactly seven distinguishable edge occurrences, allowing parallel edges, disconnected components, and isolated vertices. Bijectionally label its edges by L=F_2^3 \ {0}. Give every vertex an independent fair bit. Let A be the set of labels whose edge endpoints have different bits. Let O be the event that A contains an odd-cardinality subset with vector sum zero. For the usual dot product over F_2, define

tau(A)=min_(t in F_2^3 \ {0}) |{a in A : t dot a=0}|.

The claimed conclusions are

P(O) >= 3/16 and E[tau(A)] >= 3/16.

Both constants are sharp simultaneously: there exists a graph and a label bijection within this same model for which P(O)=E[tau(A)]=3/16.

These conclusions concern exactly the joint law induced by the independent vertex bits, with no independence assumption on different edges. No classification of all equality cases, minimum number of vertices, or infinite-game conclusion is asserted.

````

## Source 8: CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/PROOF_v1.md

Original path: `CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/PROOF_v1.md`

SHA256: `8786164e33d6eb0cceb4ec8ffbec10b5db58f74e0146d7b12f308a3b4e7f0f6d`

Original bytes: 15530

````text
# Parameterized multiscale transfer: complete proof v1

2026-10-07. Frozen candidate only. No promotion, audit credit, wave credit, numerical local-probability claim, or resolution of the exact game value is asserted.

## 1. Objects and theorem

For an integer d>=1, let V_d=F_2^d with its standard nondegenerate dot product, V_d*=V_d\{0}, q_d=2^d-1, and J_d=V_d* times F_2. A complete partition pi partitions every one of the 2q_d labelled tokens (a,b) into nonempty actual classes. Identifications, including between the two tokens of one label, are unrestricted. On each distinct actual class C put one independent uniform bit E_C in {0,1}. Repeated occurrences of C use the same bit. Write [a,b]_pi for the class of (a,b), and define

T_pi(x,E)=sum_{a in V_d*} E_[a,a dot x]_pi,
A_d(pi)=E[max_{x in V_d} T_pi(x,E)],
B_d=sup_{complete partitions pi of J_d} A_d(pi)/(2q_d).

Every maximum includes every row x, including zero. A partition is separated if [a,0]_pi differs from [a,1]_pi for every a. This does not prohibit any identifications between different labels. All quantities are bounded: 0<=T_pi<=q_d, so 0<=B_d<=1/2. Although the set of partitions is finite, no attainment argument will be used.

Let S={-1,1}^N with its product sigma-algebra and fair product probability measure, where N={1,2,...}. Let X,Y be independent samples from this law. For deterministic measurable f,g:S->N, with N discrete, define

v(f,g)=P[X_{f(Y)}=Y_{g(X)}=1],
V_2=sup_{all such f,g} v(f,g).

No finite-prefix dependence, bounded output range, or attainment is assumed.

For an integer r>=2 and p in [0,1], define hypothesis L(r,p) as follows. For every finite undirected loopless multigraph whose 2^r-1 edge occurrences are bijectively labelled by F_2^r\{0}, put independent uniform bits on its actual vertices. Declare a label active exactly when the bits at its two endpoints differ. Then, with probability at least p, there exists an odd-cardinality subset of active labels whose vector sum is zero. Parallel edges, disconnected graphs, and isolated vertices are allowed. Edges are occurrences even when they have the same two endpoints. The hypothesis concerns actual vertex bits and does not assert independence of edge activations.

We prove these conclusions:

1. Every complete partition is dominated in A_d by a separated partition, for every d>=1. In particular the supremum defining B_d is unchanged on restricting to separated partitions.
2. V_2<=B_d for every d>=1.
3. Under L(r,p), for every integer d>=max(r,2),

B_d<=B_(d-1)-p/[4(2^r-1)(2^(d-1)-1)^(3/2)].

4. If additionally s>=r is an integer and B_s<=M for a real number M, then for every integer d>=s,

B_d<=M-p/[4(2^r-1)] sum_{n=s}^{d-1}(2^n-1)^(-3/2),
V_2<=M-p/[4(2^r-1)] sum_{n=s}^{infinity}(2^n-1)^(-3/2).

The finite sum is zero when d=s. The base inequality is a hypothesis, not a newly asserted numerical estimate. The infinite sum converges. These statements do not assert any specific positive p satisfies L(r,p).

The only imported mathematical interfaces are the weighted range inequality and the arbitrary-law subspace inequality, stated explicitly where used below and supplied separately as unchanged statements. Every other bridge is proved here.

## 2. Domination by separated partitions

Suppose the tokens (a,0),(a,1) have the same class C in a complete partition. Remove just these two tokens from C, discard C if it becomes empty, and give each token its own fresh singleton class. Every other identification is preserved. Sample all old class bits, keeping E_C as an auxiliary even if its class disappears. Let S_0(x) be the contribution of all labels other than a using those old bits. The old maximum is E_C+max_x S_0(x), even if E_C is also used by other labels in S_0.

Let U_0,U_1 be independent fair bits independent of all old bits, for the fresh singleton classes. For every fixed old-bit assignment and every row x,

E_U[max_z(S_0(z)+U_(a dot z))]>=S_0(x)+1/2.

Taking the maximum of the right side over x, and then expectation over the old bits, shows that the new expected maximum is at least E[max_x S_0(x)]+1/2. This is exactly the old expected maximum because E E_C=1/2. No independence between E_C and S_0 is required. The operation repairs this same-label identification and creates no others. Repeating for at most q_d labels proves the claimed domination. Since separated partitions are also complete partitions, both suprema agree.

## 3. Restriction and incidence facts

Fix d>=2. Write V=V_d, q=2^d-1 and k=2^(d-1)-1, so k>0. There are exactly q distinct linear hyperplanes H of V. Indeed every such H is the kernel of a nonzero functional by extending a basis of H; the nondegenerate dot product identifies functionals with vectors t. Over F_2 two nonzero functionals with the same kernel coincide: each is zero on that kernel and one on its complement. Thus H=t-perp is indexed once by t!=0. Each hyperplane has k nonzero vectors. A fixed a!=0 belongs to k hyperplanes because the equation a dot t=0 has 2^(d-1) solutions t, one of which is zero.

Restrict a partition pi to the tokens (H\{0}) times F_2 by intersecting its classes with this set and discarding empty intersections. Each old class has a single intersection, so no actual bit is split; distinct surviving classes inherit independent fair bits. If pi was separated, so is this restriction.

Choose a basis h_1,...,h_(d-1) for H and write a=sum_i alpha_i h_i. Then a dot x=sum_i alpha_i(h_i dot x). The map x -> (h_1 dot x,...,h_(d-1) dot x) from V to F_2^(d-1) is surjective. To prove this, prescribe arbitrary values on the h_i, extend them to a linear functional on a basis of V, and represent that functional by dot product with a vector x. Hence ambient rows repeat but omit none of the rows for a dimension-(d-1) partition after this relabelling. Denoting the expected maximum restricted score by A_H, we have

A_H<=2k B_(d-1).

This bound requires no common maximizing partition and no attainment of B_(d-1).

## 4. From the local graph hypothesis to a deletion expectation

Assume L(r,p), with d>=r>=2, and fix a separated partition pi. Regard its actual classes as vertices and its label a as an edge occurrence from [a,0]_pi to [a,1]_pi. This is a loopless graph, possibly with parallel edges. Let

A={a in V*: E_[a,0]_pi != E_[a,1]_pi},
tau(A)=min_{t in V*}|A intersect t-perp|.

This is a random subset on a finite bit probability space; all its membership events are measurable. For any r-dimensional subspace U of V, retain only the edge occurrences labelled by U\{0}, and any actual vertices they use. Bits at those retained actual vertices are still independent fair bits. A linear isomorphism F_2^r -> U bijectively transfers the labels, preserving cardinalities and zero sums. Applying L(r,p) gives

P(there exists B subset of A intersect U with |B| odd and sum_{b in B} b=0)>=p.

This holds separately for every U; no common choice of B or independence between subspaces is required.

The imported arbitrary-law subspace inequality states: for integers d>=r>=2, any measurable random subset A of F_2^d\{0} on any probability space, and p in [0,1], these probability inequalities for every r-dimensional U imply

E[min_{t!=0}|A intersect t-perp|]>=p(2^d-1)/(2^r-1).

All of its hypotheses have just been checked. Thus, with m=2^r-1,

E tau(A)>=p q/m.

Since a hyperplane has k nonzero labels, 0<=tau(A)<=k for every outcome. This elementary upper bound will also be used.

## 5. Weighted ranges, expected maxima, and the coefficient

For this separated partition set

C(E)=sum_{a in V*}(E_[a,0]+E_[a,1])/2,
c_a=(E_[a,0]-E_[a,1])/2,
F(x)=sum_{a in V*} c_a(-1)^(a dot x).

Checking the two values of a dot x proves the pointwise identity T_pi(x,E)=C(E)+F(x). The support of c is exactly A, and c_a^2=1/4 for a in A. For each hyperplane H let F_H retain precisely the terms with frequencies in H. For a real function G on V, let range(G)=max_{x in V}G(x)-min_{x in V}G(x), with both extrema over all ambient rows. Define

R=sum_H range(F_H)-k range(F).

The imported weighted range inequality states: for any d>=2, any A subset of V\{0}, and arbitrary real coefficients c_a, including zero coefficients, the above full-ambient-row functions satisfy

sum_H range(F_H)-(2^(d-1)-1)range(F)
>=2 sqrt(min_{t!=0} sum_{a in A intersect t-perp}c_a^2).

It includes A empty and identically zero functions. Applying it to each bit outcome yields R>=sqrt(tau(A)). Since 0<=tau<=k and k>0, sqrt(tau)>=tau/sqrt(k): for tau>0 this is equivalent to sqrt(tau)<=sqrt(k), and for tau=0 it is equality. Consequently

E R>=p q/[m sqrt(k)].

The simultaneous complementation of all actual class bits preserves their joint law, negates every c_a, and hence negates F and every F_H. Therefore E[min F]=-E[max F] and E[range(F)]=2E[max F]. All expectations exist because there are finitely many bounded summands. Each class bit has mean 1/2 regardless of its reuse, so E C=q/2. This proves

A_d(pi)=q/2+(E range(F))/2.

The same reasoning on a hyperplane restriction gives

A_H=k/2+(E range(F_H))/2.

Subtracting k times the first identity from the sum of the q restriction identities cancels the constants and gives exactly

sum_H A_H-k A_d(pi)=(E R)/2.

Using Section 3 and the defect estimate,

k A_d(pi)<=q(2k B_(d-1))-p q/[2m sqrt(k)].

Division by 2qk, which is positive, yields

A_d(pi)/(2q)<=B_(d-1)-p/[4m k^(3/2)].

This holds uniformly over all separated pi. Taking their supremum and using Section 2 proves the claimed recurrence. In particular the four in the denominator results from halving the range defect and then normalizing by 2q; there is no additional lost factor. The assumptions needed here are exactly d>=r and d>=2, equivalently d>=max(r,2).

## 6. Exact transfer to the full measurable infinite game

Fix any d>=1 and any deterministic measurable f,g:S->N. Write V=V_d and q=2^d-1. On an auxiliary product space choose independent uniform V-valued vectors Z_1,Z_2,..., independently of an infinite fair-sign sequence Y. For each of the finitely many tokens (a,b) in J_d define an entire infinite sequence and an index by

X_i^(a,b)=(-1)^(a dot Z_i+b), i in N,
J_(a,b)=g(X^(a,b)).

For a!=0 the functional a dot Z_i is fair: toggling a coordinate where a has entry one interchanges its two values. Independence of Z_i across i makes the signs independent across coordinates for each fixed token. Thus X^(a,b) has the fair product law; equality of its finite cylinder probabilities identifies this law on the product sigma-algebra. Each such sequence is independent of Y. No independence among token sequences is asserted or needed.

For fixed Z, equality among the natural numbers J_(a,b) defines a complete partition pi(Z) of J_d. Its actual classes correspond to distinct used indices, which need not be bounded uniformly in Z. Conditional on this fixed Z, the bits (1+Y_j)/2 at those distinct indices are independent fair bits. This is exactly the actual-class bit law in the definition of A_d, preserving all coincidences and same-label identifications.

For each Z,Y put i=f(Y) and x=Z_i. Since X_i^(a,b)=1 exactly when b=a dot x, the following pointwise identity and inequality hold:

sum_{a!=0,b in F_2} 1{X_(f(Y))^(a,b)=1}1{Y_(J_(a,b))=1}
=sum_{a!=0}(1+Y_(J_(a,a dot x)))/2
<=max_{z in V} sum_{a!=0}(1+Y_(J_(a,a dot z)))/2.

The selected row may depend on Y, but is included in the pointwise full-row maximum. For fixed Z the expectation of the right side over Y is A_d(pi(Z))<=2q B_d. Integrating over Z preserves this bound. Each of the 2q left-hand summands has expectation v(f,g), by its token sequence's fair product law and independence of Y. It follows that 2q v(f,g)<=2q B_d and hence v(f,g)<=B_d.

Here all compositions and integrations are legitimate for arbitrary measurable strategies. Coordinatewise measurability gives measurable maps Z->X^(a,b) into S. Composing with g gives measurable N-valued J_(a,b). Equality tests on the finite collection of such indices make pi(Z) a measurable finite-state map. Evaluation at a random natural-number index is measurable: events about the selected sign are countable unions over the selected index of coordinate events intersected with index events. A maximum over V is a finite maximum of measurable functions. The integrands are bounded, permitting iterated integration on this product probability space. No conditional law on a null singleton is needed: the preceding fixed-Z expectation is the integral of a measurable section in Y.

Because f,g were arbitrary, taking the supremum over all such pairs proves V_2<=B_d. This proof applies for every d>=1 independently of L(r,p). It neither approximates strategies nor exchanges a supremum with a limit, and it never assumes that V_2 or B_d is attained.

## 7. Telescoping and the convergent infinite bound

Suppose L(r,p) and B_s<=M, where s>=r>=2 are integers and M is real. For d=s the asserted finite inequality is just the base assumption. For d>s apply the recurrence at j=s+1,...,d and add the inequalities. Intermediate B_j cancel, giving

B_d<=B_s-p/[4(2^r-1)] sum_{j=s+1}^d (2^(j-1)-1)^(-3/2)
<=M-p/[4(2^r-1)] sum_{n=s}^{d-1}(2^n-1)^(-3/2).

All recurrence dimensions satisfy its hypotheses. The recurrence at d=r is valid in its own right and bounds B_r using B_(r-1); the base-at-s corollary does not need to use that endpoint.

For every n>=1, 2^n-1>=2^(n-1) and sqrt(2^n-1)>=1, so

0<(2^n-1)^(-3/2)<=2^(1-n).

The geometric series on the right converges, establishing convergence of the claimed tail. Put c=p/[4(2^r-1)]>=0 and S_s=sum_{n=s}^infinity(2^n-1)^(-3/2). For every finite d>=s, Section 6 and the finite bound give V_2<=M-c sum_{n=s}^{d-1}(2^n-1)^(-3/2). These right-hand sides converge to M-c S_s. If V_2 exceeded that limit, convergence would place a sufficiently late finite right-hand side strictly below V_2, a contradiction. This proves the infinite-game bound, without any optimizer or limit strategy.

## 8. Boundary checks and logical scope

At p=0, the local hypothesis is automatic and the same argument gives B_d<=B_(d-1) for every d>=r>=2. In particular choosing r=2 gives unconditional monotonicity for all d>=2. The tail multiplier is zero, so the infinite conclusion is simply V_2<=M; no division by p was used.

At r=2, the three nonzero vectors of F_2^2 have only one odd-cardinality zero-sum subset: all three. A singleton cannot sum to zero, and there are only three labels. Consider a triangle on three distinct actual vertices with its edges bijectively labelled by those vectors. It is impossible for a binary vertex assignment to cut all three edges: after crossing three edges the bit would be its opposite. Thus the event has probability zero. Consequently L(2,p) implies p=0. The theorem includes r=2 correctly, and its positive-p implications at r=2 are vacuous rather than asserted probability improvements.

At d=2 the quantity k is one, so all divisions and square roots above are defined and restriction leads to the defined B_1. The transfer and separation assertions also hold at d=1, where no recurrence is claimed. At d=s the finite sum is empty. Values p=1 and any other p in [0,1] are covered only when the stated universal graph hypothesis holds; the proof makes no unsupported existence assertion for them. A real M enters solely through the exact all-partition inequality B_s<=M. The theorem provides a reusable conditional upper-bound transfer, not a new numerical probability estimate, an equality classification, a lower-bound witness, or a determination of V_2.

````

## Source 9: CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/CONTRACT_v1.md

Original path: `CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/CONTRACT_v1.md`

SHA256: `0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2`

Original bytes: 4579

````text
# Parameterized multiscale transfer: theorem contract v1

2026-10-07. Candidate theorem only; no promotion, wave credit, or exact-target resolution is asserted.

## Definitions

For every integer d>=1 put V_d=F_2^d with its usual dot product, V_d*=V_d\{0}, q_d=2^d-1, and J_d=V_d* times F_2. A complete partition pi partitions all 2q_d tokens (a,b) into nonempty actual classes, without restrictions on class sizes or token identifications. In particular (a,0) and (a,1) may lie in the same class. Each distinct actual class C receives one independent uniform bit E_C in {0,1}; every occurrence of that class uses that same bit. For all x in V_d, including zero, define

T_pi(x,E)=sum_{a in V_d*} E_[a,a dot x]_pi,
A_d(pi)=E[max_{x in V_d}T_pi(x,E)],
B_d=sup_{complete partitions pi of J_d} A_d(pi)/(2q_d).

The notation [a,b]_pi denotes the actual class of (a,b). A partition is separated when [a,0]_pi != [a,1]_pi for every label a. Identifications between different labels remain unrestricted.

Let S={-1,1}^N have its product sigma-algebra and fair product measure, with N={1,2,...}. Let X,Y be independent samples. Define

v(f,g)=P[X_{f(Y)}=Y_{g(X)}=1],
V_2=sup_{deterministic measurable f,g:S->N}v(f,g),

where N is discrete. Strategies may depend on all coordinates and have unbounded ranges. No supremum is assumed attained.

For an integer r>=2 and p in [0,1], L(r,p) means the following universal graph hypothesis. Take any finite undirected loopless multigraph with exactly 2^r-1 edge occurrences, bijectively labelled by F_2^r\{0}, allowing parallel edges, disconnected components, and isolated vertices. Assign independent uniform bits to its distinct actual vertices. A label is active precisely when its edge has unequal endpoint bits. The probability that there exists an odd-cardinality subset of active labels with vector sum zero in F_2^r is at least p. No edge-activation independence is assumed. L(r,p) is an explicit hypothesis, not a claimed numerical probability theorem.

## Conclusions

For every d>=1 and every complete partition pi of J_d, there exists a separated partition rho of the same token set with A_d(pi)<=A_d(rho). Therefore

B_d=sup_{separated rho} A_d(rho)/(2q_d).

For every d>=1 and every measurable strategy pair in the stated infinite game,

v(f,g)<=V_2<=B_d.

For every integer r>=2 and every real p in [0,1] satisfying L(r,p), and every integer d>=max(r,2),

B_d<=B_(d-1)-p/[4(2^r-1)(2^(d-1)-1)^(3/2)].

For every such r,p, every integer s>=r, and every real M satisfying the exact all-partition base bound B_s<=M, for all integers d>=s,

B_d<=M-p/[4(2^r-1)] sum_{n=s}^{d-1}(2^n-1)^(-3/2).

The sum is zero for d=s. Moreover the series below converges and the full measurable infinite game satisfies

V_2<=M-p/[4(2^r-1)] sum_{n=s}^{infinity}(2^n-1)^(-3/2).

The statements include p=0 and r=2. L(2,p) can hold only for p=0. No positive local-probability hypothesis or numerical base bound is asserted here. No equality classification, lower-bound witness, optimality, or proof or refutation of V_2=7/20 is asserted.

## Mathematical interfaces permitted as premises

Only the following two general inequalities are imported. Everything in the conclusions beyond them must be established within the proof.

Weighted range inequality: For every integer d>=2, let V=F_2^d, let A be any subset of V\{0}, including the empty subset, and let (c_a)_{a in A} be arbitrary real coefficients, allowing zero. Put F(x)=sum_{a in A}c_a(-1)^(a dot x). For every distinct linear hyperplane H of V put F_H(x)=sum_{a in A intersect H}c_a(-1)^(a dot x). For any real function G on V let range(G)=max_{x in V}G(x)-min_{x in V}G(x). Every range is taken over all of V, including for F_H, and empty sums are zero. Then

sum_H range(F_H)-(2^(d-1)-1)range(F)
>=2 sqrt(min_{t in V\{0}} sum_{a in A, a dot t=0}c_a^2).

This includes identically zero F and imposes no graph or probability hypothesis.

Arbitrary-law subspace inequality: For integers d>=r>=2, let V=F_2^d and V*=V\{0}. Let A be a random subset of V* on any probability space, with each event {a in A} measurable. For p in [0,1], suppose every r-dimensional linear subspace U of V satisfies

P(there exists B subset of A intersect U with |B| odd and sum_{b in B} b=0)>=p.

For t!=0 put t-perp={a in V:a dot t=0}, and define tau(A)=min_{t in V*}|A intersect t-perp|. Then

E tau(A)>=p(2^d-1)/(2^r-1).

There is no additional independence, uniformity, finite-probability-space, graph, coefficient-sign, or common-subset hypothesis. This interface asserts only its displayed auxiliary inequality.

````

## Source 10: CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/PROMOTED_STATEMENT_v1.md

Original path: `CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/PROMOTED_STATEMENT_v1.md`

SHA256: `0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2`

Original bytes: 4579

````text
# Parameterized multiscale transfer: theorem contract v1

2026-10-07. Candidate theorem only; no promotion, wave credit, or exact-target resolution is asserted.

## Definitions

For every integer d>=1 put V_d=F_2^d with its usual dot product, V_d*=V_d\{0}, q_d=2^d-1, and J_d=V_d* times F_2. A complete partition pi partitions all 2q_d tokens (a,b) into nonempty actual classes, without restrictions on class sizes or token identifications. In particular (a,0) and (a,1) may lie in the same class. Each distinct actual class C receives one independent uniform bit E_C in {0,1}; every occurrence of that class uses that same bit. For all x in V_d, including zero, define

T_pi(x,E)=sum_{a in V_d*} E_[a,a dot x]_pi,
A_d(pi)=E[max_{x in V_d}T_pi(x,E)],
B_d=sup_{complete partitions pi of J_d} A_d(pi)/(2q_d).

The notation [a,b]_pi denotes the actual class of (a,b). A partition is separated when [a,0]_pi != [a,1]_pi for every label a. Identifications between different labels remain unrestricted.

Let S={-1,1}^N have its product sigma-algebra and fair product measure, with N={1,2,...}. Let X,Y be independent samples. Define

v(f,g)=P[X_{f(Y)}=Y_{g(X)}=1],
V_2=sup_{deterministic measurable f,g:S->N}v(f,g),

where N is discrete. Strategies may depend on all coordinates and have unbounded ranges. No supremum is assumed attained.

For an integer r>=2 and p in [0,1], L(r,p) means the following universal graph hypothesis. Take any finite undirected loopless multigraph with exactly 2^r-1 edge occurrences, bijectively labelled by F_2^r\{0}, allowing parallel edges, disconnected components, and isolated vertices. Assign independent uniform bits to its distinct actual vertices. A label is active precisely when its edge has unequal endpoint bits. The probability that there exists an odd-cardinality subset of active labels with vector sum zero in F_2^r is at least p. No edge-activation independence is assumed. L(r,p) is an explicit hypothesis, not a claimed numerical probability theorem.

## Conclusions

For every d>=1 and every complete partition pi of J_d, there exists a separated partition rho of the same token set with A_d(pi)<=A_d(rho). Therefore

B_d=sup_{separated rho} A_d(rho)/(2q_d).

For every d>=1 and every measurable strategy pair in the stated infinite game,

v(f,g)<=V_2<=B_d.

For every integer r>=2 and every real p in [0,1] satisfying L(r,p), and every integer d>=max(r,2),

B_d<=B_(d-1)-p/[4(2^r-1)(2^(d-1)-1)^(3/2)].

For every such r,p, every integer s>=r, and every real M satisfying the exact all-partition base bound B_s<=M, for all integers d>=s,

B_d<=M-p/[4(2^r-1)] sum_{n=s}^{d-1}(2^n-1)^(-3/2).

The sum is zero for d=s. Moreover the series below converges and the full measurable infinite game satisfies

V_2<=M-p/[4(2^r-1)] sum_{n=s}^{infinity}(2^n-1)^(-3/2).

The statements include p=0 and r=2. L(2,p) can hold only for p=0. No positive local-probability hypothesis or numerical base bound is asserted here. No equality classification, lower-bound witness, optimality, or proof or refutation of V_2=7/20 is asserted.

## Mathematical interfaces permitted as premises

Only the following two general inequalities are imported. Everything in the conclusions beyond them must be established within the proof.

Weighted range inequality: For every integer d>=2, let V=F_2^d, let A be any subset of V\{0}, including the empty subset, and let (c_a)_{a in A} be arbitrary real coefficients, allowing zero. Put F(x)=sum_{a in A}c_a(-1)^(a dot x). For every distinct linear hyperplane H of V put F_H(x)=sum_{a in A intersect H}c_a(-1)^(a dot x). For any real function G on V let range(G)=max_{x in V}G(x)-min_{x in V}G(x). Every range is taken over all of V, including for F_H, and empty sums are zero. Then

sum_H range(F_H)-(2^(d-1)-1)range(F)
>=2 sqrt(min_{t in V\{0}} sum_{a in A, a dot t=0}c_a^2).

This includes identically zero F and imposes no graph or probability hypothesis.

Arbitrary-law subspace inequality: For integers d>=r>=2, let V=F_2^d and V*=V\{0}. Let A be a random subset of V* on any probability space, with each event {a in A} measurable. For p in [0,1], suppose every r-dimensional linear subspace U of V satisfies

P(there exists B subset of A intersect U with |B| odd and sum_{b in B} b=0)>=p.

For t!=0 put t-perp={a in V:a dot t=0}, and define tau(A)=min_{t in V*}|A intersect t-perp|. Then

E tau(A)>=p(2^d-1)/(2^r-1).

There is no additional independence, uniformity, finite-probability-space, graph, coefficient-sign, or common-subset hypothesis. This interface asserts only its displayed auxiliary inequality.

````

## Source 11: CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/PROOF_v1.md

Original path: `CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/PROOF_v1.md`

SHA256: `5e4c9632b409b136bdd2c646cd00d47545e005ac52e10a8dda05a4703a1c31fe`

Original bytes: 14716

````text
# Quantized joint range defect: complete candidate proof v1

Status: candidate only, 2026-10-07. This document claims neither verification nor promotion. The theorem is auxiliary and makes no assertion about a game value or an all-low branch.

## 1. Authorized premises and conventions

The only imported mathematical results are the exact four statement copies in DEPENDENCIES:

- WEIGHTED_RANGE_AMPLIFICATION_PROMOTED_STATEMENT_v1.md (WRA).
- SUBSPACE_DELETION_AVERAGING_PROMOTED_STATEMENT_v1.md (SDA).
- RANK_THREE_SHARP_DELETION_PROMOTED_STATEMENT_v1.md (R3).
- RANK_FOUR_SOURCE_COMBINATION_PROMOTED_STATEMENT_v1.md (R4).

These are used as explicitly authorized premises, including R4 despite the historical candidate-status language preserved in its exact copy. No further dependencies named inside those statements are imported or inspected. The root candidate note is source guidance, not a premise. STATEMENT.md supplies campaign scope, not a mathematical estimate used below.

Fix an integer d >= 4, write V = F_2^d and V* = V minus {0}, and set q = 2^d - 1 and k = 2^(d-1) - 1. All vector sums and dot products are over F_2. A graph here has a finite vertex set B and q distinguishable edge objects E, each joining two distinct vertices. Parallel edges, isolated vertices, and disconnected components are allowed. Fix a bijection ell: E -> V*. Give each edge a fixed orientation (u_e,v_e); orientations are arbitrary and are chosen independently of the random bits in the sense that they are deterministic model data.

The probability space is {0,1}^B with its uniform product law. Its coordinate bits epsilon_b, b in B, are independent and fair. Bits are interpreted as ordinary integers when taking differences of bits, and as elements of F_2 when discussing their parity. For a = ell(e), define

    c_a(epsilon) = (epsilon_{u_e} - epsilon_{v_e})/2,
    chi_a(x) = (-1)^(a dot x),                 x in V,
    F_epsilon(x) = sum_{a in V*} c_a(epsilon) chi_a(x).

Thus c_a belongs to {0,1/2,-1/2}. Define the oriented incidence row of a vertex b to be the real-valued function

    f_b(x) = (1/2) [sum_{e: u_e=b} chi_{ell(e)}(x)
                         - sum_{e: v_e=b} chi_{ell(e)}(x)].

Edge occurrences, including parallel ones, are counted separately. Then F_epsilon = sum_b epsilon_b f_b. This definition specifies the vertex rows if the function is regarded as a row sum. An evaluation row is simply an index x in V; every range below is over all such x, with no restriction on epsilon.

Let H range over all distinct linear hyperplanes of V, that is, codimension-one linear subspaces. For t in V*, write t-perp = {a in V: a dot t = 0}. Each hyperplane is t-perp for a unique nonzero t. To see this, a hyperplane admits a basis extended by one vector to a basis of V; the linear functional zero on its basis and one on the added vector has that hyperplane as kernel. A functional is represented by dot product with the vector of its values on the standard coordinate basis. Over F_2 two nonzero functionals with the same kernel coincide, since both have value one outside that kernel. There are consequently q distinct hyperplanes, each with 2^(d-1) vectors and exactly k nonzero vectors.

Set

    F_{epsilon,H}(x) = sum_{a in H minus {0}} c_a(epsilon) chi_a(x),
    range(G) = max_{x in V} G(x) - min_{x in V} G(x),
    R(epsilon) = sum_H range(F_{epsilon,H}) - k range(F_epsilon),
    A(epsilon) = {ell(e): epsilon_{u_e} != epsilon_{v_e}},
    tau(epsilon) = min_{t in V*} |A(epsilon) intersect t-perp|.

Empty sums are zero. All sets and sample spaces are finite, so every statistic is measurable and every expectation exists. In particular tau is an integer in [0,k]. Define I(epsilon) to be 1 when tau(epsilon)>0 and 0 otherwise.

For every integer m >= 2 define

    alpha_m = min_{integers j with 2 <= j <= m}
                  (ceil(sqrt(j)) - 1)/(j - 1).

Here sqrt is the nonnegative real square root, and ceil is the least integer greater than or equal to its argument. The definition is a minimum of a finite nonempty set with positive denominators. The theorem uses m=k, which is at least 7.

## 2. Quantization and the pointwise inequality

For each fixed bit assignment and x,y in V, each character difference chi_a(x)-chi_a(y) belongs to {0,2,-2}. Since c_a is 0 or plus or minus 1/2, each product c_a(chi_a(x)-chi_a(y)) is an integer. Summation proves that F_epsilon(x)-F_epsilon(y) is an integer. The identical argument after restricting the summation proves this for every F_{epsilon,H}. Maxima and minima are attained on finite V, so all the ranges appearing in R are nonnegative integers. Because k is an integer, R itself is an integer. This does not assume that the individual values of F are integers; they need not be.

Apply WRA in dimension d with its coefficient-index set V* and the displayed coefficients. Zero coefficients are permitted by that premise. For every nonzero t,

    sum_{a in V*, a dot t=0} c_a^2
        = |A(epsilon) intersect t-perp|/4.

The coefficient-square minimum is therefore tau/4. The hyperplanes and ranges in WRA are precisely the ones defined above. Its conclusion gives

    R >= 2 sqrt(tau/4) = sqrt(tau).

The integrality just proved yields R >= ceil(sqrt(tau)). In particular R >= 0, including assignments with empty A or identically zero F.

For every m >= 2 and admissible j, the numerator in the definition of alpha_m is positive. Also sqrt(j) <= j for integer j >= 1, so ceil(sqrt(j)) <= j. Each quotient is thus in (0,1], and hence 0 < alpha_m <= 1. This includes m=2, when alpha_2=1.

If tau=0, R >= 0 = alpha_k tau + (1-alpha_k)I. If tau=1, R >= 1 = alpha_k tau + (1-alpha_k)I. If 2 <= tau <= k, the defining minimum gives

    alpha_k <= (ceil(sqrt(tau))-1)/(tau-1),

and multiplication by the strictly positive denominator gives

    ceil(sqrt(tau)) >= 1 + alpha_k(tau-1)
                          = alpha_k tau + (1-alpha_k)I.

Consequently, for every bit assignment,

    R >= ceil(sqrt(tau))
      >= alpha_k tau + (1-alpha_k) 1_{tau>0}.             (1)

Every possible boundary value of tau has been covered.

## 3. Odd relations and the parity-functional equivalence

We prove the required equivalence for any subset D of V*, without a probabilistic hypothesis:

    min_{t in V*} |D intersect t-perp| = 0
      if and only if D contains no odd-cardinality subset with vector sum zero. (2)

If the minimum is zero, choose nonzero t realizing it. Each a in D then has a dot t = 1. If S is an odd-cardinality subset of D, then (sum_{a in S} a) dot t = 1, so its sum cannot be zero.

Conversely suppose that D has no odd-cardinality zero-sum subset. If D is empty, choose any nonzero t (possible since d>=4), and the minimum is zero. This empty-set case is essential because a zero functional by itself would not be an allowed minimizing t.

For nonempty D let W be its linear span. For w in W choose a representation w=sum_{a in D} lambda_a a with lambda_a in F_2 and define L(w)=sum_{a in D} lambda_a in F_2. If two representations give w, their coefficientwise difference gives a zero-sum subset of D. By the assumption this subset has even size, so the two parities agree. Thus L is well-defined. Adding representations shows L(w+w')=L(w)+L(w'), and L(0)=0, so L is linear. Moreover L(a)=1 for every a in D, making L nonzero.

Choose a basis of W and extend it to a basis of V by successively adjoining vectors outside the current span until the span is V. Extend L to a functional on V by prescribing zero on the additional basis vectors. A vector t whose i-th coordinate is the value of the extended functional on the i-th standard coordinate vector satisfies L_extended(v)=v dot t for all v. Since this functional takes value one on every element of nonempty D, t is nonzero. Hence every a in D has a dot t=1 and D intersect t-perp is empty. This proves (2).

In particular tau>0 holds exactly when A contains an odd zero-sum subset. It is also equivalent to A being contained in none of the affine level sets {a in V: a dot t=1}, t nonzero. Both equivalences include empty A with the correct false value for tau>0.

## 4. Restriction preserves the exact graph and probability model

Let r be 3 or 4, and let U be any r-dimensional linear subspace of V. Keep all original vertices B, all original independent fair bits, and exactly the edge objects whose labels lie in U minus {0}. There are precisely 2^r-1 such edges. The resulting graph remains finite and loopless; its possible parallel edges, isolated vertices, and disconnected components are permitted by R3 and R4. Its orientations may be retained unchanged.

Choose any linear isomorphism T: F_2^r -> U and label the retained edge of ambient label a by T^(-1)a. This is a bijection onto F_2^r minus {0}. On the same original sample space, its active-label set is exactly

    A_U' = T^(-1)(A intersect U).

In particular, no new edge bits, independence between edges, conditioning, or change of vertex-bit law has been introduced. Since T is injective and linear, a subset of A_U' has odd size and sum zero if and only if the corresponding subset of A intersect U does. These are equal events on the original product space, not merely distributions with an asserted resemblance.

For completeness the pairing and range conventions also match intrinsic coordinates, even though we will use only the odd-relation conclusions of R3 and R4. Write T as a d-by-r matrix in standard bases. For y in F_2^r and x in V,

    (Ty) dot x = y dot (T^transpose x).

The map x -> T^transpose x onto F_2^r is surjective: any functional on U extends to V by the basis-extension construction already given, and all such extensions are represented by ambient dot products. Thus the intrinsic restricted function with frequencies y takes exactly the same set of values as the ambient restricted function with frequencies Ty, so their ranges agree. A nonzero intrinsic functional on U likewise has an ambient extension, and its kernel in U is the corresponding intrinsic hyperplane. No replacement of the intrinsic nonzero-functional minimum by the ambient nonzero-functional minimum is made: an ambient functional may vanish on U, which is why those minima must not simply be identified.

## 5. Averaged estimates and assembly

For every 3-dimensional U, apply the odd-relation probability conclusion of R3 to the restricted graph just constructed. The exact event equality gives

    P(A intersect U contains an odd zero-sum subset) >= 3/16.

SDA applies to the original random subset A of V*: its membership events are measurable, d>=3, r=3, and p=3/16 belongs to [0,1]. Its hypothesis has just been verified for every 3-dimensional U under the unchanged law. Hence

    E[tau] >= (3/16) (2^d-1)/(2^3-1) = 3q/112.        (3)

Separately choose any 4-dimensional U, which exists since d>=4. Apply R4 to its restricted graph. Its odd-relation conclusion, under exactly the original vertex-bit law, gives probability at least 3/8 that A intersect U contains an odd zero-sum subset. Such a subset is also a subset of A and its zero sum remains zero in V. By (2) its occurrence forces tau>0. Therefore

    P(tau>0) >= 3/8.                                 (4)

This step uses neither independence among different subspaces nor an averaging or union argument. One fixed U suffices, including U=V when d=4.

Taking expectations of (1), then applying (3) and (4), is legitimate because alpha_k and 1-alpha_k are nonnegative constants. We conclude

    E[R] >= alpha_k (3(2^d-1)/112) + (1-alpha_k)(3/8). (5)

No high-rank one-half probability bound is used.

## 6. Exact small alpha values and constants

We check the finite minima analytically, not by execution. For integers s>=2, the condition (s-1)^2 < j <= s^2 is equivalent to ceil(sqrt(j))=s. On this interval the quotient defining alpha is (s-1)/(j-1). The numerator is positive and fixed, and the denominator strictly increases with j, so the quotient strictly decreases along the interval. Therefore within each nonempty interval truncated by 2<=j<=m it suffices to check its largest integer: a square endpoint or the final m. This argument includes a final m that itself is a square and makes no omission at the lower boundary j=2.

For m=7 the only such endpoints are 4 and 7, giving respectively

    (2-1)/(4-1)=1/3,     (3-1)/(7-1)=2/6=1/3.

Thus alpha_7=1/3.

For m=15 the endpoints are 4, 9, and 15, giving

    1/3,     2/8=1/4,     3/14.

The last is smallest: 3/14<1/4 because 12<14, and 3/14<1/3 because 9<14. Thus alpha_15=3/14.

For m=31 the endpoints are 4, 9, 16, 25, and 31, giving

    1/3,     1/4,     3/15=1/5,     4/24=1/6,     5/30=1/6.

Hence alpha_31=1/6. In particular the endpoint 25 is retained; treating only the last endpoint would not justify the general minimum argument.

Substitution into (5) now gives the following exact checks.

- d=4: q=15 and k=7. The bound is (1/3)(45/112)+(2/3)(3/8) = 15/112+1/4 = 43/112.
- d=5: q=31 and k=15. The bound is (3/14)(93/112)+(11/14)(3/8) = 279/1568+33/112 = (279+462)/1568 = 741/1568.
- d=6: q=63 and k=31. The bound is (1/6)(189/112)+(5/6)(3/8) = 189/672+5/16 = 9/32+10/32 = 19/32.

All parameters of the requested universal formula and all three explicit constants have now been proved from the four authorized premises.

## 7. Boundary and scope audit

The proof allows arbitrary deterministic edge orientations and all graph degeneracies permitted in the contract. It does not assume independent edge activations, connectedness, a bounded number of vertices, or nonzero coefficients. The all-equal-bit assignment gives A empty, tau=0, F=0, and R=0, consistently with every pointwise statement. Hyperplane ranges are always over the full V. The use of three-dimensional restrictions is valid already at d=4, and a four-dimensional restriction exists at that boundary. The finite alpha minimum has no zero denominator; its only required domain is integers m>=2.

No mathematical defect in the requested auxiliary formula was found. A notational ambiguity in the source guidance is resolved explicitly by using integer-valued bits 0 and 1; replacing them by signs without adjusting the coefficient normalization would describe a different statistic. The absent campaign-root source-note path was a no-content path-resolution incident, corrected by the parent's explicit exact-path instruction. Neither issue supplies an additional premise.

Prospective applications to rank-four partitions, all-low scores, sharp high-rank half bounds, measurable strategy transfer, or the game target are outside this theorem. None is claimed or proved here, and none is imported into the argument. The candidate remains subject to independent review and promotion.

````

## Source 12: CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/CONTRACT_v1.md

Original path: `CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/CONTRACT_v1.md`

SHA256: `7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd`

Original bytes: 2341

````text
# Quantized joint range defect: theorem contract v1

Let d >= 4 be an integer, V = F_2^d with its standard dot product, V* = V minus {0}, q = 2^d - 1, and k = 2^(d-1) - 1. Let G be any finite loopless multigraph with vertex set B and exactly q distinguishable edge objects E. Parallel edges, isolated vertices, and disconnected components are allowed. Fix a bijection ell: E -> V* and an arbitrary fixed orientation (u_e,v_e) of each edge, with u_e != v_e.

Assign independent uniform bits epsilon_b in {0,1} to all vertices b in B. Interpret these bits as ordinary integers when defining, for a=ell(e),

    c_a(epsilon) = (epsilon_{u_e} - epsilon_{v_e})/2,
    chi_a(x) = (-1)^(a dot x),                         x in V,
    F_epsilon(x) = sum_{a in V*} c_a(epsilon) chi_a(x).

The vertex incidence row is

    f_b(x) = (1/2) [sum_{e: u_e=b} chi_{ell(e)}(x)
                         - sum_{e: v_e=b} chi_{ell(e)}(x)],

so that F_epsilon = sum_b epsilon_b f_b. An evaluation row means an index x in V. All sums count edge objects individually and empty sums are zero.

Let H range over all distinct codimension-one linear subspaces of V. Define

    F_{epsilon,H}(x) = sum_{a in H minus {0}} c_a(epsilon) chi_a(x),
    range(G) = max_{x in V} G(x) - min_{x in V} G(x),
    R(epsilon) = sum_H range(F_{epsilon,H}) - k range(F_epsilon),
    A(epsilon) = {ell(e): epsilon_{u_e} != epsilon_{v_e}},
    t-perp = {a in V: a dot t = 0},                    t in V*,
    tau(epsilon) = min_{t in V*} |A(epsilon) intersect t-perp|.

All ranges, including those of F_{epsilon,H}, are over the full set V. For every integer m >= 2 define

    alpha_m = min_{integers j with 2 <= j <= m}
                  (ceil(sqrt(j)) - 1)/(j - 1),

where sqrt is the nonnegative real square root and ceil is the least integer greater than or equal to its argument. Let 1_{tau>0} denote the indicator of the event tau>0.

Then for every bit assignment,

    R(epsilon) >= ceil(sqrt(tau(epsilon)))
        >= alpha_k tau(epsilon) + (1-alpha_k) 1_{tau(epsilon)>0}.

Moreover, for expectation with respect to the original independent fair vertex bits,

    E[R] >= alpha_k (3(2^d - 1)/112) + (1-alpha_k)(3/8).

The exact values alpha_7=1/3, alpha_15=3/14, and alpha_31=1/6 hold. In particular,

    d=4: E[R] >= 43/112,
    d=5: E[R] >= 741/1568,
    d=6: E[R] >= 19/32.

````

## Source 13: CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/PROMOTED_STATEMENT_v1.md

Original path: `CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/PROMOTED_STATEMENT_v1.md`

SHA256: `7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd`

Original bytes: 2341

````text
# Quantized joint range defect: theorem contract v1

Let d >= 4 be an integer, V = F_2^d with its standard dot product, V* = V minus {0}, q = 2^d - 1, and k = 2^(d-1) - 1. Let G be any finite loopless multigraph with vertex set B and exactly q distinguishable edge objects E. Parallel edges, isolated vertices, and disconnected components are allowed. Fix a bijection ell: E -> V* and an arbitrary fixed orientation (u_e,v_e) of each edge, with u_e != v_e.

Assign independent uniform bits epsilon_b in {0,1} to all vertices b in B. Interpret these bits as ordinary integers when defining, for a=ell(e),

    c_a(epsilon) = (epsilon_{u_e} - epsilon_{v_e})/2,
    chi_a(x) = (-1)^(a dot x),                         x in V,
    F_epsilon(x) = sum_{a in V*} c_a(epsilon) chi_a(x).

The vertex incidence row is

    f_b(x) = (1/2) [sum_{e: u_e=b} chi_{ell(e)}(x)
                         - sum_{e: v_e=b} chi_{ell(e)}(x)],

so that F_epsilon = sum_b epsilon_b f_b. An evaluation row means an index x in V. All sums count edge objects individually and empty sums are zero.

Let H range over all distinct codimension-one linear subspaces of V. Define

    F_{epsilon,H}(x) = sum_{a in H minus {0}} c_a(epsilon) chi_a(x),
    range(G) = max_{x in V} G(x) - min_{x in V} G(x),
    R(epsilon) = sum_H range(F_{epsilon,H}) - k range(F_epsilon),
    A(epsilon) = {ell(e): epsilon_{u_e} != epsilon_{v_e}},
    t-perp = {a in V: a dot t = 0},                    t in V*,
    tau(epsilon) = min_{t in V*} |A(epsilon) intersect t-perp|.

All ranges, including those of F_{epsilon,H}, are over the full set V. For every integer m >= 2 define

    alpha_m = min_{integers j with 2 <= j <= m}
                  (ceil(sqrt(j)) - 1)/(j - 1),

where sqrt is the nonnegative real square root and ceil is the least integer greater than or equal to its argument. Let 1_{tau>0} denote the indicator of the event tau>0.

Then for every bit assignment,

    R(epsilon) >= ceil(sqrt(tau(epsilon)))
        >= alpha_k tau(epsilon) + (1-alpha_k) 1_{tau(epsilon)>0}.

Moreover, for expectation with respect to the original independent fair vertex bits,

    E[R] >= alpha_k (3(2^d - 1)/112) + (1-alpha_k)(3/8).

The exact values alpha_7=1/3, alpha_15=3/14, and alpha_31=1/6 hold. In particular,

    d=4: E[R] >= 43/112,
    d=5: E[R] >= 741/1568,
    d=6: E[R] >= 19/32.

````

## Source 14: CANDIDATES/RANK_THREE_SHARP_DELETION_v1/PROOF_v1.md

Original path: `CANDIDATES/RANK_THREE_SHARP_DELETION_v1/PROOF_v1.md`

SHA256: `d02772fa6234435cebe44037a0e3486bc65d41da452779c0f9e14c4d14bf3e5f`

Original bytes: 11979

````text
# Sharp rank-three odd-relation probability and deletion expectation

Version: v1. Date: 2026-10-07 UTC. Frozen candidate theorem production.

## Theorem and exact model

Let U be a finite vertex set and let G have seven distinguishable undirected edge occurrences, each joining two distinct vertices of U. Parallel edges, disconnected components, and isolated vertices are allowed. Let L = F_2^3 \ {0}, and assign its seven vectors bijectively to the edge occurrences. Write u(a), v(a) for the endpoints of the edge labelled a. Give every vertex u an independent fair bit b_u in F_2. Define

A = {a in L : b_u(a) + b_v(a) = 1},

O = {there is an odd-cardinality subset S of A with sum_(a in S) a = 0},

and

tau(A) = min_(t in F_2^3 \ {0}) |A intersect {a in L : t dot a = 0}|.

Here sums and dot products of vectors or bits are over F_2; cardinalities, probabilities, and expectations are ordinary real quantities. Then

P(O) >= 3/16,       E[tau(A)] >= 3/16.

There is one graph and one bijective labelling in this model for which both equalities hold simultaneously. Indeed, for the example below the exact joint law is

P((1_O, tau) = (0,0)) = 13/16,
P((1_O, tau) = (1,1)) = 3/16,

with no other possible values.

Everything needed to prove these assertions is established below. Prior candidate material is provenance, not a mathematical premise.

## 1. The actual-vertex-bit probability of simultaneous activation

Fix any nonempty set E' of edge occurrences. Its auxiliary graph consists of these edges and their incident vertices. Let n be its number of vertices and c its number of connected components. To activate all these edges is precisely to assign opposite bits to the two endpoints of each edge.

If such an assignment exists, it has exactly two possibilities on each connected component. To see this, choose a vertex in the component. Once its bit is fixed, every adjacent bit is forced, and then every bit along any path is forced. Connectivity leaves at most one assignment for each of the two choices of the initial bit. An existing assignment and its bitwise complement give both choices. Thus the number of satisfying assignments on the n vertices is exactly 2^c. Since these vertex bits are jointly uniform, the probability is 2^(c-n). Bits at all other vertices can be summed out and do not change this probability. If no assignment exists, the probability is zero.

A graph allowing such an assignment is exactly a bipartite graph: the two bit classes give a bipartition, and any bipartition supplies an assignment. This argument also applies to parallel edge occurrences. For a forest with m edges, n-c=m. One direct proof is to remove a leaf edge from each nontrivial tree successively, reducing the vertex and edge counts by one until just one vertex per component remains. Consequently, all m edges of a forest are active with probability 2^(-m).

We will also use this elementary counting fact: a simple bipartite graph with at least one edge and n-c <= 3 has at most four edges. Indeed, each nontrivial connected component has r_i=n_i-1 >= 1, with sum r_i=n-c. A component with r_i=1 has two vertices and at most one edge; one with r_i=2 has three vertices and at most two bipartite edges; one with r_i=3 has four vertices, and its bipartition has part sizes p and 4-p, permitting at most p(4-p) <= 4 edges. If total r_i is three, its possibilities are 3, 2+1, and 1+1+1; their respective edge maxima are four, three, and three. If total r_i is one or two, the same counts give at most two edges. This proves the fact without any unproved rank formula or independence assumption on edge activations.

## 2. Uniform lower bound for P(O)

For distinct vectors a,b in L, the three labels a,b,a+b are distinct nonzero vectors and sum to zero. We call such a set a frequency triangle; it need not be a triangle in the actual graph. Simultaneous activation of its three labels implies O.

First suppose two edge occurrences with distinct labels a,b are parallel. Put c=a+b. To activate a and b requires only that their common endpoints differ. Activating c adds at most one further endpoint-difference condition. The auxiliary graph has at most two distinct unordered endpoint pairs. Such a loopless graph is bipartite: the pairs are identical, are disjoint, or share one vertex, in each case admitting opposite endpoint bits. Its nonisolated vertex count minus component count is at most two, as is seen directly in those three cases. Section 1 gives probability at least 1/4 for all three labels to be active. Therefore P(O) >= 1/4 >= 3/16.

It remains to treat a simple actual graph. Let n be its number of nonisolated vertices. Four vertices support at most six unordered pairs, so seven simple edges require n >= 5. The sum of degrees is fourteen because every edge has two endpoints. Some nonisolated vertex w therefore has degree at most two: otherwise the degree sum would be at least 3n >= 15. Its degree is positive by the choice of the vertex set.

Choose an incident edge with label a. The other six labels are partitioned into three pairs {b,a+b}. In fact the map b -> a+b has no fixed points, preserves L \ {a}, and is its own inverse. Consequently, exactly three frequency triangles contain a, and they intersect pairwise only in a. If w has a second incident edge, its label belongs to exactly one of these triangles. Choose two triangles T_1,T_2 whose labels other than a do not occur at w; there are at least two choices available.

For either chosen triangle, the actual three-edge subgraph is simple and has w as a leaf. A cycle in a simple three-edge graph would have to use exactly three edges, forming a triangle with every incident vertex of degree two. That is impossible because w is a leaf. Each of the chosen subgraphs is thus a three-edge forest. By Section 1 its all-active event E_i has probability 1/8.

The union T_1 union T_2 contains five distinct labels and therefore five distinct simple actual edges. The intersection E_1 intersect E_2 requires all these five edges to be active. If their graph is not bipartite, the intersection has probability zero. If it is bipartite, the counting fact of Section 1 implies n-c >= 4 for this auxiliary graph, so its all-active probability is at most 1/16. In all cases,

P(O) >= P(E_1 union E_2)
     = P(E_1) + P(E_2) - P(E_1 intersect E_2)
     >= 1/8 + 1/8 - 1/16 = 3/16.

This proves the probability bound for every allowed graph, with all dependencies induced by shared vertex bits retained.

## 3. Deletion characterization and the expectation bound

For any subset B of L, the following are equivalent:

(i) B has no odd-cardinality zero-sum subset.
(ii) There exists a nonzero t in F_2^3 with t dot a = 1 for every a in B.

For (ii) implies (i), apply the functional a -> t dot a to the sum of a putative odd zero-sum subset: its image would be both zero and one.

For the converse, first suppose B is nonempty and satisfies (i). On the linear span of B define a functional by assigning to a sum of elements of B the parity of the number of summands. This is well defined: after repetitions cancel in F_2, any two representations of the same vector differ by a subset of B summing to zero; by (i) that subset has even cardinality. Concatenating representations proves additivity, and the functional takes value one on each element of B. To extend it to F_2^3, choose a basis of the span and add vectors outside successive spans until a basis of F_2^3 is obtained. Prescribe arbitrary values, for example zero, on the added basis vectors and extend by linearity. The resulting functional is nonzero because it takes value one on B. Every functional on F_2^3 is t dot a for the vector t whose three coordinates are its values on the standard basis. If B is empty, any nonzero t proves (ii). This proves the equivalence.

It follows in particular that tau(A)=0 exactly when O does not occur. More fully, tau(A) is the minimum number of labels that must be deleted from A to remove every odd zero-sum subset. For each nonzero t, deleting A intersect t-perp leaves a subset on which t has constant value one, so succeeds. Conversely, if deleting D succeeds, the equivalence supplies a nonzero t equal to one on A \ D. Every a in A with t dot a=0 must then belong to D, so |D| >= |A intersect t-perp| >= tau(A).

Since tau is a nonnegative integer, pointwise tau(A) >= 1_O. Taking expectations and using Section 2 gives E[tau(A)] >= 3/16. This argument uses one minimization over the entire active set and does not exchange minimization and expectation.

## 4. A legal simultaneously attaining graph

Let e_1=(1,0,0), e_2=(0,1,0), e_3=(0,0,1), and h=e_1+e_2+e_3. Take five actual vertices named v_0,v_1,v_2,v_3,w. On v_0,v_1,v_2,v_3 put every edge of a complete graph. Label its six edges as follows:

v_0 v_1 : e_1
v_0 v_2 : e_2
v_0 v_3 : e_3
v_1 v_2 : e_1+e_2
v_1 v_3 : e_1+e_3
v_2 v_3 : e_2+e_3.

Add the edge v_0 w with label h. These are seven distinct loopless undirected edges, and their labels are exactly L, once each. This is a permitted graph and labelling.

To derive its law from actual independent vertex bits, put

x_i = b_v_i + b_v_0  (i=1,2,3),
z = b_w + b_v_0,
x = (x_1,x_2,x_3).

The map from the five vertex bits to (b_v_0,x_1,x_2,x_3,z) is a bijection: its inverse is b_v_i=b_v_0+x_i and b_w=b_v_0+z. Hence all 32 outputs of this map are equally likely. Summing over b_v_0 proves that all sixteen pairs (x,z) in F_2^3 times F_2 have probability exactly 1/16. In particular x is uniform, z is fair, and they are independent; this independence is derived from the vertex-bit law, not assumed for edge indicators.

For each of the six complete-graph edges labelled a, its activation bit equals x dot a, directly from the displayed labels and the definitions of x_i. The edge labelled h has activation bit z. Therefore the exact active-set law is

A(x,z) = {a in L \ {h} : x dot a = 1} union ({h} if z=1, otherwise the empty set),

with every parameter pair (x,z) having probability 1/16. The following complete analysis determines O and tau.

If x=0, A is empty or {h}. Neither contains an odd zero-sum subset, and tau=0 by Section 3 (or by using e_1 as the functional for {h}).

If x has one or three coordinates equal to one, then x is nonzero and x dot h=1. Every active label, including h if it is active, has x dot a=1. Thus tau=0 and O is false, for either value of z.

If x has exactly two coordinates equal to one and z=0, every active label again has x dot a=1, giving tau=0 and O false.

Finally suppose x has exactly two coordinates equal to one and z=1. Let those coordinates be i,j, and let k be the remaining coordinate. The distinct labels e_i and e_j+e_k are among the six complete-graph labels. They are both active because x dot e_i=1 and x dot (e_j+e_k)=1. Their sum is h, which is active since z=1. Thus {e_i,e_j+e_k,h} is an active odd zero-sum subset, proving O and tau>=1. On the other hand the same nonzero functional x takes value one on every active label other than h and zero on h. Hence |A intersect x-perp|=1, which proves tau<=1. Therefore tau=1 exactly in this case.

There are exactly three x with two coordinates equal to one, obtained by choosing the sole zero coordinate. Exactly three of the sixteen equiprobable pairs (x,z) consequently yield (1_O,tau)=(1,1); all other thirteen yield (0,0). This proves the stated exact joint law and simultaneously attains both bounds.

## Scope and provenance

This is a standalone finite-graph theorem with internal analytic proofs. It is not a classification of equality cases or a minimum-vertex theorem. It makes no claim about the value of the infinite Levine game, no transfer to that game, no search credit, no audit certification, and no promotion. The named own-route input files exposed the proposed bound and witness in advance; this production does not claim blind discovery. Exact initial input hashes and source bookkeeping are recorded in AUTHOR_INPUT_MANIFEST_v1.md.

````

## Source 15: CANDIDATES/RANK_THREE_SHARP_DELETION_v1/CONTRACT_v1.md

Original path: `CANDIDATES/RANK_THREE_SHARP_DELETION_v1/CONTRACT_v1.md`

SHA256: `5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d`

Original bytes: 999

````text
# Frozen theorem contract v1

Let G be any finite loopless undirected graph with exactly seven distinguishable edge occurrences, allowing parallel edges, disconnected components, and isolated vertices. Bijectionally label its edges by L=F_2^3 \ {0}. Give every vertex an independent fair bit. Let A be the set of labels whose edge endpoints have different bits. Let O be the event that A contains an odd-cardinality subset with vector sum zero. For the usual dot product over F_2, define

tau(A)=min_(t in F_2^3 \ {0}) |{a in A : t dot a=0}|.

The claimed conclusions are

P(O) >= 3/16 and E[tau(A)] >= 3/16.

Both constants are sharp simultaneously: there exists a graph and a label bijection within this same model for which P(O)=E[tau(A)]=3/16.

These conclusions concern exactly the joint law induced by the independent vertex bits, with no independence assumption on different edges. No classification of all equality cases, minimum number of vertices, or infinite-game conclusion is asserted.

````

## Source 16: CANDIDATES/RANK_THREE_SHARP_DELETION_v1/PROMOTED_STATEMENT_v1.md

Original path: `CANDIDATES/RANK_THREE_SHARP_DELETION_v1/PROMOTED_STATEMENT_v1.md`

SHA256: `5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d`

Original bytes: 999

````text
# Frozen theorem contract v1

Let G be any finite loopless undirected graph with exactly seven distinguishable edge occurrences, allowing parallel edges, disconnected components, and isolated vertices. Bijectionally label its edges by L=F_2^3 \ {0}. Give every vertex an independent fair bit. Let A be the set of labels whose edge endpoints have different bits. Let O be the event that A contains an odd-cardinality subset with vector sum zero. For the usual dot product over F_2, define

tau(A)=min_(t in F_2^3 \ {0}) |{a in A : t dot a=0}|.

The claimed conclusions are

P(O) >= 3/16 and E[tau(A)] >= 3/16.

Both constants are sharp simultaneously: there exists a graph and a label bijection within this same model for which P(O)=E[tau(A)]=3/16.

These conclusions concern exactly the joint law induced by the independent vertex bits, with no independence assumption on different edges. No classification of all equality cases, minimum number of vertices, or infinite-game conclusion is asserted.

````

## Source 17: CANDIDATES/WEIGHTED_RANGE_AMPLIFICATION_v1/PROOF_v1.md

Original path: `CANDIDATES/WEIGHTED_RANGE_AMPLIFICATION_v1/PROOF_v1.md`

SHA256: `6c313c27dd13b6706f8abba6d7ae0ae6d8d2064f39c4774de1600afa7e45ebee`

Original bytes: 5263

````text
# Weighted range amplification — proof v1

Date: 2026-10-07 UTC. Frozen standalone auxiliary production. No independent verification, search credit, promotion, or game consequence is claimed.

## Theorem

Let d be any integer with d >= 2, let V = F_2^d with its usual dot product, and let A be any subset of V \ {0}, including the empty set. For every a in A choose an arbitrary real coefficient c_a, allowing zero coefficients. Define

F(x) = sum_{a in A} c_a (-1)^{a dot x},  x in V.

Let H range over all distinct linear hyperplanes of V, and define

F_H(x) = sum_{a in A intersect H} c_a (-1)^{a dot x},  x in V.

For any real function G on V, write range(G) = max_{x in V} G(x) - min_{x in V} G(x). Empty sums are zero. Then

sum_H range(F_H) - (2^{d-1} - 1) range(F)
    >= 2 sqrt(min_{t in V \ {0}} sum_{a in A, a dot t = 0} c_a^2).

All ranges are taken over V, including those of the restricted frequency sums. There are no graph or probability hypotheses.

## Proof

Write chi_a(x) = (-1)^{a dot x}, and for a function G on V define its arithmetic mean by

avg(G) = 2^{-d} sum_{x in V} G(x).

We first establish the elementary facts used in the argument.

### Character averages and orthogonality

For b != 0, choose a coordinate j with b_j = 1 and let e_j be the corresponding coordinate vector. The translation x -> x + e_j is a permutation of V, and chi_b(x + e_j) = -chi_b(x). Consequently the sum of chi_b over V is its own negative and is zero. For b = 0 the character is identically one, so its average is one. Since chi_a(x) chi_b(x) = chi_{a+b}(x), it follows that

avg(chi_a chi_b) = 1 if a = b, and 0 otherwise.

In particular, for every subset B of V \ {0} and every choice of real coefficients b_a, the function G = sum_{a in B} b_a chi_a satisfies

avg(G) = 0,
avg(G^2) = sum_{a in B} b_a^2.

These identities also hold for B empty and for zero coefficients, by the empty-sum convention and ordinary finite expansion of G^2.

### Counting the frequency hyperplanes

For every s != 0, the map a -> a dot s is a nonzero linear functional. Its zero set H_s has 2^{d-1} elements: choosing a coordinate j with s_j = 1, every assignment of the other d-1 coordinates determines exactly one value of a_j with a dot s = 0. Thus H_s is a linear hyperplane.

Conversely, every linear hyperplane H is the kernel of a unique nonzero linear functional on V. To see this, choose a basis of H and a vector outside H to complete a basis of V. The functional taking value zero on the former basis and one on the latter vector has kernel H. Any nonzero functional with kernel H must have precisely these values, since the only nonzero scalar in F_2 is one. Every linear functional L has the form L(a) = a dot s, with s_j = L(e_j). Therefore the hyperplanes are indexed without repetition by s in V \ {0}.

For any fixed a != 0, the same coordinate count shows that exactly 2^{d-1} vectors s satisfy a dot s = 0. Removing s = 0 leaves exactly

k = 2^{d-1} - 1

hyperplanes containing a. Interchanging finite sums now gives, for every x in V,

sum_H F_H(x) = k F(x).

### Elementary variance bound

Let G be any real function on a nonempty finite set, averaged uniformly. Put l = min G, h = max G, and mu = avg(G). Pointwise,

(G - l)(h - G) >= 0.

Expansion and averaging yield

avg(G^2) <= (l + h) mu - l h.

Hence the variance, defined as avg((G - mu)^2) = avg(G^2) - mu^2, obeys

avg((G - mu)^2) <= (mu - l)(h - mu)
    = (h - l)^2/4 - (mu - (l + h)/2)^2
    <= (h - l)^2/4.

This includes constant G and makes no probabilistic assumption. Applying it to a frequency sum with zero mean, together with the character identities above, gives

range(sum_{a in B} b_a chi_a) >= 2 sqrt(sum_{a in B} b_a^2)

for every B subset V \ {0}, including B empty.

### Completing the range inequality

If F is identically zero, the character identities give

0 = avg(F^2) = sum_{a in A} c_a^2.

Since the coefficients are real, each c_a is zero. Every F_H is then zero, and both sides of the asserted inequality are zero. This covers A empty as well.

Suppose now that F is not identically zero. Its mean is zero, so it cannot be a nonzero constant. Since V is finite, choose u,v in V with

F(u) = M = max F,  F(v) = m = min F.

Then M > m, so u != v and t = u + v is nonzero. For each hyperplane H put

Delta_H = range(F_H) - (F_H(u) - F_H(v)).

The defining maximum and minimum of F_H imply Delta_H >= 0. Using the finite-sum identity already proved,

sum_H Delta_H
    = sum_H range(F_H) - sum_H F_H(u) + sum_H F_H(v)
    = sum_H range(F_H) - k(M - m)
    = sum_H range(F_H) - k range(F).

Consider the particular hyperplane H_t = {a in V : a dot t = 0}. If a is in H_t, then a dot(u + v) = 0, whence chi_a(u) = chi_a(v). Thus F_{H_t}(u) = F_{H_t}(v) and

Delta_{H_t} = range(F_{H_t}).

Because every Delta_H is nonnegative, the preceding identity and the proved elementary variance bound give

sum_H range(F_H) - k range(F)
    = sum_H Delta_H
    >= Delta_{H_t}
    = range(F_{H_t})
    >= 2 sqrt(sum_{a in A, a dot t = 0} c_a^2)
    >= 2 sqrt(min_{s in V \ {0}} sum_{a in A, a dot s = 0} c_a^2).

The minimum exists because V \ {0} is finite and nonempty, and its entries are nonnegative. Substituting k = 2^{d-1} - 1 proves the theorem in every stated case. QED.

````

## Source 18: CANDIDATES/WEIGHTED_RANGE_AMPLIFICATION_v1/CONTRACT_v1.md

Original path: `CANDIDATES/WEIGHTED_RANGE_AMPLIFICATION_v1/CONTRACT_v1.md`

SHA256: `f91000d33889ad5b994961a81e721be25bb5493ad0261335ebf7ac46fc1c94fc`

Original bytes: 794

````text
# Weighted range amplification theorem

For every integer d >= 2, let V = F_2^d with its usual dot product. Let A be any subset of V \ {0}, including A empty, and let (c_a)_{a in A} be arbitrary real coefficients, allowing zero coefficients. Define

F(x) = sum_{a in A} c_a (-1)^{a dot x},  x in V.

Let H range over all distinct linear hyperplanes of V and define

F_H(x) = sum_{a in A intersect H} c_a (-1)^{a dot x},  x in V.

For every real function G on V define range(G) = max_{x in V} G(x) - min_{x in V} G(x). All ranges, including range(F_H), are over V, and empty sums are zero. Then

sum_H range(F_H) - (2^{d-1} - 1) range(F)
    >= 2 sqrt(min_{t in V \ {0}} sum_{a in A, a dot t = 0} c_a^2).

The statement includes identically zero F. There are no graph or probability hypotheses.

````

## Source 19: CANDIDATES/WEIGHTED_RANGE_AMPLIFICATION_v1/PROMOTED_STATEMENT_v1.md

Original path: `CANDIDATES/WEIGHTED_RANGE_AMPLIFICATION_v1/PROMOTED_STATEMENT_v1.md`

SHA256: `f91000d33889ad5b994961a81e721be25bb5493ad0261335ebf7ac46fc1c94fc`

Original bytes: 794

````text
# Weighted range amplification theorem

For every integer d >= 2, let V = F_2^d with its usual dot product. Let A be any subset of V \ {0}, including A empty, and let (c_a)_{a in A} be arbitrary real coefficients, allowing zero coefficients. Define

F(x) = sum_{a in A} c_a (-1)^{a dot x},  x in V.

Let H range over all distinct linear hyperplanes of V and define

F_H(x) = sum_{a in A intersect H} c_a (-1)^{a dot x},  x in V.

For every real function G on V define range(G) = max_{x in V} G(x) - min_{x in V} G(x). All ranges, including range(F_H), are over V, and empty sums are zero. Then

sum_H range(F_H) - (2^{d-1} - 1) range(F)
    >= 2 sqrt(min_{t in V \ {0}} sum_{a in A, a dot t = 0} c_a^2).

The statement includes identically zero F. There are no graph or probability hypotheses.

````

## Source 20: CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/PROOF_v1.md

Original path: `CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/PROOF_v1.md`

SHA256: `377adfd6c3d042bf1d4c54995b7667547c8839a064c64ea815b34b9be89ad2b5`

Original bytes: 5806

````text
# Arbitrary-law subspace deletion averaging

Version: v1. Frozen auxiliary production. No campaign credit, promotion, independent verification, or game-theoretic consequence is asserted.

## Theorem

Let d and r be integers with d >= r >= 2. Write V = F_2^d, V* = V \ {0}, and use the standard bilinear pairing t · a = sum_i t_i a_i in F_2. For t in V*, set t-perp = {a in V : t · a = 0}.

Let (Omega, F, P) be any probability space. Let A(omega) be a subset of V* such that every membership indicator 1_{a in A} is measurable. For a linear subspace U of dimension r, let E_U be the event that there is a subset B of A intersect U with odd cardinality and sum_{b in B} b = 0 in V. Let p be a real number in [0,1], and suppose P(E_U) >= p for every such U. Define

    tau(A) = min_{t in V*} |A intersect t-perp|.

Then

    E[tau(A)] >= p (2^d - 1)/(2^r - 1).

No restriction on the law of A beyond the stated measurability is imposed.

## 1. Finite geometry and the incidence constant

Let G be the collection of all r-dimensional linear subspaces of V and let N = |G|. It is finite because V is finite. It is nonempty because the span of the first r coordinate vectors has dimension r. A vector space with a basis of s elements over F_2 has exactly 2^s elements: each vector has a unique expression as a sum of a subset of its basis. Thus |V*| = 2^d - 1 and |U \ {0}| = 2^r - 1 for every U in G.

For a in V*, let k_a be the number of U in G containing a. We establish that this number is independent of a. Given a,b in V*, extend the one-element independent lists (a) and (b) to bases (a,v_2,...,v_d) and (b,w_2,...,w_d) of V. For completeness, the extension can be performed by repeatedly adjoining a vector outside the current span whenever that span is not V. Such an adjunction preserves independence: any dependence with coefficient 1 on the newly adjoined vector would put it in the previous span. The resulting independent list cannot have more than d elements, since its distinct binary sums would otherwise give more than 2^d elements of V. The process therefore terminates in a spanning independent list, which has exactly d elements by the unique binary-sum count.

Define L by sending a to b and v_i to w_i and extending by linearity. Unique basis coordinates show that L is well-defined, linear, and invertible; its inverse sends the second basis to the first. For each U in G, the image L(U) is a linear subspace whose basis is the image of any basis of U, hence has dimension r. The map U -> L(U) is a bijection on G, with inverse induced by L^{-1}, and it takes subspaces containing a exactly to subspaces containing b. Consequently k_a = k_b. Denote this common nonnegative integer by k.

Count the finite set of pairs (a,U) with a in V*, U in G, and a in U. Counting first by a and then by U gives

    (2^d - 1) k = N (2^r - 1).

Since N > 0 and 2^r - 1 > 0, we have k > 0. This establishes the entire incidence relation needed below without any formula for N or any outside geometric premise.

## 2. A pointwise deletion implication

Fix an arbitrary deterministic subset S of V*. The finite nonempty set V* contains a minimizer t of |S intersect t-perp|. Put D = S intersect t-perp, so |D| = tau(S).

Every a in S \ D satisfies t · a = 1, because the only elements of F_2 are 0 and 1. If B is an odd-cardinality subset of S \ D, distributivity of the coordinate pairing gives

    t · (sum_{b in B} b) = sum_{b in B} (t · b) = |B| mod 2 = 1.

Therefore such a B cannot sum to 0. In particular, whenever S intersect U contains an odd-cardinality zero-sum subset B, that subset must meet D. Hence D intersect U is nonempty. This implication holds simultaneously for every U in G for this fixed S and this one minimizing D; it makes no assumption about witnesses being the same in different subspaces.

Let q_U(S) equal 1 when S intersect U contains an odd-cardinality zero-sum subset and equal 0 otherwise. The implication yields, for each U,

    q_U(S) <= |D intersect U|.

Summing over U and counting membership of each point of D gives

    sum_{U in G} q_U(S)
      <= sum_{U in G} |D intersect U|
       = sum_{a in D} |{U in G : a in U}|
       = k |D|
       = k tau(S).

This is a deterministic inequality for every S subset of V*. The minimizing t and D need not be chosen as random variables: the conclusion contains neither, and holds for each S separately.

## 3. Arbitrary probability spaces

For each t in V*, the function |A intersect t-perp| is a finite sum of the measurable membership indicators. Its minimum over the finite nonempty set V* is measurable, so tau(A) is measurable and bounded between 0 and 2^d - 1.

For each U in G, there are only finitely many subsets B of U \ {0}. Restrict to those B having odd cardinality and zero sum. For each such B the event B subset of A is a finite intersection of measurable membership events. The event E_U is the union of these finitely many events, and is therefore measurable; if there are no such B the union is the empty event. Thus q_U(A) = 1_{E_U} is measurable.

Apply the pointwise inequality from Section 2 to S = A(omega). Taking expectations and using linearity for a finite sum of bounded random variables gives

    k E[tau(A)] >= sum_{U in G} E[q_U(A)]
                       = sum_{U in G} P(E_U)
                      >= N p.

Divide by k > 0 and substitute N/k = (2^d - 1)/(2^r - 1) from Section 1 to obtain the claimed inequality.

All arguments apply without independence, without a uniform distribution on subsets, without a finite underlying probability space, and without graph structure or coefficient-sign assumptions. The cases p = 0, p = 1, and r = d are included without modification. This proves exactly the stated auxiliary theorem and makes no assertion about the Levine game value.

````

## Source 21: CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/CONTRACT_v1.md

Original path: `CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/CONTRACT_v1.md`

SHA256: `69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83`

Original bytes: 1104

````text
# Arbitrary-law subspace theorem

Let d and r be integers satisfying d >= r >= 2. Let V = F_2^d, let V* = V \ {0}, and let t · a = sum_i t_i a_i denote the standard pairing over F_2. For nonzero t in V, define t-perp = {a in V : t · a = 0}.

Let (Omega, F, P) be an arbitrary probability space, and let A assign a subset of V* to every omega in Omega. Assume that for each a in V* the event {omega : a in A(omega)} belongs to F. Let p in [0,1]. Suppose that for every r-dimensional linear subspace U of V,

    P(there exists B subset of A intersect U
      with |B| odd and sum_{b in B} b = 0 in V) >= p.

Define

    tau(A) = min_{t in V*} |A intersect t-perp|.

The conclusion is

    E[tau(A)] >= p (2^d - 1)/(2^r - 1).

The theorem concerns all such d, r, p, probability spaces, and random subsets A. No independence, uniform distribution, finite probability-space assumption, graph structure, coefficient-sign assumption, or common choice of the subset B across different subspaces is imposed. The conclusion is only this auxiliary inequality; it asserts no game value or consequence for a game.

````

## Source 22: CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/PROMOTED_STATEMENT_v1.md

Original path: `CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/PROMOTED_STATEMENT_v1.md`

SHA256: `69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83`

Original bytes: 1104

````text
# Arbitrary-law subspace theorem

Let d and r be integers satisfying d >= r >= 2. Let V = F_2^d, let V* = V \ {0}, and let t · a = sum_i t_i a_i denote the standard pairing over F_2. For nonzero t in V, define t-perp = {a in V : t · a = 0}.

Let (Omega, F, P) be an arbitrary probability space, and let A assign a subset of V* to every omega in Omega. Assume that for each a in V* the event {omega : a in A(omega)} belongs to F. Let p in [0,1]. Suppose that for every r-dimensional linear subspace U of V,

    P(there exists B subset of A intersect U
      with |B| odd and sum_{b in B} b = 0 in V) >= p.

Define

    tau(A) = min_{t in V*} |A intersect t-perp|.

The conclusion is

    E[tau(A)] >= p (2^d - 1)/(2^r - 1).

The theorem concerns all such d, r, p, probability spaces, and random subsets A. No independence, uniform distribution, finite probability-space assumption, graph structure, coefficient-sign assumption, or common choice of the subset B across different subspaces is imposed. The conclusion is only this auxiliary inequality; it asserts no game value or consequence for a game.

````

## Source 23: CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/PROOF_v1.md

Original path: `CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/PROOF_v1.md`

SHA256: `e8c928a1c9ad1a5f0de04d45f41af1f1c766ddf1fa7be59d4f136a1eda8aa635`

Original bytes: 10509

````text
# Rank-four source combination: complete modular proof v1

Status: candidate only; no verification, promotion, or numerical game consequence is claimed.

## Premise boundary

The only imported mathematical results are the exact six contracts reproduced unchanged in DEPENDENCIES. Their full source paths and SHA256 hashes appear in AUTHOR_INPUT_MANIFEST_v1.md. EVIDENCE/GRAPH_SOURCE_ADMISSION/ADMISSION_v1.md and the parent's P0026 authorization admit these exact statements as promoted premises despite their unchanged historical candidate headers. We use only their explicit conclusions on their explicit domains. In particular, no connected combination theorem, disconnected extension, or odd-zero-sum equivalence is imported.

Write V = F_2^4 and Q_z = {a in V: a dot z = 1} for nonzero z. All graph edges below remain separate objects, even when endpoints coincide across distinct edges.

## 1. The pointwise odd-zero-sum equivalence

We prove the following directly for every subset A of V \ {0}:

A contains an odd-cardinality subset summing to zero if and only if A is contained in no Q_z with z nonzero.

If A is contained in Q_z and S is any subset of A summing to zero, linearity of the dot product gives

0 = (sum_{a in S} a) dot z = sum_{a in S} (a dot z) = |S| modulo 2.

Thus S cannot be odd.

Conversely, suppose A contains no odd zero-sum subset. If A is empty it is contained in every Q_z, so the desired converse holds. Assume A is nonempty. For any x in the linear span H of A, choose coefficients c_a in F_2 with x = sum_{a in A} c_a a, and define f(x) = sum_{a in A} c_a. This is well-defined: if c and d represent the same x, then the subset with coefficients c_a+d_a = 1 has vector sum zero. Its cardinality is even by hypothesis, so sum_a c_a = sum_a d_a. Addition of coefficient vectors shows that f is linear. For every a in A its one-term representation gives f(a) = 1.

Extend f to a linear functional F on V as follows. Choose a basis of H by successively retaining vectors that are outside the span of those already retained. Adjoin vectors outside the current span until the resulting list spans V. Give each newly adjoined basis vector value zero and keep f's values on the basis of H; linear extension defines F on V and agrees with f on H. With s_1,...,s_4 the standard coordinate vectors, set z = (F(s_1),...,F(s_4)). For every x, expanding x in these coordinate vectors gives F(x) = x dot z. Since A is nonempty and F(a) = 1 on A, F is not the zero functional and z is nonzero. Therefore A is contained in Q_z. This proves both directions, including the empty-set case.

The construction just given proves the needed linear-functional assertion directly; no additional source theorem is being assumed.

## 2. Removing unused vertices without changing the probability

Start with a graph G as in the contract. Let W be its set of vertices incident to at least one edge, and let G_0 be the graph on W with exactly the same edge objects and labels. All edge endpoints are in W. The restrictions of independent fair bits on B to W are still independent and fair: for every specified assignment on W there are exactly 2^{|B|-|W|} extensions to B. Every edge activity indicator depends only on that restriction. Consequently the full joint distribution of the fifteen labelled edge indicators, and hence of the active-label set, is identical for G and G_0. Since there are fifteen edges, W is nonempty. Every component of G_0 has an edge and at least two vertices.

## 3. A connected replacement preserving the full joint cut law

Let the vertex sets of the connected components of G_0 be W_1,...,W_k. Choose a root r_i in each W_i. Construct H by identifying precisely these k roots to one vertex r and making no other identifications. Formally, H has vertex set

{r} disjoint union the sets W_i \ {r_i},

and an edge object of G_0 is given the endpoints obtained by replacing r_i by r within its own component. Keep its label and, if supplied, its corresponding endpoint orientation. Thus H has fifteen edge objects and the identical bijection onto V \ {0}.

There are no loops: an original edge has distinct endpoints in one component, and the vertex map restricted to that component is injective. Each image component is connected and contains r, so H is connected. Every remaining nonroot vertex is incident to an edge, and r is incident to an edge because each original root was nonisolated. Thus H has no isolated vertices. Its vertex count is

C = 1 + sum_i (|W_i|-1) = |W|-k+1.

This construction also preserves the number m of distinct unordered endpoint pairs. Within a component the vertex map is injective, so two endpoint pairs have the same image exactly when they were the same pair. Between different components a coincident image pair would have to have both its vertices in the intersection of the two image vertex sets, which is {r}. That would be a loop and has already been excluded. Thus no new endpoint-pair coincidence is introduced. Parallel edges remain exactly the originally parallel edge objects.

We now prove equality of the full joint edge-cut distributions, rather than merely equality of individual edge marginals. In G_0 let epsilon be the original independent fair vertex bits. Define, for every nonroot v in W_i,

x_v = epsilon_v + epsilon_{r_i},

and set x_{r_i}=0 for purposes of formulas. The mapping from all epsilon bits to the tuple consisting of the k bits epsilon_{r_i} and all |W|-k nonroot bits x_v is a bijection of binary assignment sets: its inverse is epsilon_v = x_v + epsilon_{r_i}. Therefore all coordinates of this tuple are independent and fair. In particular, the entire vector (x_v) over all nonroot vertices is uniform on F_2^{|W|-k}, jointly across different components.

Adjoin one independent fair bit t. Define bits eta on H by eta_r = t and eta_v = t+x_v at every nonroot vertex. The map (t,(x_v)) -> (eta_r,(eta_v)) is again a bijection, with inverse t = eta_r and x_v = eta_v+eta_r. Since its input is uniform on F_2^C, the eta bits are independent and fair on all vertices of H.

For any edge uv in component W_i, interpret a root endpoint's x value as zero. In the original graph,

epsilon_u+epsilon_v = x_u+x_v,

because the two copies of epsilon_{r_i} cancel. In H its corresponding endpoints have bits t+x_u and t+x_v, whose sum is also x_u+x_v. Thus in this coupling every one of the fifteen labelled edge activity indicators agrees simultaneously. The active-label sets are equal for every outcome of this coupling. Consequently G_0 and H have exactly the same active-label-set law under their respective independent original-vertex-bit models. The shared t creates no forbidden dependence in H: the bijection above proves its vertex bits are independent. We have not conditioned either graph's vertex bits or assumed that the unmodified root-identification map preserves their law.

## 4. Exhaustive connected case coverage

It remains to prove the noncontainment probability bound for H. Let m be its number of distinct unordered endpoint pairs, C its vertex count, and

p = Pr[for every nonzero z in V, D_H is not a subset of Q_z],

where H has the independent fair eta bits established above. Since H has fifteen edge objects, 1 <= m <= 15. The following cases are exhaustive.

### Case 4.1: m <= 13

H is finite, connected, loopless, has fifteen edges with bijective nonzero rank-four labels, and uses independent fair original-vertex bits. The first alternative in INC_DENSE_SUPPORT_v1 applies and gives p >= 3/8. There is no vertex-count restriction needed for this application.

### Case 4.2: m = 14

All hypotheses of INC_SINGLE_DOUBLE_v1 hold: H is finite, connected, loopless, has precisely fifteen edge objects and precisely fourteen distinct unordered endpoint pairs, with the required bijection and independent fair bits. Hence p >= 3/8 for every C.

### Case 4.3: m = 15

There are fifteen distinct endpoint pairs and fifteen edge objects. Therefore no pair is repeated; because loops are excluded, H is simple as an undirected graph. Directions, if supplied, are irrelevant to this undirected graph and to every edge-cut indicator.

If C <= 6, the second alternative in INC_DENSE_SUPPORT_v1 applies and gives p >= 3/8.

If C is 7, 8, or 9, let K count the four-element vertex subsets inducing all six pairs. This is the same quantity in INC_CLIQUE_BOUND_v1 and INC_CLIQUE_PROBABILITY_v1. H is connected, simple, has fifteen edges, and is in their stated vertex-count range. The first contract gives respectively K <= 9, K <= 6, or K <= 5. Applying the second contract with the very same H and labeling yields:

- C = 7: p >= (41-K)/64 >= (41-9)/64 = 32/64 >= 24/64 = 3/8.
- C = 8: p >= (59-K)/128 >= (59-6)/128 = 53/128 >= 48/128 = 3/8.
- C = 9: p >= (120-2K)/256 >= (120-10)/256 = 110/256 >= 96/256 = 3/8.

If C = 10, H satisfies INC_RANK_NINE_TREE_v1: it is connected and loopless with ten vertices, fifteen edges, and at least fourteen represented endpoint pairs (indeed fifteen), with the required labeling and independent bits. Hence p >= 201/512 >= 192/512 = 3/8.

If C >= 11, H has no isolated vertices, fifteen edges, and at least fourteen endpoint pairs. Its number of components is one, so C-1 >= 10. These are exactly the relevant graph hypotheses of INC_SPARSE_SHORT_CYCLES_v1; the labeling and bit-law hypotheses also hold. Therefore p >= 13/32 >= 12/32 = 3/8.

Every possible integer C falls in exactly one of the displayed vertex-count ranges in Case 4.3. Thus every possible H satisfies p >= 3/8.

## 5. Conclusion in the original scope

Sections 2 and 3 show that the original graph G and the connected replacement H have identical laws for their full active-label sets. Section 4 therefore gives

Pr_G[for every nonzero z, D(epsilon) is not a subset of Q_z] >= 3/8

under the original independent fair bits on all vertices of B, including unused ones. Apply the pointwise equivalence of Section 1 to A = D(epsilon) for each assignment. Its event is exactly the existence of an odd zero-sum subset, so that event has the same probability and the same lower bound.

Orientations do not enter any definition except as optional decorations: epsilon_u+epsilon_v is symmetric in its endpoints. All constructions retain edge objects and their distinct labels, and all allowed disconnected graphs, parallel edges, and unused vertices have been addressed. This proves the entire contract from exactly the six authorized premises. No conclusion outside that contract is asserted.

````

## Source 24: CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/CONTRACT_v1.md

Original path: `CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/CONTRACT_v1.md`

SHA256: `6dbf17fc9f2b87f2deda8f5df2c456c0523b98513fc7fca928b336c468900334`

Original bytes: 2091

````text
# Rank-four source combination: theorem contract v1

Status: candidate only. This contract makes no verification or promotion claim.

Let V = F_2^4, with addition and the standard dot product over F_2. Let G = (B,E) be any finite loopless multigraph with exactly fifteen edge objects. The vertex set B may contain isolated vertices, G need not be connected, and distinct edge objects may have the same unordered endpoint pair. Let ell: E -> V \ {0} be any bijection. Each edge may also be given either orientation, without restriction.

Assign independent uniform bits epsilon_b in F_2 to all original vertices b in B. For each edge object e with distinct endpoints u_e,v_e, call e active when epsilon_{u_e} + epsilon_{v_e} = 1. Define

D(epsilon) = {ell(e): e in E is active}.

An odd zero-sum subset means a subset S of D(epsilon) with odd cardinality and sum_{a in S} a = 0 in V. Then

Pr_epsilon[there exists an odd zero-sum subset of D(epsilon)] >= 3/8.

In addition, for every bit assignment epsilon, the existence of such a subset is equivalent to D(epsilon) being contained in none of the sets

Q_z = {a in V: a dot z = 1}, for z in V \ {0}.

Consequently,

Pr_epsilon[for every nonzero z in V, D(epsilon) is not a subset of Q_z] >= 3/8.

Both probabilities are under the independent fair bits on all original vertices, with no conditioning or replacement probability model. Empty D(epsilon) does not satisfy either event. All assertions hold for every graph and bijection specified above, including every choice of orientations and every number of unused vertices.

Authorized mathematical premises are exactly the six unchanged contracts copied into DEPENDENCIES: INC_SINGLE_DOUBLE_v1, INC_DENSE_SUPPORT_v1, INC_SPARSE_SHORT_CYCLES_v1, INC_RANK_NINE_TREE_v1, INC_CLIQUE_BOUND_v1, and INC_CLIQUE_PROBABILITY_v1. Their use is authorized by EVIDENCE/GRAPH_SOURCE_ADMISSION/ADMISSION_v1.md and the parent's P0026 premise authorization. Their historical candidate headers are preserved and do not replace that explicit admission. No other inherited mathematical statement is a premise.

````

## Source 25: CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/PROMOTED_STATEMENT_v1.md

Original path: `CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/PROMOTED_STATEMENT_v1.md`

SHA256: `6dbf17fc9f2b87f2deda8f5df2c456c0523b98513fc7fca928b336c468900334`

Original bytes: 2091

````text
# Rank-four source combination: theorem contract v1

Status: candidate only. This contract makes no verification or promotion claim.

Let V = F_2^4, with addition and the standard dot product over F_2. Let G = (B,E) be any finite loopless multigraph with exactly fifteen edge objects. The vertex set B may contain isolated vertices, G need not be connected, and distinct edge objects may have the same unordered endpoint pair. Let ell: E -> V \ {0} be any bijection. Each edge may also be given either orientation, without restriction.

Assign independent uniform bits epsilon_b in F_2 to all original vertices b in B. For each edge object e with distinct endpoints u_e,v_e, call e active when epsilon_{u_e} + epsilon_{v_e} = 1. Define

D(epsilon) = {ell(e): e in E is active}.

An odd zero-sum subset means a subset S of D(epsilon) with odd cardinality and sum_{a in S} a = 0 in V. Then

Pr_epsilon[there exists an odd zero-sum subset of D(epsilon)] >= 3/8.

In addition, for every bit assignment epsilon, the existence of such a subset is equivalent to D(epsilon) being contained in none of the sets

Q_z = {a in V: a dot z = 1}, for z in V \ {0}.

Consequently,

Pr_epsilon[for every nonzero z in V, D(epsilon) is not a subset of Q_z] >= 3/8.

Both probabilities are under the independent fair bits on all original vertices, with no conditioning or replacement probability model. Empty D(epsilon) does not satisfy either event. All assertions hold for every graph and bijection specified above, including every choice of orientations and every number of unused vertices.

Authorized mathematical premises are exactly the six unchanged contracts copied into DEPENDENCIES: INC_SINGLE_DOUBLE_v1, INC_DENSE_SUPPORT_v1, INC_SPARSE_SHORT_CYCLES_v1, INC_RANK_NINE_TREE_v1, INC_CLIQUE_BOUND_v1, and INC_CLIQUE_PROBABILITY_v1. Their use is authorized by EVIDENCE/GRAPH_SOURCE_ADMISSION/ADMISSION_v1.md and the parent's P0026 premise authorization. Their historical candidate headers are preserved and do not replace that explicit admission. No other inherited mathematical statement is a premise.

````

## Source 26: EVIDENCE/UPPER_BOUND_AUDIT/ADMITTED_E4_STATEMENT_v1.md

Original path: `EVIDENCE/UPPER_BOUND_AUDIT/ADMITTED_E4_STATEMENT_v1.md`

SHA256: `7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc`

Original bytes: 3407

````text
# E4-SOURCE v1 — exact admitted source interface

Status: promoted, inherited unchanged from FINAL-ASSEMBLY-001 v1, restricted here to its all-separated upper conclusion. This is an admission of an existing recorded promotion, not a new proof, fresh replay, fresh reconstruction or outside-family review.

Let J=(F_2^4 minus {0}) x F_2. For every partition pi of all thirty labelled tokens into nonempty classes, assume (a,0) and (a,1) lie in different classes for each nonzero a. Assign one independent uniform bit e_c to each actual class, shared by all occurrences of that class. Set L_(a,b)(x)=(a dot x+b mod2), interpreted as an integer bit. Then

A_4(pi) = E_e max_{x in F_2^4} sum_{(a,b) in J} L_(a,b)(x)e_{c_pi(a,b)} <= 171/16.

All sixteen rows, every class count from two through thirty, disconnected class graphs, repeated edges, all orientations and identifications are included. No equality classification, strategy realization, lower witness, game transfer or numerical improvement is part of this admitted interface.

Exact source proof: EVIDENCE/UPPER_BOUND_AUDIT/REPOSITORY/CANDIDATES/FINAL_ASSEMBLY_v1/CANDIDATE_PROOF_v1.md, SHA256 beba89e10579a1a1bf81417d1f64f22b24cfff5734f3710e43d06114fcc11c5f, Section7 first paragraph using Sections3–6.
Source contract SHA256 a92b32f97f1c24fdbf37b7312387a216572647f782e93d76a4be300eca200aaf.
Exact historical promotion: REPOSITORY/AUDITS/FINAL_ASSEMBLY_v1/PROMOTION_RECORD_v1.md beneath the same audit directory, SHA256 2dee15d5f93d9611e41e84f5d5bdc2fd424cf8d1a8ac0d9983b95dee9bb2d720.

Recorded effective full cadence: leakage7479a2e6cf4812aa6aa4fd91f9c777b15721504b133dc588524872779ac96fe5; hostile83db259a11e3f3a0fe91eec02b347596a04e3784faea92e3ccf67f289ff25c73; reconstruction14772e0f252f5db8a7e4622c3546376727f580d5d23bf3c02d01c5db3c0a4c7e; comparison9c515e371b3278076ed7d2b24ce0e981694f40647eab91774643e23d500d59f9. Exact full records and input manifests are under CADENCE_SOURCE/AUDITS/FINAL_ASSEMBLY_v1.

Admission review: SOURCE_ADMISSION_REVIEW_v1.md SHA256 4cca6e740bff238fb65ecb3d3d92b88b8cdcffe111fd69c33f36ff0d771499ab. It records the current r6 applicability review, full read/exposure manifest, all32 final bindings, all80 lower audit bindings and30 proof/contract hashes. Prior source retrieval and cadence evidence: SOURCE_AUDIT_v1.md and CADENCE_IMPORT_AUDIT_v1.md, with their exact manifests.

Dependencies inherited from the same source proof: D-CATALOG, D-SEEDS, D-LOW, D-COMP and D-SHARP, plus D-LOW's six graph premises. No D-NONSEP, D-ATTAIN or D-MATRIX is used for this interface. The exact effective source versions and historical promotions are recorded in the admission review and IMPORT_READINESS_v1.json.

Limitations retained: historical computational correctness and isolated reconstructions are inherited, not rerun here; some older selected-plane separate archival manifests are unavailable, with embedded hashes and full reports retained. The older nonseparated mechanism-comparison limitation is excluded by the narrowed dependency closure. Missing balanced-transfer brief/author manifest likewise does not affect this interface. Historical human attestations are provenance, not a new current outside-family audit. No source bytes are changed. Any substantive defect in this inherited premise requires retraction and dependent-version review; no new proof receives a status beyond its own completed cadence.

````

## Source 27: AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/LEAKAGE_v1.md

Original path: `AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/LEAKAGE_v1.md`

SHA256: `8f1afcbe0f80d2f252fe3ef46480c291b6662ba5cca25e50603be25b6b0e775b`

Original bytes: 7703

````text
# QUANTIZED_UNIVERSAL_BOUND_v1 — isolated leakage audit v1

Date: 2026-10-07 UTC.

## Verdict

PASS for the specified leakage criterion. Read jointly, CONTRACT_v1.md and BRIEF_v1.md contain definitions, quantified scope, exact admitted-premise bindings, requested numerical conclusions, and review/provenance limitations. No unpromoted intermediate claim, derivation step, calculation, proof case, or witness from PROOF_v1.md was found in that reconstruction packet beyond the expressly allowed final conclusions and admitted statements.

This is only a packet-leakage assessment. It does not certify mathematical correctness, independently establish historical premise promotion or provenance, promote this candidate, or certify the campaign target.

## Isolation and input hashes

Only the following eight files were read. No directory listing, team or history inspection, outside source, source proof, other candidate, mathematical execution, or delegation was used. Referenced archival paths and promotion records were not opened. Administrative I/O and SHA256 hashing were used. The four exact adjacent E4/PMT001/QJD001/R3S001 interfaces were treated as the sole authorized promoted premises as directed. Their inherited status wording does not import any other source.

Paths are relative to the campaign root. SHA256 digests identify the exact inputs read.

- STATEMENT.md
  - f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5
- CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PROOF_v1.md
  - 06d575908af99ddfebecd8a74bf9286955e023a8ae2bd08b58c2892adc216557
- CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/CONTRACT_v1.md
  - 549a7cadcf58f467dd97e4e24474fe7f0ff40aa5a9f4cb98cc8b8d97485df400
- CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/BRIEF_v1.md
  - b096ffc1ecedf6c796ab09731ea78cc4ca59dbb4529ad6d133ed7ec3215ffa21
- CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/E4_STATEMENT_v1.md
  - 7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc
- CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/PMT001_STATEMENT_v1.md
  - 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2
- CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/QJD001_STATEMENT_v1.md
  - 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd
- CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/R3S001_STATEMENT_v1.md
  - 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d

The four bindings at CONTRACT lines 26–29 match the adjacent-interface digests. This is a byte-binding observation, not a fresh audit of historical promotion records.

## Evidence: joint contract and brief

1. CONTRACT lines 7–20 define the finite-partition quantities and full measurable game. All evaluation rows, arbitrary token identifications, independent bits on actual classes, and unrestricted measurable strategies describe definitions and quantified scope, not the proof's normalization or reduction. Corresponding permitted definitions occur in PMT001 lines 7–20 and STATEMENT lines 28–36.

2. CONTRACT lines 24–31 identify the four exact premises and exclude other candidates, background bounds, source proofs, probability theorems, strategy realizations, and lower witnesses. The P0033 reference is provenance, not an extra mathematical premise or derivation. Binding an admitted interface does not authorize reading its referenced source files.

3. CONTRACT lines 33–45 expressly require the B_4, B_5, B_6, and infinite-game numerical bounds. They coincide with PROOF equations (4), (5), (6), and (8), at lines 82, 90–91, 97–98, and 130–132. Although the finite-rank bounds also serve as intermediate results in the author's derivation of the infinite-game bound, they are explicitly quantified final outputs of this multi-conclusion contract. The supplied exception for final conclusions therefore applies. Their subtraction terms specify requested numerical endpoints; the packet supplies no recurrence, calculation, or conversion deriving them.

4. CONTRACT lines 47–51 contain exclusions and E4 archival limitations. The limitations are already admitted in E4 lines 19–21 and do not provide a new mathematical route. The package disclaims equality, optimality, a lower witness, and exact-target completion.

5. BRIEF line 3 requests reconstruction or refutation using only the contract definitions and four exact interfaces. BRIEF line 5 prohibits consultation of the author proof and other sources, denies mathematical execution, and withholds promotion/target-completion authority. It adds no lemma, selected parameter, formula, case, witness, or derivation hint that changes the contract-only classification.

## Evidence: proof content withheld from reconstruction packet

The following material remains in PROOF rather than appearing as unpromoted mathematical guidance in CONTRACT plus BRIEF:

- PROOF lines 29–42: S_pi/c_a/F_pi decomposition, simultaneous class-bit complementation, and expected-range normalization (1).
- PROOF lines 46–65: hyperplane counting, restricted-partition construction and joint-law handling, basis/evaluation identification, exact restriction identity (2), and generic decrement formula (3).
- PROOF lines 67–69: the candidate-specific graph identification for applying QJD001 and the order of applying separation. Separation itself is allowed by PMT001 lines 26–28; that does not leak the author's application.
- PROOF lines 73–84: endpoint-token reversal and pointwise coupling between E4's functional and T_pi. The contract requests the B_4 endpoint but omits this argument.
- PROOF lines 88–100: substitutions of QJD001's rank-five and rank-six defect conclusions into the decrement identity and the denominator/cancellation arithmetic. QJD001 lines 45–47 already supply the allowed defect bounds; the packet omits their conversion to normalized losses.
- PROOF lines 104–114: identifying R3S001 with L(3,3/16), choosing r=3, p=3/16, s=6, evaluating the transfer coefficient, and assembling the candidate-specific infinite-tail inequality (7). R3S001 lines 3–13 and PMT001 lines 22 and 34–44 are permitted general premises, not a disclosure of this assembly in the packet.
- PROOF lines 116–128: power comparison, even/odd pairing, geometric-series evaluation, tail lower bound 5/1792, and multiplication yielding the rational tail deduction. The final numerical bound is requested, but this calculation and case pairing are absent.
- PROOF line 138: comparison with 7/20 and elementary estimates for the subtractions. The packet's disclaimer of exact-target completion does not give these calculations.

No equality example or lower-bound witness is exposed by CONTRACT or BRIEF. R3S001 line 11's sharpness assertion is part of the exact admitted interface, not an additional candidate witness.

## Baseline and limitations

STATEMENT lines 9 and 38 require the exact target V_2 = 7/20, including a universal upper bound and explicit lower-bound witness with proof. Lines 15–18 distinguish user-supplied background from admitted dependencies. CONTRACT lines 31 and 49 exclude those background premises and disclaim exact-target completion. This leakage verdict does not alter these obligations.

The first exclusive-write attempt failed because the destination directory was absent and wrote no report. The exact destination directory was then created administratively, and this report was created with exclusive-create mode; no existing file was overwritten.

Result: PASS for isolated leakage against the exact author-proof bytes listed above, with only the four specified interfaces admitted. Correctness, hostile review, independent reconstruction, comparison, and promotion remain outside this audit.

````

## Source 28: AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/HOSTILE_v1.md

Original path: `AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/HOSTILE_v1.md`

SHA256: `40a2c9874f89c5e93815d118d8a35e2c977c71a551bc2497c4c1b2ca8c2d47e9`

Original bytes: 18448

````text
# Hostile audit: QUANTIZED_UNIVERSAL_BOUND v1

Date: 2026-10-07 UTC. Review type: fresh, restricted-input hostile mathematical audit. No promotion is made.

## Decision and exact scope

**PASS** for the exact numerical theorem in CONTRACT_v1.md, SHA256 `549a7cadcf58f467dd97e4e24474fe7f0ff40aa5a9f4cb98cc8b8d97485df400`, as proved by PROOF_v1.md, SHA256 `06d575908af99ddfebecd8a74bf9286955e023a8ae2bd08b58c2892adc216557`, conditional on precisely the four admitted premise interfaces listed below. I found no refutation, missing hypothesis, numerical error, or invalid scope extension in this composition.

**FAIL as completion of S0001**, deliberately not claimed by this package: the upper bound remains strictly above 7/20, and no lower-bound witness is supplied. This does not contradict the modular PASS. This report is not a proof of the admitted interfaces, a verification of historical promotion records, an independent reconstruction deliverable, a separate leakage clearance, or a promotion decision.

All input hashes and exposure details are in HOSTILE_INPUT_MANIFEST_v1.md. The mathematical evidence follows; no mathematical computation, enumeration, optimizer, script, or delegation was used. Arithmetic below was checked symbolically by hand. Shell use was confined to reading/hashing authorized files and writing the two authorized reports.

## 1. Model and quantifier match

The strategy domain, product sigma-algebra, independent fair sign laws, deterministic measurable maps into discrete positive integers, joint winning event, and supremum match STATEMENT.md S0001. Both proof and contract include all measurable infinite strategies, unbounded outputs, null modifications, and nonattainment. They do not substitute a fixed finite-prefix or finite-output subclass.

The finite partition domain is equally explicit: all 2(2^d-1) labelled tokens occur exactly once, every class is nonempty, each actual class has a single independent fair bit, and repeated occurrences retain that bit. Nonseparation is permitted in B_d. Separated partitions are used only after invoking the admitted domination statement of PMT001. This is an upper-bound argument, not a strategy-realization assertion.

The target conclusions are exactly B_4, B_5, B_6 bounds and the stated universal bound on every v(f,g) and on V_2. None asserts optimality or equality.

## 2. Normalization under actual shared-class bits

For each label a, with u=E_[a,0] and v=E_[a,1],

- dot product 0 gives (u+v)/2+(u-v)/2=u;
- dot product 1 gives (u+v)/2-(u-v)/2=v.

Thus T=S+F pointwise, including u=v when the two tokens share a class. Repeated class occurrences do not affect E S=q/2: expectation is linear and each endpoint occurrence has mean 1/2. No edge or summand independence is invoked.

Complementing every actual class bit is a measure-preserving bijection of the original product bit space and sends the entire vector (F(x))_x to its negative. Consequently E max F=-E min F and E range(F)=2 E max F. This establishes A=q/2+E range(F)/2 and a=1/4+E range(F)/(4q), with the displayed factors correct. Independence of S and F is neither asserted nor required.

Adversarial degenerate checks: one class containing every token gives F=0, A=q/2 and a=1/4; any same-label identification simply contributes coefficient zero; an all-zero or all-one class-bit assignment gives F=0 and range zero. The identity survives every one of these cases. The complement argument is an expectation identity, not an assertion that every bit assignment has equal positive and negative extrema.

## 3. Restriction is an actual common partition

Intersecting each original class with (H minus {0}) times F_2 and removing empty intersections gives a genuine complete partition. Distinct surviving original classes cannot become the same nonempty restricted set. Therefore the surviving bits have exactly the required independent fair-class law. Every coefficient at a retained label is the original coefficient. Classes crossing several hyperplanes remain coupled across those hyperplanes, as required for the single random variable R; restrictions are not resampled independently.

There are q=2^d-1 distinct hyperplanes, because nonzero linear functionals over F_2 have no distinct nonzero scalar multiples. Each H has k=2^(d-1)-1 nonzero labels, so its normalization is 4k. The argument works at d=2 as well; d=1 is not used in this restriction formula, avoiding a zero denominator.

The ambient dot product can restrict degenerately to H. This does not invalidate the proof: it never identifies evaluation points with points of H using that restricted form. Instead all ambient x realize every functional on H by extension and nondegeneracy on the full ambient space. After any basis identification of H, its intrinsic rank-(d-1) evaluation set is therefore covered, with repetitions harmless for max, min and range. Zero is retained both intrinsically and ambiently.

Averaging the normalization over q hyperplanes gives

(1/q) sum_H a_(d-1)(pi|H) - a_d(pi)
= [sum_H E range(F_H) - k E range(F)]/(4qk).

All sums and expectations here are finite. The constants cancel exactly. Since every restricted value is at most the all-partition B_(d-1), a uniform lower bound D on E R gives a_d(pi)<=B_(d-1)-D/(4qk). This inequality has the correct direction. No optimizer, common maximizing row, or independent restrictions are needed.

## 4. Graph and orientation interface checks

For a separated partition, actual classes are the vertices and each distinct label a contributes one distinguishable edge object. There are exactly q edges and the label map is a bijection. Separation removes loops, but does not remove parallel edges, disconnected graphs, cross-label identifications, or arbitrary fixed endpoint orientations. All of these are permitted by QJD001. Nonempty actual classes make the constructed graph have no isolated vertices; the premise's allowance of isolated vertices is broader and causes no obstruction.

The orientation from token 0 to token 1 gives c_a=(epsilon_u-epsilon_v)/2 with exactly QJD001's sign and factor. It is fixed before sampling, even when other labels share endpoints. The global and restricted functions, full row sets, hyperplanes, and k in R then match literally. No independent edge-activation law is substituted for the joint vertex-bit law. QJD001 is used only at d=5 and d=6, within d>=4.

An arbitrary nonseparated partition could have R=0 and cannot be assigned the positive QJD001 defect indiscriminately. The proof avoids this failure: PMT001 gives, for each such partition, a separated dominating partition of the same rank. A bound uniform over the latter bounds B_d over all partitions. No simultaneous, compatible choices of these dominating partitions across ranks are required.

## 5. E4 endpoint reversal and base

E4 selects token b=1+a dot x, whereas T selects a dot x. For a target separated rho, define pi by pulling rho back along the token bijection (a,b)->(a,b+1). A whole rho class becomes a whole pi class. This is a bijection of actual classes preserving all cross-label sharing, nonemptiness, and separation. Assign corresponding classes the same bit. The E4 summand selected at b=1+a dot x then reads the rho bit at b+1=a dot x. The two objectives agree for every x and every bit assignment, not merely in expectation or marginal distribution. In particular the equality includes x=0.

Thus E4 supplies the separated A_4 bound 171/16 in the correct convention. PMT001 extends it to all partitions, and normalization gives (171/16)/30=171/480=57/160. The campaign's unverified background upper bound is not used as an assumption.

## 6. Numerical audit and tail indexing

The following checks are exact, without numerical execution:

- Rank 5 has q=31 and k=15; 4qk=1860. Dividing 741/1568 by 1860 gives 247/(1568 times 620)=247/972160.
- Rank 6 has q=63 and k=31; 4qk=7812. Dividing 19/32 by 7812 gives 19/249984.
- The admitted QJD001 numerical expectation values are consistent with its general formula: at rank 5, 279/1568+462/1568=741/1568; at rank 6, 189/672+5/16=399/672=19/32. At rank 4 the unused specialization is 45/336+1/4=43/112.
- Its listed alpha values are also consistent directly with the definition. On intervals between consecutive squares, (ceil(sqrt(j))-1)/(j-1) decreases, so only the largest allowed j in each interval need be considered. Through 7 the candidates are 1/3 and 1/3; through 15 the extra candidates are 1/4 and 3/14; through 31 the extra candidates are 1/5, 1/6 and 1/6. The minima are respectively 1/3, 3/14 and 1/6. This is an arithmetic consistency check, not a reproof of QJD001.
- R3S001's seven-edge probability conclusion is exactly L(3,3/16), including parallel edge occurrences, disconnected components, isolated vertices, and the original independent vertex law. Its separate E tau bound and sharpness witness are unnecessary.
- PMT001 is applied with r=3>=2, p=3/16 in [0,1], s=6>=r, and M the established all-partition rank-6 bound. The coefficient is (3/16)/(4 times 7)=3/448.
- The transfer sum begins at n=s=6. The previous explicit losses already cover ranks 4 to 5 and 5 to 6; the tail's first loss concerns rank 6 to 7. There is no overlap or omitted transition. At d=s the finite sum is empty, as the premise specifies.
- Since 3n/2<=n+ceil(n/2), the reciprocal comparison is in the correct direction. Pairing n=6+2l and n=7+2l gives exponents 9+3l and 11+3l. The comparison sum is (1/512+1/2048)/(1-1/8)=5/1792. Multiplying by 3/448 gives 15/802816. Nonnegative terms justify pairing; convergence of the actual series is also explicitly admitted through PMT001.
- Substituting a lower bound for the positive tail in M minus the tail weakens the upper bound in the correct direction.

Hence all four numerical conclusions of the contract follow. The final number is strictly below 57/160, but strictly above 7/20: the gap before subtraction is 1/160; each subtraction is below 1/1000, and 3/1000<1/160 because 480<1000. This confirms the proof's exclusion of exact-target completion.

## 7. Infinite scope and limiting edge cases

The full-measurable bridge and convergent-tail conclusion are explicit admitted PMT001 conclusions, not reconstructed from finite tests. They apply to exactly the f and g in S0001, including infinitely dependent maps and unbounded ranges. Taking d to infinity in the scalar upper bounds does not require a sequence of maximizing strategies, convergence of strategies, compactness of the strategy space, or attainment of V_2. One can also see the limit step directly: the same V_2 is bounded by every finite partial-tail upper bound, which converges to the displayed infinite-tail bound.

Every individual pair has v(f,g)<=V_2 by the definition of supremum. The event itself is measurable, for example by expressing it as the countable union over i,j of {f(Y)=i,g(X)=j,X_i=1,Y_j=1}. Changing f or g on null sets changes the event only on the corresponding null cylinder. No stopping-time or adaptive-freshness claim is used. These observations match rather than strengthen the admitted bridge.

Zero evaluation row, zero coefficients, inactive edges, empty active sets, components with uniform bits, class sharing, and restricted degenerate dot products have all been checked above. The case of all bits constant has R=0 pointwise and does not contradict QJD001's positive expectation bound; the proof never applies that expectation lower bound pointwise. There is no assertion about rank-1 quantized defects, alpha outside its domain, or a positive r=2 probability. PMT001's p=0 and r=2 general edge cases are not needed to instantiate r=3,p=3/16.

## 8. AC-001 through AC-027 disposition

The PASS designations below mean that the candidate respects the specified safeguard within this restricted audit. They do not certify inaccessible external records or unperformed procedural gates.

- **AC-001: PASS for convention matching; source provenance not independently verified.** S0001 and the contract use identical infinite-game conventions. The external source blob is recorded in S0001 and was not fetched.
- **AC-002: PASS.** S0001 remains the exact frozen target V_2=7/20, without replacement.
- **AC-003: NOT VERIFIED.** No remaining baseline or full campaign protocol outside the authorized checklist and package was read. This audit cannot close that procedural gate.
- **AC-004: FAIL as target completion; correctly excluded.** The modular bound exceeds 7/20 and supplies no lower witness. The candidate claims neither proof nor refutation of S0001.
- **AC-005: PASS.** A stronger numerical upper bound is not presented as exact-target completion. Its infinite scope comes from the admitted bridge, not finite verification.
- **AC-006: NOT CERTIFIED.** This audit has its own complete restricted exposure manifest, but is not the separate leakage-review gate.
- **AC-007: PASS for these exact bytes.** This report supplies the requested hostile audit and explicit adversarial checks.
- **AC-008: NOT PERFORMED as a separate independent reconstruction.** Hand checks in this report do not substitute for that separate deliverable.
- **AC-009: PARTIAL ONLY.** Proof versus contract and S0001 scope were compared here. No independent reconstruction artifact was read, so comparison against that artifact remains open.
- **AC-010: NOT PERFORMED.** No promotion is authorized or made.
- **AC-011: PASS for disclosure.** This is a fresh isolated-context assistant review; no different-model-family or human review is claimed. No team, author defense, prior audit, or source proof was inspected.
- **AC-012: PASS.** E4 is used only for its admitted all-separated rank-4 inequality. Historical records mentioned by that interface are not treated as proof of the universal-game target or opened as extra inputs.
- **AC-013: PASS within scope.** The package remains a candidate. Frozen interfaces retain their wording; no status is silently conferred on them. Historical promotion assertions are inherited provenance, not freshly verified facts.
- **AC-014: PASS at the actual interface level.** Complete labelled token sets and actual restricted common partitions are verified in Sections 2–4 above. No observation triples or finite output-range strategy are substituted. Strategy-coordinate coverage is inherited exactly from PMT001.
- **AC-015: PASS / no new centroid calculation.** The proof uses exact Fourier ranges, not an entrywise substitute for transpose moment pairing. Finite expectations are rearranged only finitely; the infinite tail is scalar and nonnegative. Any game-moment derivation is inside the admitted bridge, not claimed rechecked here.
- **AC-016: PASS / no strategy construction.** The proof defines no partial strategy or stopping-time selection and invokes no freshness assumption. The bridge covers measurable total maps; null modifications are harmless as checked above.
- **AC-017: PASS / not invoked.** No stability inequality, antipodal collision energy, or higher-odd energy term is introduced or discarded.
- **AC-018: PASS.** No computation or finite testing supports a dimension-uniform assertion here. Universal ranks and infinite scope come from explicit universal premises and the exact transfer; no heuristic optimizer or witness is used.
- **AC-019: PASS.** No auxiliary counterexample is asserted to refute the game conjecture. The result's precise numerical scope and failure to settle S0001 are explicit.
- **AC-020: PASS.** Global bit complementation preserves the full shared-class product law; token reversal transports whole classes and gives pointwise objective equality. No marginal-only symmetry is substituted.
- **AC-021: PASS with inherited bridge boundary.** All finite evaluation rows, including zero, are retained. This fact is not conflated with an unused strategy coordinate of zero score. No unrestricted opponent is optimized anew over a restricted coordinate set; that issue belongs to the admitted full-measurable bridge.
- **AC-022: PASS.** There is no conditioning on equal colors or collapsing of distinct independent colors. Restriction preserves actual-class equality exactly. Separation is an admitted domination theorem, not a conditional-law shortcut.
- **AC-023: PASS / no support perturbation.** Zero coefficients are allowed and are not interpreted as zero-mass outputs. No inactive output is deleted or activated in a proposed strategy. Finite class restrictions discard only empty token intersections.
- **AC-024: PASS.** No relaxed field, multiple-action vector, or convexified policy is claimed realizable. Every finite object used is an actual partition and its actual class graph; game transfer is explicitly inherited.
- **AC-025: PASS.** The only symmetries used are the full joint-law complement map and pointwise token reversal. No residual envelope or conditioned law is quotiented by unsupported source symmetry.
- **AC-026: PASS with inherited bridge boundary.** Factors 2 and 4, orientation, normalized dimensions, all-partition hypotheses, and infinite nonattainment scope match. Scalar objective equivalence is used only to import a scalar upper bound, never to claim centroid-matrix transfer.
- **AC-027: PASS / false root-centering assumption absent.** There are no three coarse affine roots or free-mode root sum in the proof. F is a Fourier sum over nonzero labels, but the argument needs only its range and expectation symmetry; it never assumes an arbitrary coarse triple sums to zero or deduces its endpoints straddle zero.

## 9. Inherited limits and final disposition

E4's admitted archival limitations remain limitations: historical computational correctness and isolated reconstructions are inherited, older selected-plane separate manifests may be unavailable, and human attestations are not a fresh outside-family audit. The interface narrows out the stated nonseparated mechanism-comparison limitation; that provenance statement was not independently reopened. PMT001 and R3S001 are admitted as exact interfaces irrespective of retained candidate-style headings. This report does not establish their source proofs or historical status. A substantive defect in any admitted premise invalidates the dependent version and requires review.

Within that explicit boundary, the deduction is sound. Final version-bound decision: **PASS for CONTRACT_v1 from the four frozen admitted interfaces; no promotion; no S0001 completion.**

````

## Source 29: AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/RECONSTRUCTION_v1.md

Original path: `AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/RECONSTRUCTION_v1.md`

SHA256: `725a6fcdffb366aef2ac5fc3326b84991bc7c58c843bf268ee70945ee11fc2fa`

Original bytes: 10761

````text
# Proof-blind independent reconstruction v1

Date: 2026-10-07 UTC.

## Scope and result

This is an independent derivation of the numerical conclusions of CONTRACT_v1.md, conditional on its four exact admitted interfaces. All required conclusions follow. No obstruction was found in this derivation. This report does not evaluate an unseen candidate proof, confer promotion or outside-audit status, establish optimality, supply a lower witness, or resolve the frozen conjecture V_2 = 7/20.

Only the seven files enumerated with SHA256 hashes in RECONSTRUCTION_INPUT_MANIFEST_v1.md were read. The candidate proof, source proofs, audits, registry, failure ledger, histories and other search or team artifacts were not consulted. No mathematical computation was executed, no mathematical search was run, and no work was delegated. The shell was used only to read the authorized inputs, hash those inputs, and write the two authorized output documents. Algebra below is a written derivation.

## 1. Definitions and admitted use

Write q_d = 2^d - 1 and let B_d be the supremum over every complete partition in the contract, with one independent fair bit per actual class. Thus identifications across labels, and initially between the two tokens of one label, are allowed.

The conclusions of PMT001 are admitted here, including separated domination, V_2 ≤ B_d for the full measurable infinite game, and the conditional multiscale series estimate. They are not being re-proved from the two auxiliary inequalities recorded inside that interface. The present package binds the complete PMT001 interface as a premise. The same reading applies to the asserted conclusions of QJD001 and R3S001. No further probability theorem, transfer theorem or graph probability estimate is imported.

## 2. Matching E4's token convention and obtaining the all-partition base

Fix any separated complete partition pi at rank 4. E4 uses the selector L_(a,b)(x) = a·x + b in F_2, interpreted as an integer bit, rather than directly choosing token (a,a·x).

Let pi' be the partition obtained by flipping the second coordinate of every token. More explicitly, its actual class containing (a,b) corresponds bijectively to the pi-class containing (a,1-b). Transport the independent class bits along this bijection. Separation is preserved. At each x exactly the term with b = 1 + a·x has L_(a,b)(x) = 1. Consequently

sum_(a,b) L_(a,b)(x) E_[a,b]_pi'
= sum_a E_[a,1-(1+a·x)]_pi
= sum_a E_[a,a·x]_pi
= T_pi(x,E),

where the second-coordinate arithmetic is in F_2. E4 therefore gives A_4(pi) ≤ 171/16 in precisely the convention of this contract, and for every separated pi.

For any complete partition eta at rank 4, PMT001 supplies a separated pi with A_4(eta) ≤ A_4(pi). Thus A_4(eta) ≤ 171/16 for every complete eta. Since 2q_4 = 30,

B_4 ≤ (171/16)/30 = 57/160.

This is an all-partition bound; no attainment is used.

## 3. Converting a joint range defect into a normalized rank decrement

Fix an integer d ≥ 4 and an arbitrary separated complete partition pi of J_d. Put q = 2^d - 1 and k = 2^(d-1) - 1.

Construct a graph with one vertex for each actual class and one distinguishable edge for each nonzero a, oriented from [a,0]_pi to [a,1]_pi. Separation makes every edge loopless. Parallel edges and disconnected components cause no change. The graph has exactly q edges, bijectively labelled by the nonzero vectors, so QJD001 applies. Set epsilon_C = E_C and

c_a = (epsilon_[a,0] - epsilon_[a,1])/2,
F(x) = sum_a c_a (-1)^(a·x),
C(epsilon) = (1/2) sum_a (epsilon_[a,0] + epsilon_[a,1]).

Term by term,

T_pi(x,epsilon) = C(epsilon) + F(x).

Repeated occurrences of an actual class always use the same epsilon. The expectation of C is q/2, regardless of such repetitions.

Complementing all actual-class bits preserves their joint fair independent law and replaces F by -F. Hence E max_x F = -E min_x F and

A_d(pi) = q/2 + (1/2) E range(F).                         (1)

All quantities are finite; every maximum and minimum is over all x in V_d, including zero.

For every linear hyperplane H of V_d, restrict pi to tokens (a,b) with a in H minus {0}, discarding empty intersections of classes. Different remaining class intersections still correspond to different original actual classes, so their bits are independent and fair. No identification is introduced or removed among retained tokens. The restriction remains separated.

Choose any vector-space isomorphism phi: F_2^(d-1) → H and use it to relabel these tokens. Each functional a ↦ a·x on H occurs as x runs through V_d: any functional on H extends to V_d, and the standard dot product represents every functional on V_d. After phi, these are exactly the row functionals of the rank-(d-1) model. Thus the maximum and minimum over ambient x are exactly the maximum and minimum in that lower-rank model, with possible repeated rows only. Denote the lower-rank partition value by A_H. The same complement argument gives

A_H = k/2 + (1/2) E range(F_H),
A_H ≤ 2k B_(d-1).                                      (2)

There are q distinct linear hyperplanes: each is t-perp for a unique nonzero t over F_2. Summing (2), and using QJD001's definition

R = sum_H range(F_H) - k range(F),

together with (1), gives the exact identity

sum_H A_H = qk/2 + (1/2) E sum_H range(F_H)
          = k A_d(pi) + (1/2) E R.

It follows that

A_d(pi)/(2q) ≤ B_(d-1) - E R/(4qk).                     (3)

If a number r_d is a uniform lower bound for E R in QJD001 at this rank, (3) holds with r_d for every separated pi. PMT001's separated domination then gives it for every complete partition, and taking the supremum yields

B_d ≤ B_(d-1) - r_d/[4(2^d-1)(2^(d-1)-1)].             (4)

This step has no assumption of a maximizing partition or of independent edge activations.

## 4. The exact rank-5 and rank-6 constants

At d = 5, QJD001 states r_5 = 741/1568. Substitution into (4) gives

B_5 ≤ B_4 - (741/1568)/(4·31·15)
    = B_4 - 247/972160.

For the displayed simplification, 4·31·15 = 1860, 1568·620 = 972160, and 741 = 3·247. Combining with Section 2 proves

B_5 ≤ 57/160 - 247/972160.

At d = 6, QJD001 states r_6 = 19/32. Therefore

B_6 ≤ B_5 - (19/32)/(4·63·31)
    = B_5 - 19/249984,

since 32·4·63·31 = 249984. In particular, with

M = 57/160 - 247/972160 - 19/249984,

we have the exact all-partition base bound B_6 ≤ M. These bounds apply to every complete partition at the indicated ranks, because (4) was established on that entire scope.

## 5. Infinite multiscale tail and its rational lower estimate

R3S001's first conclusion asserts, for every permitted graph with seven edges bijectively labelled by F_2^3 minus {0}, that the probability of an odd-cardinality zero-sum subset of active labels is at least 3/16. Its graph model includes the parallel edges, disconnected components and isolated vertices allowed in PMT001, and uses exactly the same independent fair vertex bits and endpoint-disagreement activation rule. It is therefore precisely the hypothesis L(3,3/16) in PMT001. Neither R3S001's sharpness assertion nor its separate tau expectation is needed here.

Apply PMT001 with r = 3, p = 3/16, s = 6 and the real number M above. All conditions hold: p is in [0,1], s ≥ r, and the base bound is over all complete partitions. For every integer d ≥ 6 it gives

B_d ≤ M - (3/448) sum_(n=6)^(d-1) (2^n-1)^(-3/2).

The sum is empty at d = 6. Its admitted infinite conclusion, which explicitly includes all deterministic measurable strategies on the countably infinite product space, gives

V_2 ≤ M - (3/448) S,
S = sum_(n=6)^infinity (2^n-1)^(-3/2).                 (5)

Convergence is part of PMT001. It can also be checked directly: for n ≥ 1, 2^n-1 ≥ 2^(n-1), so the positive summands are bounded above by a convergent geometric sequence of ratio 2^(-3/2).

Here is a purely elementary rational lower estimate sufficient for the contract. Since 2^n-1 < 2^n and sqrt(2) < 3/2, for every integer j ≥ 0,

(2^(6+j)-1)^(-3/2) ≥ 2^(-3(6+j)/2)
                    = (1/512)(1/(2 sqrt(2)))^j
                    ≥ (1/512)(1/3)^j.

Summing finite partial sums and taking their increasing limit gives

S ≥ (1/512) sum_(j=0)^infinity 3^(-j)
  = 3/1024
  ≥ 5/1792.

The last comparison is exact: over denominator 7168 the two fractions are 21/7168 and 20/7168. Consequently

(3/448) S ≥ (3/448)(5/1792) = 15/802816.

Insert this inequality into (5):

V_2 ≤ 57/160 - 247/972160 - 19/249984 - 15/802816.

The tail estimate deliberately suffices for the stated constant; no claim of sharpness is made.

## 6. Quantifiers, exclusions and dependency limits

For each d = 4, 5, 6, every complete partition is covered, regardless of class count, class sizes, cross-label identifications or same-label identifications. Same-label identifications are handled by PMT001's separated domination before the loopless graph application. All row maxima contain zero. Restricted-hyperplane bits retain actual-class equality and independence between distinct classes.

For every deterministic measurable pair f,g: {-1,1}^N → N in the product sigma-algebra, its winning probability is at most V_2 by the defining supremum; PMT001 supplies the upper bound (5) for that same V_2. Hence, individually for every such pair,

v(f,g) ≤ V_2 ≤ 57/160 - 247/972160 - 19/249984 - 15/802816.

No finite-prefix dependence, bounded output range, attainment, or additional regularity is imposed. Null-set changes do not alter the event probability under the frozen conventions. The infinite passage is the admitted full-game PMT001 conclusion, not an unproved restriction of strategies to finite models.

This conditional derivation uses E4 only for its all-separated rank-4 conclusion after the explicit token flip; PMT001 for separated domination, full-game comparison and its series bound; QJD001 for its rank-5 and rank-6 expected defects; and R3S001 for its odd-dependency probability. It does not rely on the user-supplied background bounds in STATEMENT.md, QJD001's equality or sharpness (none asserted), any lower witness, or any source proof.

The historical computational and archival limitations stated in E4 remain inherited unchanged. The provenance hashes recorded inside that interface were not independently checked, and no historical computation or isolated reconstruction was rerun. In particular, this report does not repair unavailable older selected-plane manifests, elevate human attestations into a new outside-family audit, or remove the requirement for dependent review if an admitted premise has a substantive defect. There is no independent gap in the derivation relative to the four admitted interfaces; their validity remains its explicit condition.

````

## Source 30: AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/COMPARISON_v1.md

Original path: `AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/COMPARISON_v1.md`

SHA256: `6607ca550f2e870349589aa9077b13e6e94abc0fdeae4981bed68ef6f5351dc3`

Original bytes: 13958

````text
# Quantized universal upper bound: isolated comparison v1

Date: 2026-10-07 UTC.
Verdict: **PASS**, conditional on the four exact admitted mathematical interfaces, under PROTOCOL_AMENDMENT_EQUIVALENCE_v1.md.

This is an exact-version comparison gate only. It does not promote the candidate, independently validate an admitted source proof, provide an outside-family audit, or resolve the frozen target.

## 1. Version binding and review boundary

The compared candidate is CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PROOF_v1.md, SHA256 06d575908af99ddfebecd8a74bf9286955e023a8ae2bd08b58c2892adc216557. Its contract is SHA256 549a7cadcf58f467dd97e4e24474fe7f0ff40aa5a9f4cb98cc8b8d97485df400. The compared independent reconstruction is AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/RECONSTRUCTION_v1.md, SHA256 725a6fcdffb366aef2ac5fc3326b84991bc7c58c843bf268ee70945ee11fc2fa. The governing amendment is SHA256 bdc20a8d0c1ea5112d1f1ec3e86ddc2ced2281f13ef4724925a5a1523c59a441. All twelve authorized inputs and their hashes are recorded in COMPARISON_INPUT_MANIFEST_v1.md.

I checked the written derivations independently, rather than relying on the reconstruction's assertion of success. No mathematical program, numeric evaluator, search, solver, enumeration, or external source was used. No hostile or leakage audit was read. No source proof, production brief, other candidate, ledger, registry, history, directory listing, or team inspection was consulted. Author and reconstruction exposure claims were inspected as manifest statements, not independently corroborated by inaccessible session records.

The contract admits the complete conclusions of E4, PMT001, QJD001 and R3S001, not merely the auxiliary inequalities printed at the end of PMT001. Both arguments correctly use that admission. Frozen historical wording such as “candidate theorem only” inside an unchanged interface does not change the express admission in this contract. This comparison does not itself verify promotion P0033 or any historical gate.

## 2. Complete object and scope correspondence

- Ambient spaces: contract definitions, candidate Section 1, and reconstruction Sections 1–3 use V_d = F_2^d, nonzero labels V_d*, q_d = 2^d-1, and all 2q_d tokens (a,b). The candidate's auxiliary a_d(pi) is exactly A_d(pi)/(2q_d), the reconstruction's displayed normalized quantity. There is no changed normalization.
- Partitions: every complete partition into nonempty actual classes is included. Same-label endpoint identifications and arbitrary cross-label identifications are allowed initially. Neither argument restricts class sizes or class counts. The separated subclass requires only distinct endpoints for each single label. PMT001's domination transfers estimates from that subclass back to all complete partitions; no loopless graph is assigned to an unseparated partition.
- Randomness: one independent fair integer bit belongs to each distinct actual class. Repeated occurrences use that same bit. Candidate S_pi and reconstruction C(epsilon) are the same half-sum of endpoint bits; c_a and F are identical. Independence of edge activations or different hyperplane restrictions is never assumed.
- Evaluations: every maximum and minimum includes every row x in V_d, including zero. Restriction to H preserves actual-class identities by intersection and removal of empty classes. A basis identification of H with F_2^(d-1) changes labels, not the partition law. Since every functional on H extends to V_d, the ambient evaluations reproduce all intrinsic lower-rank rows with possible repetitions. This proves equality of the relevant ranges, rather than assuming an isometry of the chosen basis.
- Graph objects: for separated partitions the vertices are the actual classes; each distinct nonzero label supplies one distinguishable edge occurrence, oriented from its token-0 class to its token-1 class. Thus there are exactly q_d edges with a bijective label map. Looplessness, fixed orientations, shared vertex bits, possible parallel edges, and disconnected components all agree with QJD001. The absence of isolated vertices in a particular partition graph is harmless because the premise permits them without requiring them.
- Game: both arguments use precisely the frozen independent fair product sign sequences and deterministic measurable maps from {-1,1}^N to discrete N. Infinite-coordinate dependence, unbounded output ranges, null-set invariance, and possible nonattainment are retained. No finite-prefix or finite-range substitute occurs. The universal bound on each pair follows from its membership in the defining supremum, and the universal bound on that supremum comes from the admitted full-measurable PMT001 conclusion.

## 3. Dependency-by-dependency adjudication

### E4

The exact admitted functional selects b = 1 + a dot x, whereas the contract selects b = a dot x. Candidate Section 4 and reconstruction Section 2 both reverse the second token coordinate and transport bits along the resulting actual-class bijection. In F_2, addition by 1 is its own inverse; hence the selected original token is exactly (a,a dot x). This is a pointwise equality for each row and bit assignment and preserves separation. E4's 171/16 bound consequently applies. Division by 2q_4 = 30 gives 171/480 = 57/160. PMT001 extends it to every complete partition. The background upper bound in STATEMENT.md is not used.

### PMT001

Both arguments use its universally quantified separated domination to bound B_4, B_5 and B_6 over all complete partitions. For the infinite tail, both specialize its parameters to r = 3, p = 3/16, s = 6, and M = 57/160 - 247/972160 - 19/249984. Here r >= 2, p belongs to [0,1], s >= r, and the required all-partition base has already been proved. The coefficient is p/[4(2^r-1)] = 3/448. All d >= 6 are covered and the d = 6 sum is empty. The convergent infinite series conclusion directly covers the same full measurable game as the frozen statement. No proof of the admitted bridge is missing from the present argument because the bridge itself is an exact admitted conclusion.

### QJD001

Candidate Section 3 and reconstruction Section 3 identify exactly the oriented coefficients, full-row functions, hyperplanes, and joint range defect R of this interface. Its universal graph hypothesis holds for every separated partition at d >= 4. Only the expected-defect conclusions at d = 5 and d = 6 are used: 741/1568 and 19/32. The pointwise ceiling inequality, alpha values, and d = 4 defect conclusion are available but unnecessary. Not re-proving or using those additional conclusions introduces no extra premise or missing output.

### R3S001

Candidate Section 6 and reconstruction Section 5 use only its P(O) >= 3/16 conclusion. Its universal graph class, exactly seven distinguishable labelled edge occurrences, independent fair actual-vertex bits, disagreement activation, and odd-cardinality zero-sum event coincide with every clause of L(3,3/16). Its separate expectation bound and simultaneous sharpness witness are not required and are not claimed as new outputs. No stronger local probability or independent-edge law is substituted.

All four measured premise hashes agree with the contract and the reconstruction manifest. The author manifest records matching source-copy hashes. Referenced source documents were not read, so equality of the original source files is not newly certified. E4's historical computational, archival, inherited dependency and outside-audit limitations remain intact. Regrouping or this PASS cannot cure a substantive inherited defect.

## 4. Independent correctness check and identity mapping

Candidate Section 2 proves T = S + F, E S = q/2, and E max F = -E min F under global bit complementation. The reconstruction repeats precisely this argument with C in place of S. Uniform independent actual-class bits have complement-invariant law even when many tokens share a class. Consequently

A_d(pi) = q/2 + E range(F)/2,
a_d(pi) = 1/4 + E range(F)/(4q).

The candidate establishes these for every complete partition; the reconstruction uses the separated case needed for its graph argument. This is a narrower intermediate use, not a narrower final theorem. The candidate's nonseparated identity is also correct: equal endpoints simply give c_a = 0.

For q = 2^d-1 and k = 2^(d-1)-1 there are q distinct hyperplanes over F_2, each containing k nonzero labels. Their retained-class laws and evaluation ranges match the lower-rank model as detailed above. Candidate Section 3 obtains

(1/q) sum_H a_(d-1)(pi|H) - a_d(pi) = E R/(4qk).

Reconstruction Section 3 obtains

sum_H A_H = k A_d(pi) + E R/2.

These are the same identity: A_H = 2k a_(d-1)(pi|H), and division of the latter identity by 2qk gives the former. Since every a_(d-1)(pi|H) <= B_(d-1), both imply

a_d(pi) <= B_(d-1) - E R/(4qk).

A uniform defect bound on separated partitions, followed by separated domination and a supremum, gives the identical all-partition rank decrement. No maximizing partition or independence across H is needed. All operations concern finite sums and bounded random quantities.

At rank 5 the denominator is 4·31·15 = 1860. Thus (741/1568)/1860 = 247/(1568·620) = 247/972160. At rank 6 it is 4·63·31 = 7812, so (19/32)/7812 = 19/249984. These exact written simplifications and the subtraction directions are correct. Combining them with E4 yields the same M in both arguments.

The infinite transfer in both arguments gives V_2 <= M - (3/448)S, where S is the series starting at n = 6. The reconstruction's optional convergence check is valid because 2^n-1 >= 2^(n-1) for n >= 1, giving a summable upper majorant. This does not substitute a new bridge for PMT001.

For its tail estimate, the candidate compares each term with 2^(-n-ceil(n/2)), pairs consecutive even and odd indices, and obtains S >= (1/512 + 1/2048)/(1-1/8) = 5/1792. The exponent comparison has the correct direction because n + ceil(n/2) >= 3n/2.

The reconstruction instead uses sqrt(2) < 3/2, so 1/(2sqrt(2)) > 1/3. The n = 6+j summand is at least (1/512)(1/3)^j. Hence S >= 3/1024. This exceeds 5/1792 because their common-denominator numerators are 21 and 20 over 7168. Its weakening to the required estimate is legitimate. Multiplication by the positive coefficient 3/448 gives 15/802816; subtracting this lower tail loss from M is the correct upper-bound direction. No numerical approximation or unjustified infinite interchange is involved; nonnegative partial sums and geometric limits suffice.

## 5. Central mechanism under the amendment

**Mechanism verdict: equivalent, PASS.** Both arguments are centered on the same joint-defect-to-normalized-rank-decrement identity, exact rank-5/rank-6 QJD001 losses, and PMT001 transfer with the R3S001 rank-three hypothesis. Both reconcile E4 by the same endpoint involution and preserve actual-class dependence and the full infinite-game scope.

Reversing the order of the base-bound and normalization discussions, renaming S as C, and writing the restriction identity in unnormalized rather than normalized form are exact reorganizations. The reconstruction's stronger elementary geometric estimate is a local replacement proving the same required intermediate tail lower bound. It is not a genuinely different central claim, new graph mechanism, or bypass of the candidate's novel rank-loss assembly. Every substantive quantized rank loss and the final measurable-game bridge remain indispensable steps in the reconstruction. The amendment expressly allows equivalent reorganizations, so identical termwise tail bookkeeping is not required.

This comparison concerns one candidate and its reconstruction, not two distinct candidate packages. It creates no candidate merge or cross-candidate group manifest and makes no unsupported novelty comparison with unavailable candidates. The four shared interfaces are already explicitly version-bound dependencies. Neither presentation silently adopts an unproved shared lemma from another unadmitted source.

## 6. Required-output checklist and frozen-target comparison

1. B_4 <= 57/160: candidate (4), reconstruction Section 2; proved for all complete partitions.
2. B_5 <= 57/160 - 247/972160: candidate (5), reconstruction Section 4; identical constant and scope.
3. B_6 <= 57/160 - 247/972160 - 19/249984: candidate (6), reconstruction Section 4; identical all-partition base.
4. Every measurable pair satisfies v(f,g) <= V_2 <= 57/160 - 247/972160 - 19/249984 - 15/802816: candidate (8), reconstruction Sections 5–6; identical full infinite scope and bound.
5. No attainment, finite-prefix, output-range, or extra regularity hypothesis: absent from both, as required.
6. Exclusions and limitations: neither argument claims an equality classification, optimum, lower witness, source-proof replay, outside-family audit, or target completion. All four admitted dependencies and E4's inherited limits are retained.

The frozen target is V_2 = 7/20 and requires both an upper bound at that value and a lower witness. This candidate provides neither completion obligation. Its bound remains above 7/20: the original gap is 1/160; each positive subtraction is less than 1/1000, and their sum is less than 3/1000 < 1/160. Its strict improvement on the admitted 57/160 bound is valid but insufficient for the target. This limited scope is explicit in the contract and reconstruction; it is not an illicit target replacement.

## Final adjudication

PASS for the exact candidate proof, contract and reconstruction versions bound above: reconstruction correctness, hypotheses, quantifiers, actual objects, dependency use, numerical outputs, and amended mechanism equivalence all match. No independent mathematical defect was found relative to the four admitted interfaces. No other review gate or promotion is inferred. Any edit to the bound inputs, or substantive defect in an inherited premise, requires the appropriate fresh version-bound review.

````

## Source 31: AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/HOSTILE_INPUT_MANIFEST_v1.md

Original path: `AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/HOSTILE_INPUT_MANIFEST_v1.md`

SHA256: `898fdcf51adc2607c509952b915938ceb492e22d715ef647317936f32815414e`

Original bytes: 3717

````text
# Hostile input manifest: QUANTIZED_UNIVERSAL_BOUND v1

Date: 2026-10-07 UTC. Work root: `/workspace/scratch/460af07d77b1/levine_campaign`.

## Exact authorized mathematical inputs read

All eight files below were read. SHA256 values were obtained by sha256sum on these files, not copied solely from their textual declarations. The supplied proof, contract, and r6 checklist bindings matched. All four premise hashes matched the contract bindings.

1. `STATEMENT.md` — frozen S0001 — `f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5`
2. `AUDIT_CHECKLIST.md` — through r6 — `4210b558e7c438a1414db321ad4ef7f1e0359836bff6a74e99cfa9a2d50b42dd`
3. `CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PROOF_v1.md` — v1 — `06d575908af99ddfebecd8a74bf9286955e023a8ae2bd08b58c2892adc216557`
4. `CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/CONTRACT_v1.md` — v1 — `549a7cadcf58f467dd97e4e24474fe7f0ff40aa5a9f4cb98cc8b8d97485df400`
5. `CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/E4_STATEMENT_v1.md` — v1 — `7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc`
6. `CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/PMT001_STATEMENT_v1.md` — v1 — `0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2`
7. `CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/QJD001_STATEMENT_v1.md` — v1 — `7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd`
8. `CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/R3S001_STATEMENT_v1.md` — v1 — `5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d`

The first combined read was output-truncated, so the proof was reread in full separately and the checklist, contract, and four interfaces were reread together with an adequate output budget. The entire statement was visible in the first read. No missing proof text was inferred from its title or hash.

## Isolation and method

The assignment supplied the paths, three expected hashes, review requirements, and write destinations. No author defense, brief, prior review, reconstruction, source proof, history, other directory contents, team inspection, web source, memory note, or outside mathematical artifact was accessed. References and embedded archival hashes appearing inside E4 were encountered only as text of that admitted interface; their targets were not read. The report's conditional verdict does not certify them.

This worker received a fresh restricted task context. No different-model-family independence is asserted. No mathematical execution or delegation occurred. The only executed utilities were file-reading/hashing and report-writing operations. All numerical and logical checks were manual reasoning over the listed inputs. The only writes were the two authorized output files below; candidate and premise files were not changed.

## Outputs and version-bound decision

- `AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/HOSTILE_v1.md`
- `AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/HOSTILE_INPUT_MANIFEST_v1.md`

Decision: **PASS** for the exact contract/proof hashes above, conditional on exactly the four bound admitted interfaces. Evidence: pointwise normalization; preservation of actual common class bits on restriction; full dual-row coverage; correct graph orientations and separated-domain application; pointwise E4 token reversal; exact rank-loss arithmetic; exact R3S001-to-PMT001 hypothesis match; correctly indexed convergent tail; correct measurable infinite-game quantifiers. HOSTILE_v1.md records all AC-001 through AC-027 dispositions and edge cases.

Decision as campaign target completion: **FAIL / not claimed**. The bound is strictly above 7/20 and there is no lower witness. No promotion or other unperformed review gate is certified.

````

## Source 32: AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md

Original path: `AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md`

SHA256: `3f1a5ca42016ee66ba0359cabc5e0c90a391e4dc58f46ddbbd047e876e99d6d5`

Original bytes: 4172

````text
# Reconstruction input and isolation manifest v1

Date: 2026-10-07 UTC.
Role: fresh proof-blind independent reconstruction worker.
Root: /workspace/scratch/460af07d77b1/levine_campaign.

## Exact files read

Every following file was read in full, and its SHA256 was measured using sha256sum. These are the complete filesystem inputs, not a selection.

1. STATEMENT.md
   SHA256: f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5
   Use: frozen target, infinite-game conventions, exclusions. Its user-supplied bounds were not used as mathematical premises.
2. CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/CONTRACT_v1.md
   SHA256: 549a7cadcf58f467dd97e4e24474fe7f0ff40aa5a9f4cb98cc8b8d97485df400
   Use: exact definitions, admitted-premise bindings, required numerical conclusions, limitations. Matches the parent-supplied binding.
3. CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/BRIEF_v1.md
   SHA256: b096ffc1ecedf6c796ab09731ea78cc4ca59dbb4529ad6d133ed7ec3215ffa21
   Use: reconstruction instructions and isolation constraints. Matches the parent-supplied binding.
4. CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/E4_STATEMENT_v1.md
   SHA256: 7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc
   Use: admitted all-separated rank-4 upper bound and inherited limitations. Matches the contract binding.
5. CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/PMT001_STATEMENT_v1.md
   SHA256: 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2
   Use: admitted separated domination, full measurable-game transfer and conditional finite/infinite multiscale estimate. Matches the contract binding.
6. CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/QJD001_STATEMENT_v1.md
   SHA256: 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd
   Use: admitted uniform expected range-defect estimates at ranks 5 and 6. Matches the contract binding.
7. CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/R3S001_STATEMENT_v1.md
   SHA256: 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d
   Use: admitted probability lower bound establishing L(3,3/16). Matches the contract binding.

## Non-file input

The parent's assignment authorized only the above seven files and the two output paths below, required derivation from the exact admitted statements, and prohibited candidate proof exposure, other audits, registry, failure ledger, source proofs, search artifacts, histories, team/directory inspection, mathematical execution and delegation. The environment supplied the root, date, shell and filesystem permissions. No other mathematical content was received.

## Exposure and operation record

- One shell cat operation read exactly the seven authorized files in the order above.
- One sha256sum operation hashed exactly those seven files; hashing was document-integrity work, not mathematical execution.
- A shell write operation created only the two authorized reconstruction documents.
- No directory listings or team inspection were performed.
- No candidate proof, author input manifest, production brief, earlier reconstruction, hostile audit, registry, failure ledger, source proof, source URL, history, search artifact or outside source was opened.
- Embedded source and historical hashes inside E4 were visible because the admitted interface was read, but their referenced files were not opened. They are provenance within that exact hashed input, not additional independently inspected dependencies.
- No browser, web search, external retrieval, mathematical program, solver, numerical experiment, test suite, or delegation was used.
- One short progress message to the parent reported the independently derived rank-decrement identity and the applicable premises. It supplied results outward and introduced no new input.

## Outputs

Only these paths were written:

- AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/RECONSTRUCTION_v1.md
- AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md

The reconstruction is conditional on the exact four admitted interfaces. It gives no verdict on an unseen candidate proof, confers no promotion or outside-audit status, and claims no resolution of V_2 = 7/20.

````

## Source 33: AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/COMPARISON_INPUT_MANIFEST_v1.md

Original path: `AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/COMPARISON_INPUT_MANIFEST_v1.md`

SHA256: `2341f78cfa2f2500ada0595e4dd7c40475c04c9de1fd74a66b6005c87cad00ed`

Original bytes: 4816

````text
# Comparison input and exposure manifest v1

Date: 2026-10-07 UTC.
Role: fresh isolated comparator.
Root: /workspace/scratch/460af07d77b1/levine_campaign.

## Complete filesystem input set

The following twelve files are the complete files read and hashed. SHA256 values were measured with sha256sum; no other path was opened.

1. STATEMENT.md
   f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5
   Frozen target and conventions; background bounds were not admitted premises.
2. PROTOCOL_AMENDMENT_EQUIVALENCE_v1.md
   bdc20a8d0c1ea5112d1f1ec3e86ddc2ced2281f13ef4724925a5a1523c59a441
   Governing equivalence and shared-lemma comparison rules.
3. CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PROOF_v1.md
   06d575908af99ddfebecd8a74bf9286955e023a8ae2bd08b58c2892adc216557
   Exact candidate argument compared.
4. CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/CONTRACT_v1.md
   549a7cadcf58f467dd97e4e24474fe7f0ff40aa5a9f4cb98cc8b8d97485df400
   Definitions, admitted premise bindings, required conclusions and limitations.
5. CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/BRIEF_v1.md
   b096ffc1ecedf6c796ab09731ea78cc4ca59dbb4529ad6d133ed7ec3215ffa21
   Proof-blind reconstruction assignment and boundaries.
6. CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/AUTHOR_INPUT_MANIFEST_v1.md
   93943649b0fbf15b082f49202a1ff78df14bdf17795faa5eeea9ac591ab6164c
   Author's stated exposure and source bindings; referenced files were not opened.
7. CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/E4_STATEMENT_v1.md
   7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc
   Exact admitted rank-four upper interface and inherited limitations.
8. CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/PMT001_STATEMENT_v1.md
   0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2
   Exact admitted separated domination, full-game bridge and multiscale conclusions.
9. CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/QJD001_STATEMENT_v1.md
   7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd
   Exact admitted expected joint defects and graph definitions.
10. CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/R3S001_STATEMENT_v1.md
    5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d
    Exact admitted rank-three probability hypothesis.
11. AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/RECONSTRUCTION_v1.md
    725a6fcdffb366aef2ac5fc3326b84991bc7c58c843bf268ee70945ee11fc2fa
    Exact independent reconstruction compared and checked.
12. AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md
    3f1a5ca42016ee66ba0359cabc5e0c90a391e4dc58f46ddbbd047e876e99d6d5
    Reconstruction's stated isolation and seven input bindings; these bindings match the corresponding measured inputs above.

## Operations and exposure

- The first administrative cat read exactly all twelve authorized files. Its displayed result was truncated in the middle. A second cat reread the contract, brief, author manifest, E4 and PMT001 interfaces to recover the middle material in full. The complete content of every authorized input was thereby available for review.
- One sha256sum operation hashed exactly those twelve paths. Hashing was document-integrity work, not mathematical execution.
- One administrative write operation created only COMPARISON_v1.md and this manifest in the authorized audit directory.
- No mathematical execution, numerical evaluator, solver, search, enumeration, test suite, or web access was used. All algebraic checks were written reasoning.
- No directory or team inspection and no delegation occurred.
- No hostile/leakage reports, other proofs, histories, ledger, registry, source retrieval, production brief, or nonallowlisted files were consulted.
- Embedded source hashes, provenance, historical status statements, and the author/reconstructor descriptions of earlier work were visible in the authorized inputs. Their referenced materials were not opened and their claims were not separately verified.
- The parent supplied the scoped comparator assignment and explicit allowlist. System/session instructions and the environment supplied procedural context, date, shell and permissions. There was no other incoming mathematical result or cross-worker exchange.
- One outward progress message reported the matching central mechanism, the acceptable local tail-estimate difference, and the planned verdict. It introduced no additional input.

## Exclusive outputs and status

Only these two paths were written:

- AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/COMPARISON_v1.md
- AUDITS/QUANTIZED_UNIVERSAL_BOUND_v1/COMPARISON_INPUT_MANIFEST_v1.md

The comparison records PASS conditional on the exact four admitted interfaces. It confers no promotion, outside-family audit, historical replay, other gate verdict, cross-candidate grouping, or resolution of V_2 = 7/20.

````

## Source 34: CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/AUTHOR_INPUT_MANIFEST_v1.md

Original path: `CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1/AUTHOR_INPUT_MANIFEST_v1.md`

SHA256: `93943649b0fbf15b082f49202a1ff78df14bdf17795faa5eeea9ac591ab6164c`

Original bytes: 4508

````text
# Author input manifest v1

2026-10-07. Candidate: QUANTIZED_UNIVERSAL_BOUND_v1. Campaign root for the paths below: /workspace/scratch/460af07d77b1/levine_campaign.

## Assignment and gate

The parent authorized production under ROUTES/MULTISCALE_RANGE_AMPLIFICATION/NEXT_NUMERIC_PRODUCTION_BRIEF_v1.md and supplied that QJD001 v1 was promoted as P0033, binding its promoted interface to SHA256 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd. The interface bytes were read and hashed, and that binding matched. Promotion records were not separately inspected. The assignment made E4, PMT001, QJD001, and R3S001 the sole mathematical premises and prohibited an unpromoted half theorem, mathematical execution, web, delegation, directory/team/history inspection, and extra sources. Those limits were observed.

## Complete read/exposure manifest

The production brief was read first. The only source files read thereafter were its exact five other allowlisted inputs. All six source inputs and their SHA256 values are:

1. ROUTES/MULTISCALE_RANGE_AMPLIFICATION/NEXT_NUMERIC_PRODUCTION_BRIEF_v1.md
   5489eaa6b7061d27c1e06f03d0bc1a7eb7b81af8ca3143268bd1efb42b7208a2
   Role: assignment, allowed-input list, prospective coefficients and requested deliverables. This was author exposure, not an additional mathematical premise.
2. STATEMENT.md
   f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5
   Role: frozen target and infinite-game conventions. Its background numerical bounds were not treated as proved premises.
3. EVIDENCE/UPPER_BOUND_AUDIT/ADMITTED_E4_STATEMENT_v1.md
   7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc
   Role: sole E4 premise; copied unchanged to PREMISES/E4_STATEMENT_v1.md.
4. CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/PROMOTED_STATEMENT_v1.md
   0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2
   Role: sole PMT001 premise; copied unchanged to PREMISES/PMT001_STATEMENT_v1.md.
5. CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/PROMOTED_STATEMENT_v1.md
   7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd
   Role: sole QJD001 premise; copied unchanged to PREMISES/QJD001_STATEMENT_v1.md.
6. CANDIDATES/RANK_THREE_SHARP_DELETION_v1/PROMOTED_STATEMENT_v1.md
   5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d
   Role: sole R3S001 premise; copied unchanged to PREMISES/R3S001_STATEMENT_v1.md.

Only the exact copied statements, not any documents or proofs mentioned inside them, were read. Tool and session instructions and the parent's assignment supplied procedural context; no prior campaign history or other mathematical source was inspected.

## Author work and verification boundary

The prospective numerical result and rank/tail suggestions in the production brief were visible to the author. This package therefore makes no claim of blind author reconstruction. BRIEF_v1.md is a separate zero-hint brief and supplies no derivation identities or intermediate route instructions.

The author derived the expected-range normalization, general restriction identity, preservation of restricted actual-class laws, ambient/intrinsic evaluation equivalence, and endpoint-token reversal internally. Every displayed fraction and the graph, separation, and full-measurable scope bridges were checked analytically before writing. No defect in the proposed coefficients or bridges was found. No comparison against an unavailable older numerical candidate was used as evidence.

Administrative shell operations were limited to reading these inputs, hashing, creating the previously absent candidate directory and its premise subdirectory, exclusively writing new outputs, and verifying the resulting files. There was no mathematical program, numeric evaluator, enumeration, web access, new delegation, directory listing, team inspection, or history inspection. Existing versions and source files were not overwritten.

## Frozen package and status

The four authored deliverables are PROOF_v1.md, CONTRACT_v1.md, BRIEF_v1.md, and this AUTHOR_INPUT_MANIFEST_v1.md. The four unchanged premise copies are listed above. All belong to the new CANDIDATES/QUANTIZED_UNIVERSAL_BOUND_v1 package.

This is a frozen candidate only. No new promotion, independent audit, outside-family review, target completion, or amendment of an earlier candidate is claimed. E4's complete inherited archival limitations remain in force and are reproduced in its unchanged copy and acknowledged in the proof and contract.

````
