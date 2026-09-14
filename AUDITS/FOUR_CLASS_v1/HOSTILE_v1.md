# FOUR_CLASS_v1 — isolated hostile audit v1

Date: 2026-09-11. Auditor: `/root/hostile_fourclass_v1`.

**Exact version-bound verdict: PASS for FOUR-CLASS-001 claim contract v1, proved by CANDIDATE_PROOF_v1.md at the hashes below.** No mathematical defect or missing compatibility argument was found after attempting to refute the normalization, saturation structure, and orientation contradiction.

This verdict concerns only all-separated partitions into exactly four nonempty classes. It is not a proof of the full S-0001 target, an attainment result, a promotion, or an independently audited classification. This auditor is a same-family isolated participant. No status registry was edited. The separate proof-blind reconstruction and its brief were not assessed.

## 1. Actual inputs and isolation

The early record was saved before substantive analysis as `AUDITS/FOUR_CLASS_v1/HOSTILE_v1_INPUTS.md`. The complete mathematical input manifest is:

| Actual input | Read scope | SHA256 |
|---|---|---|
| `STATEMENT.md` | Entire fixed S-0001 statement | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/FOUR_CLASS_v1/CANDIDATE_PROOF_v1.md` | Entire candidate v1 | `98c80e8596b3eeea3256faa57a33d1b684fcb7ff6edfc663200955bdd011ad2a` |
| `CANDIDATES/FOUR_CLASS_v1/CLAIM_CONTRACT_v1.md` | Entire contract v1 | `d582c78554b07e9017e67e38d0f3ad798c68ce655de9feb6343c15f72575a045` |
| `AUDIT_CHECKLIST.md` | Entire file through AC-0004, items AC-001–AC-032 | `ceae2b3ab7a0bab84f1b17416352f9f74dc9aee078bf6745401d9d5c6b77fd9b` |

Other actual context was the parent's audit assignment and system/developer/environment instructions. An initial filename-only discovery exposed paths to other candidate/contract files, but none of their contents was read. No reconstruction brief, other audit, route/search/registry/source content, author defense, promoted mathematical dependency, or web resource was read. Checklist source-route labels were read only as part of the expressly authorized checklist; their referenced documents were not opened. The early input record and this report are auditor outputs, not additional mathematical premises.

Only read/write/hash operations were used. All mathematical counts and checks below were done by paper reasoning. No executable mathematical computation, numerical enumeration, web access, or subagent was used. This report is issued once as v1; corrections require a new version.

## 2. Quantified scope and exact score normalization

The contract quantifies over arbitrary partitions of all thirty original labelled tokens into four nonempty classes, subject only to separating the two tokens at each frequency. The proof starts with precisely that object. Class labels 0,1,2,3 are names; the argument never requires graph connectivity, a simple graph, bounded degree beyond separation, special class sizes, or sharpness. Every frequency retains its original b-orientation in B_ca.

Here is a direct normalization check from S-0001. Let n_c be the number of tokens in class c, let e_c be its independent fair bit, and put epsilon_c=1-2e_c. Since L_(a,0)=(1-chi_a)/2 and L_(a,1)=(1+chi_a)/2, the activated score at row x is

    (1/2) sum_c n_c e_c - (1/2) sum_c e_c q_c(x)
      = (1/2) sum_c n_c e_c + (1/4) F_epsilon(x),
    F_epsilon(x)=sum_c epsilon_c q_c(x).

The second equality uses sum_c q_c=0, which follows columnwise from the actual +1 and -1 endpoint coefficients. The first term is independent of x and has expectation (sum_c n_c)/4=30/4=15/2. Consequently A_4=15/2+(1/4) E max_x F_epsilon(x), with the original sixteen rows including zero.

If S is the set of positive epsilon signs, F_epsilon=2Q_S. Its complementary sign state contributes -2Q_S. The sum of the two maxima is 2R_S; dividing by the sixteen equally likely sign states gives R_S/8 for each complementary pair. There are four singleton/triple pairs, three balanced pairs represented by 01,02,03, and the zero-contributing empty/full pair. Thus equation (1) is exactly

    E max_x F_epsilon(x)=(1/8) sum_(S in K) R_S,
    A_4=15/2+(1/32) sum_(S in K) R_S.

No maximum has been moved through a sum or expectation. No probability law has been weakened to pairwise independence. All sixteen original class-sign assignments, including zero/full activation and single-class activation, are covered.

## 3. Singleton bound and saturation checked term by term

A nonempty separated class has a nonzero coefficient B_ca for at least one frequency and cannot have cancellations within a frequency. Orthogonality of the sixteen characters gives (1/16) sum_x q_c(x) chi_a(x)=B_ca for nonzero a, while q_c has mean zero. Thus q_c cannot be constant. Its chosen maximum and minimum rows are distinct, so every d_c=x_c+y_c is nonzero.

At frequency a the contribution to half the singleton range sum is the sum of B_ca chi_a(x_c) over classes with a dot d_c=1. There are at most two nonzero summands, each at most 1. Therefore its value is at most the number of active actual endpoints, which is at most min(2,m(a)). Both inequalities have nonnegative slack separately at every frequency. This justifies (2), including its later equality implications.

The rank/image calculation checks as follows. The linear image W has 2^r words, each with 2^(4-r) preimages. The zero frequency may be included because its contribution is zero. For r<=2 the nonzero image fibers occupy at most 12 of the 16 frequencies, giving at most 24. For r=4, Hamming weights 1,2,3,4 occur 4,6,4,1 times, giving 4+12+8+2=26. For r=3 the unique nonzero relation vector cannot have weight 1 because that would force one d_c=0. After naming the affected coordinates, the capped-weight sums on W are:

* Weight-2 relation: 0+1+1+2+2+2+2+2=12.
* Weight-3 relation: 0+1+2+2+2+2+2+2=13.
* Weight-4 relation: 0+6(2)+2=14.

Each sum is doubled by the fiber size, so the maximum is 28, uniquely in the rank-3, weight-4 case. The singleton range sum is therefore at most 56. Achieving 56 forces both that case and zero slack at every frequency in (2); it is not merely equality after cancellation of positive and negative errors.

The image is then the even-parity subspace, and the only coefficient relation among d_0,d_1,d_2,d_3 is their sum. Its frequency kernel contains 0 and one nonzero a_0. The six weight-2 image words each have two distinct nonzero preimages, for twelve distinct frequencies total. At each such frequency, equality requires both actual endpoints to be exactly the two indicated classes and requires both signed terms to equal +1. Accordingly B_ca=chi_a(x_c), B_da=chi_a(x_d), and a dot (x_c+x_d)=1. This verifies (3) with actual endpoint orientations.

The remaining three frequencies are the nonzero kernel element and the two preimages of 1111. Their edges can be left unrestricted for this upper-bound argument. Saturation may impose additional orientation restrictions on them, but discarding those restrictions only enlarges the objects under consideration and does not invalidate any subsequent bound.

## 4. Balanced ranges, support uniqueness, and oriented parity

For any class subset, separation makes each Fourier coefficient of Q_S belong to {-1,0,1}. A nonzero row-difference direction z selects exactly eight frequencies, and its difference is twice a sum of eight terms bounded by 1. Hence every balanced range is at most 16. All ranges are even integers because all row differences are sums of integer multiples of 2. Thus a singleton sum strictly below 56 is at most 54, yielding total at most 102 without a saturation analysis.

In the singleton equality case, z_S=sum_(c in S)d_c is nonzero for each balanced S: a two-element relation is forbidden by the unique four-element relation. Each of the four crossing class pairs has two forced frequencies, so there are exactly eight distinct forced crossing frequencies. At any forced frequency, a dot z_S is the parity of how many of its two indicated endpoints lie in S. Therefore precisely the crossing frequencies satisfy a dot z_S=1. The four forced noncrossing frequencies and all three remaining frequencies have dot product 0. This proves, with multiplicities and labels accounted for, that the forced crossing set is the entire affine eight-set B_S.

The coefficient support of Q_S contains that eight-set and can contain at most three further frequencies. If R_S=16 is attained by rows with difference z, all eight frequencies in {a:a dot z=1} must have nonzero coefficient and positive aligned contribution at the maximum row. If z differs from z_S, the two nonzero normals are linearly independent over F_2, so the two equations with right side 1 have exactly four common solutions. This requires four additional support frequencies outside B_S, contradicting the available three. Thus the attained direction is z_S. No zero-frequency exception occurs, since either equation has right side 1.

A linear right inverse sigma exists by taking preimages of a basis of W. Since (3) holds for every frequency in every forced pair, it holds for the representatives a_cd=sigma(e_c+e_d), regardless of the chosen inverse. These are actual nonzero frequencies, not formal unlabeled edges. Linearity supplies all the relations the proof uses; no basis-only test of a nonlinear parity function is being made.

For a cut attaining 16, sign alignment at its own maximum row x_S gives a_cd dot (x_c+x_S)=0 for the endpoint c inside S. The four crossing representatives sum to zero, so their sum eliminates x_S and gives P_S=0. The three cuts are allowed different maximizing rows. Explicitly, over F_2,

    P_01=a_02 dot x_0+a_03 dot x_0+a_12 dot x_1+a_13 dot x_1,
    P_02=a_01 dot x_0+a_03 dot x_0+a_12 dot x_2+a_23 dot x_2,
    P_03=a_01 dot x_0+a_02 dot x_0+a_13 dot x_3+a_23 dot x_3.

Their sum is

    a_12 dot (x_1+x_2)+a_13 dot (x_1+x_3)+a_23 dot (x_2+x_3)
      =1+1+1=1.

This contradicts simultaneous saturation of the three balanced cuts. It does not infer a common maximizer from pairwise compatibility. At least one balanced range is at most 14, so the singleton equality case also gives total at most 56+16+16+14=102. The final exact arithmetic is 15/2+102/32=342/32=171/16.

## 5. Complete checklist disposition

“Not triggered” below means that the proof uses no operation to which the checklist warning applies; it is not an inference that an omitted campaign task has been completed.

| ID | Disposition and evidence |
|---|---|
| AC-001 | PASS. The conclusion bounds A_4(pi) for every partition in the four-class contract. It does not identify this with the unrestricted optimum or claim a target refutation. |
| AC-002 | PASS within the contracted scope. All thirty tokens, sixteen rows including zero, and all partitions with exactly four nonempty classes are retained. Other class counts are expressly outside the theorem. The full campaign coverage check remains open. |
| AC-003 | PASS. The original four class bits remain independent and global. No local restrictions or artificial independent copies occur. |
| AC-004 | Not triggered. No hyperplane restrictions are used. A four-class theorem independent of sharpness does not require checking fifteen nonsharp restrictions; it does not assemble the full remaining-target proof. |
| AC-005 | Not triggered. No sharpness catalog, numerical sharpness equality, transport, or membership claim is invoked. |
| AC-006 | PASS. Separation is used columnwise as exactly one +1 and one -1 in different classes. Arbitrary equalities across different frequencies remain permitted. |
| AC-007 | PASS. No connectivity, simplicity, or degree assumption is introduced. Parallel edges keep distinct frequency labels; singleton and high-degree classes are included. Disappearing local classes are not relevant because there are no restrictions. |
| AC-008 | PASS. The normalization takes a row-independent constant outside the maximum, then averages exactly. Complementary sign pairing is an equality. All subsequent relaxations are upper bounds on ranges. See sections 2–4. |
| AC-009 | Not triggered. No incidence average, multiplicity, or 161/32 local bound is used. The final 171/16 is obtained directly from the seven global ranges. |
| AC-010 | PASS. Assigning names 0,1,2,3 does not alter endpoints or bits. The rank-3 count depends only on relation weight by permutation of four image coordinates. No row-coordinate transformation or incomplete frequency orbit reduction occurs. |
| AC-011 | PASS. The only global compatibility obstruction is proved explicitly by support uniqueness and the three-cut oriented parity sum. No unproved inequality equivalent to the contract or full target is assumed. |
| AC-012 | PASS. All rank cases and sign states are covered symbolically. Every bound is integral or exact rational. No fixed-size computational evidence substitutes for a universal argument. |
| AC-013 | Not triggered. No partition is offered as a refutation of S-0001 or of this contract. |
| AC-014 | PASS as scoped. The theorem asserts only an upper bound, not equality or a game consequence. An attainment witness is neither supplied nor claimed. The proof does not invoke or misnormalize the game factor 1/30. Full equality assembly remains open. |
| AC-015 | PASS. The four exact input versions are bound by SHA256 above. There are no promoted mathematical dependencies and no imported source result. Elementary character identities, finite linear algebra, and fair-bit averaging suffice. This report does not strengthen the candidate's registry status. |
| AC-016 | Separate procedural item unassessed by design. The reconstruction brief was an excluded input, so this audit cannot certify its hint count or contents. No brief or encoded witness was consumed. This does not leave a mathematical premise missing from the contracted proof. |
| AC-017 | PASS. Exact complementary pairing includes empty/full states with zero F and includes every singleton sign subset and its complement. No claim of uniformly positive maximizing-row loss is made. |
| AC-018 | Not triggered. No deficit-plus-incidence identity is treated as an upper-bound mechanism. The actual mechanism is the proved rank/saturation/parity argument. |
| AC-019 | Not triggered. No activation weight enumerator discards placement. Characters retain their actual frequency labels and original row evaluations throughout. |
| AC-020 | Not triggered. No minimum exponent or polynomial averaging is used. Maxima for each actual sign state are paired exactly before taking their expectation. |
| AC-021 | PASS. The incidence edges identify support, but all sign constraints retain B_ca and the original b-orientation. Equation (3), cut alignment, and the final parity calculation use those orientations explicitly. No sharpness is inferred from an unordered graph. |
| AC-022 | PASS as scoped. The theorem covers every four-class multigraph allowed by the original token partition, including dense cases. It makes no forbidden-pattern claim about all class counts or the thirty-singleton partition. Extending the result to that partition is not justified by this proof and is not claimed. |
| AC-023 | PASS. All sixteen independent class-sign states are used with probability 1/16. No covariance surrogate replaces their joint law. |
| AC-024 | Not triggered. No classes are merged or coarsened, and no score monotonicity under merging is assumed. |
| AC-025 | PASS. The direct derivation in section 2 uses D_a=epsilon_(c(a,0))-epsilon_(c(a,1)), giving exactly A_4=15/2+(1/4)E max F and the additional range factor 1/8. There is no missing factor of 2. |
| AC-026 | PASS. Each balanced cut may have its own x_S. The contradiction sums three separately necessary equations; it does not assume common maximizers from pairwise agreement. |
| AC-027 | Not triggered. No circuit packing, transversal, or state-dependent optimizer substitution is used. |
| AC-028 | Not triggered. The global partition is fixed at the beginning; no local patches are glued and no token transitivity is inferred from compatibility. |
| AC-029 | PASS. The used parity is an explicit sum of fixed-frequency dot products. The right inverse is a linear map on W, and the displayed cancellation is checked for all three fixed cuts. No quadratic function of selection bits is certified by basis checks. |
| AC-030 | Not triggered. No component averaging or sharpness-changing reduction is used. No conclusion about sharp leaves is needed or claimed. |
| AC-031 | PASS. Section 3 verifies all rank/image counts, nonnegative frequency slacks, the forced actual endpoints, and the endpoint orientation equation. Section 4 checks consistency through the final contradiction. |
| AC-032 | PASS. Section 4 establishes eight distinct forced support frequencies and at most three extras. Distinct nonzero row-difference normals give intersection exactly four, so an alternative affine eight-set would need four extras. |

## 6. Refutation attempts and limits

The most plausible failure points were a factor-of-two error in the original activation score, cancellation hiding failure of termwise equality, an unsupported choice of representatives, incorrect support multiplicities in the presence of parallel edges, and cancellation of the wrong endpoint signs in the three-cut sum. Each survives direct checking as documented above. Arbitrary orientations are retained rather than normalized away. Additional constraints on the three unforced frequencies are never needed for the upper bound.

There is no amendment required for the mathematical four-class proof. Its stated special-class scope is essential. It supplies neither a reduction of arbitrary class counts to four nor a complete proof of S-0001, and its final discussion must not be used as a premise that all other class counts have been settled. An attainment witness, campaign assembly, proof-blind reconstruction, status promotion, and cross-family review are outside this audit and remain unestablished by it.

**Final verdict: PASS, bound only to the four hashes and FOUR-CLASS-001 v1 scope above.**
