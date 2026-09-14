# ATTAINMENT-001 — exact proof/reconstruction comparison v1

**Version-bound mathematical comparison verdict: PASS, as written, for the exact ATTAINMENT-001 v1 witness claim.** Both the candidate proof and the reconstruction prove that the contracted endpoint list defines an all-separated partition into six nonempty classes and has A_4(pi)=171/16. Their claim, hypotheses, object, required outputs, dependencies, and accepted mechanism agree. No repair, changed witness, changed claim, additional assumption, or replacement mechanism is needed.

This is a comparison verdict only. The mathematical claim retains its existing candidate status. This artifact confers neither promotion nor independent-family audit status. It establishes no none-sharp property, universal upper bound, equality for the unrestricted optimum, infinite-game bound, or full-target completion.

## 1. Frozen inputs and review boundary

The comparator first read COMPARISON_INPUT_MANIFEST_v1.md, then only its exact five-file allowlist. All expected hashes matched. The immediate intake was saved before producing a verdict as AUDITS/ATTAINMENT_v1/COMPARISON_INTAKE_v1.md, SHA256 3461214209ee1053f9c1ff4c0a5425ec7ff534eed1d6aaf19cfccd555213b89d.

| Actual mathematical input | SHA256 |
|---|---|
| STATEMENT.md, S-0001 | e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020 |
| CANDIDATES/ATTAINMENT_v1/CANDIDATE_PROOF_v1.md | c011e4822d8603b9132b59cb5a584e1c257a2ab3751648daded0545dc724e7df |
| CANDIDATES/ATTAINMENT_v1/CLAIM_CONTRACT_v1.md | 50d253cd7784156dd3dd011574faeedca964a39c52eb341ac753562954ad88a7 |
| AUDITS/ATTAINMENT_v1/RECONSTRUCTION_v1.md | 6b8b4578f811bff5a6700f87a8b584368d8a65e17a4ef4984998df893327665a |
| AUDITS/ATTAINMENT_v1/COMPARISON_INPUT_MANIFEST_v1.md | 114bd19054a38d5d6869640686affd43e8195a926b241ec1df78a0ef10616633 |

No prior verdict, search discussion, registry, source/archive, author defense, or other mathematical input was read. No executable mathematical computation, enumeration program, numerical experiment, web access, or subagent was used. Tools were used only for text reads/writes and cryptographic hashing; the calculations below were checked as finite algebraic arguments.

The allowed manifest and reconstruction's embedded input record identify PREAUDIT_BRIEF_v1.md at SHA256 21df049f1533b310fdf051c84f10fc5f210968ef90805327b93df9a0266b8a63. The brief itself was not an allowed input and was not read. The accepted mechanism supplied by the manifest is exactly: “Use affine characters and the independent fair class bits.” Comparison with that mechanism and the embedded input record is possible here; independent inspection of the brief or the reconstruction's external execution history is outside this intake. Nothing in this verdict should be read as such an inspection.

This artifact is frozen on creation. Any substantive amendment requires a new version, preserving this verdict and its input identities.

## 2. Exact contract and output identity

The contract concerns one specified partition, not every separated partition. Both proofs use frequency labels 1 through 15 in low-bit-first order, place c(i,0) before c(i,1), and reproduce the contracted endpoint pairs without alteration. Frequencies 1,2,3 have pairs (2,0),(2,1),(1,0); frequencies 4–7 alternate (3,5),(5,3); frequencies 8–11 alternate (3,4),(4,3); frequencies 12–15 alternate (5,4),(4,5).

Every frequency receives precisely two token assignments. The two endpoints of every pair differ. The three edges on labels 0,1,2 give each of those classes two tokens; the three groups of four edges on labels 3,4,5 give each of those classes eight tokens. Thus the class sizes are (2,2,2,8,8,8), all positive, totaling thirty. Both validity and all separation requirements hold for precisely the contracted object.

Both proofs average over six independent fair class bits, hence all sixty-four assignments with weight 1/64. Both optimize over all sixteen rows in F_2^4, including zero. The candidate retains row bits (u_1,u_2,v_1,v_2); the reconstruction uses their four character signs, a bijective reparameterization of all rows. Neither proof changes affine constants, omits a row, conditions on a prohibited event, or introduces an extra hypothesis.

The common output is the exact equality A_4(pi)=171/16. There is no sharpness hypothesis or conclusion to compare. The legitimate consequence for the unrestricted optimum is only A_4(P_4) >= 171/16. The wording about attainment is interpreted according to the contract's explicit restriction to the specified witness; no proof of optimality is present or inferred.

Promoted dependencies are empty in the contract, candidate, reconstruction, and comparison manifest. All mathematical steps below use S-0001 definitions and identities proved in the two arguments. No catalog result, rank-three score bound, source prior case, or game reduction enters the computation. The candidate's reported bounded search supplies the fixed witness only and is not invoked as a proof premise.

## 3. Independent check of the candidate argument

Let epsilon_c=2e_c−1 and let n_c be the class sizes. For each token, use L_(i,b)=(1−(−1)^b chi_i)/2. The terms independent of epsilon sum to 30/4 because the character terms for the two constants at each frequency cancel. The remaining terms are exactly

    R(x,e)=15/2+(1/4) sum_c n_c epsilon_c−F(x)/4,
    F(x)=sum_i (epsilon_(c(i,0))−epsilon_(c(i,1))) chi_i(x).

The first two terms are independent of x. The expectation of the second term is zero, without needing independence from the maximizing row. Global sign reversal is a measure-preserving involution of the six-sign cube and replaces F by −F. Consequently the candidate's equation (1),

    A_4(pi)=15/2+(1/4) E max_x F(x),

is correct. Its symmetry step is necessary and properly justified.

For frequencies 1–3, substitution gives exactly the candidate's P. A nonconstant triple of signs has exactly two nonzero edge differences, each of magnitude two. Any two distinct nonzero frequencies of F_2^2 are linearly independent, so their two character signs can be prescribed simultaneously by a row. It follows that max P=4 in the nonconstant case, max P=0 in the constant case, and |P|<=4 always. There are six nonconstant and two constant assignments. Therefore E max P=3, and at every fixed row E P=0 by linearity and the zero means of the signs.

For a frequency in each of the three four-element outer cosets, the endpoint orientation changes exactly with its lowest frequency bit. Writing the two low row bits as u_1,u_2, the resulting four-character factor is

    (1+(−1)^(u_1+1))(1+(−1)^u_2).

It is four exactly at (u_1,u_2)=(1,0), and zero at the other three low rows. The remaining high-frequency coefficients are exactly epsilon_3−epsilon_5, epsilon_3−epsilon_4, epsilon_5−epsilon_4 at frequencies 4,8,12. Hence the claimed full process F=P+4·1_(u=u_0)H follows from the actual endpoint list.

The same proved two-frequency argument gives max H=0 for a constant high sign triple and max H=4 otherwise. The high and low sign triples are independent because they use disjoint classes. If the high triple is constant, the full maximum is max P, with conditional mean three. Otherwise the maximum on the four rows with u=u_0 is P(u_0)+16, at least twelve, whereas every other row has value at most four. This establishes the exact global maximum, with conditional mean sixteen. All sixteen rows are covered by these two groups.

The final expectation and score are therefore exactly

    E max F=(1/4)·3+(3/4)·16=51/4,
    A_4(pi)=15/2+51/16=171/16.

No gap or invalid inequality is present in these steps.

## 4. Independent check of the reconstruction argument

Write the class bits as (a,b,c,d,e,f)=(e_0,e_1,e_2,e_3,e_4,e_5) and the four row signs as (u,v,w,t). Direct expansion of a frequency with endpoint classes p,q gives

    e_p L_(i,0)+e_q L_(i,1)=(e_p+e_q)/2+(e_q−e_p)chi_i/2.

The proved class sizes give the row-independent term K=a+b+c+4(d+e+f). In the reconstruction's notation, its polynomial, denoted P_R here to avoid confusing it with the candidate's low-frequency P, is

    P_R=B+(1−u)(1+v)Q,
    B=(a−c)u+(b−c)v+(a−b)uv,
    Q=(f−d)w+(e−d)t+(e−f)wt,
    R=K+P_R/2.

Every sign and coefficient agrees with the endpoint list. In particular, the outer factors are 1−u+v−uv=(1−u)(1+v), so no frequency orientation was reversed inadvertently.

Substitution at the four low sign pairs gives B-values 2(a−c),0,2(b−a),2(c−b) in the displayed order (1,1),(1,−1),(−1,1),(−1,−1). The corresponding factors are 0,0,4,0. Substitution in Q gives 2(e−d),2(f−e),0,2(d−f), also exactly as displayed. These tables account for the entire sixteen-row product.

For a nonconstant high bit triple, the cyclic differences e−d,f−e,d−f cannot all be nonpositive: their inequalities would force equality of all three bits. Every difference lies in {−1,0,1}, so max Q=2. For a constant high triple, max Q=0. Thus the exact four-entry row maximum is

    max P_R=max{2(a−c),0,2(c−b),2(b−a)+4 max Q}.

When the high triple is nonconstant, its fourth entry is 8+2(b−a)>=6 and the other entries are <=2, so the exact maximum is 8+2(b−a). When the high triple is constant, the same cyclic-difference argument on the low triple gives maximum two for a nonconstant low triple and zero for a constant low triple. These are exhaustive cases for every six-bit assignment, and a row attaining each stated maximum exists in the tables.

Conditioning on the high triple is legitimate by independence of the two triples. The two conditional expectations are eight and 3/2; their probabilities are 6/8 and 2/8. Thus E max P_R=51/8. Also E K=15/2. The equality R=K+P_R/2 can be maximized for each bit assignment because K is row-independent, and then averaged without any independence assumption on K and max P_R. It yields the claimed A_4(pi)=171/16.

The optional explicit cube sums also agree algebraically: sum max P_R=6·64+2·12=408, sum K=480, and sum max R=480+408/2=684. Division by sixty-four gives 171/16. This is a symbolic exhaustive argument, not evidence from numerical enumeration.

## 5. Exact normalization and mechanism comparison

The proofs differ in notation and in how they implement the finite maxima, not in claim or mechanism. The precise row map is

    reconstruction (u,v,w,t)
      =((−1)^(u_1),(−1)^(u_2),(−1)^(v_1),(−1)^(v_2))

for the candidate's row (u_1,u_2,v_1,v_2). Its special low row (1,0) maps to (u,v)=(−1,1). Its indicator factor 4·1_(u_low=(1,0)) maps exactly to (1−u)(1+v). The zero row maps to (1,1,1,1), which is included.

With epsilon_c=2e_c−1 and no row or bit change, the exact pointwise identities are

    candidate low P = −2B,
    candidate H = −2Q,
    candidate F = −2P_R,
    15/2+(1/4) sum_c n_c epsilon_c = K.

Therefore the two complete row-score formulas agree pointwise. One must not infer the false pointwise identity max F=2 max P_R at the same bit assignment. Instead, at the same assignment max F=−2 min P_R. Let e^*=1−e complement all six class bits. Every coefficient of P_R is a bit difference, so P_R(e^*,x)=−P_R(e,x). Complementation preserves the uniform sixty-four-point measure. Consequently

    F(e,x)=2P_R(e^*,x),
    E max F=2 E max P_R.

This explains exactly why the candidate's 51/4 and the reconstruction's 51/8 are consistent. The candidate explicitly invokes this measure symmetry when replacing a minimum by a maximum; the reconstruction maximizes the original score directly. Neither proof omits a required sign change.

At a finer level, in the nonconstant high-triple case the candidate maximum becomes 16+4(a−b), while twice the reconstruction maximum at the complemented assignment is 16+4(a−b) as well. Complementation preserves constant versus nonconstant status of each triple. Thus the conditional decomposition also matches, not merely the final average.

Both arguments implement the accepted affine-character/independent-fair-class-bit mechanism: expand the affine token functions; group the same frequency cosets; factor the same four-character sum; separate the same two independent triples; prove the exact finite row maxima; and average. The candidate's two-frequency surjectivity argument and the reconstruction's four-entry tables are elementary equivalent ways to prove those maxima. No additional theorem, mechanism hint, or dependency is needed to connect them.

## 6. Disposition

PASS is bound to the five input hashes in Section 1 and to the exact endpoint-list claim in the frozen contract. The candidate proof is mathematically correct, the reconstruction is mathematically correct, and their claims and accepted mechanisms match after the fully justified normalization above. There are no required mathematical corrections or comparison supplements for this witness claim.

A changed file, witness, claim, hypothesis, or mechanism is not covered by this verdict. The unproved universal upper bound and all fifteen nonsharp conditions remain outside it. No promotion, full-target assertion, or external independent-family validation is conferred.
