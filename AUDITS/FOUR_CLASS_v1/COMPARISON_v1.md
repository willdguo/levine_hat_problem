# FOUR-CLASS-001 exact comparison v1

**Verdict: PASS.**

This verdict applies only to the exact four-class contract, candidate, and reconstruction hashes below. The reconstruction is mathematically correct, proves the same quantified claim, uses no different mathematical dependency, and reproduces the candidate's mechanism. The superficially different final compatibility certificates are explicitly equivalent under the shared equality hypotheses; the equivalence is proved in Section 5. No changed claim or replacement mechanism is being credited to the earlier candidate.

This is a frozen, version-bound comparator report. Any correction or assessment of changed input bytes requires a new report version. PASS here is not promotion, independent-family review, an attainment claim, or resolution of S-0001.

## 1. Exact inputs and provenance

The complete actual file-read manifest is:

| File | Observed SHA-256 |
|---|---|
| `AUDITS/FOUR_CLASS_v1/COMPARISON_INPUT_MANIFEST_v1.md` | `6dc13b0cf696aa7f03a5ccecb26d91813ebcd983d8f10898d636a01a3e1d9ef2` |
| `STATEMENT.md` (S-0001) | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/FOUR_CLASS_v1/CLAIM_CONTRACT_v1.md` | `d582c78554b07e9017e67e38d0f3ad798c68ce655de9feb6343c15f72575a045` |
| `CANDIDATES/FOUR_CLASS_v1/CANDIDATE_PROOF_v1.md` | `98c80e8596b3eeea3256faa57a33d1b684f7bff6edfc663200955bdd011ad2a` |
| `AUDITS/FOUR_CLASS_v1/RECONSTRUCTION_v1.md` | `796e6e97bf54d75664dad69081a77f0b9f524fee3fc4f7659df7d93eeceb4608` |

The candidate hash intended and actually observed in the preceding table is `98c80e8596b3eeea3256faa57a33d1b684fcb7ff6edfc663200955bdd011ad2a`; this exact string governs this verdict.

All four allowlisted content hashes match the input manifest. The early record was saved as `AUDITS/FOUR_CLASS_v1/COMPARISON_INPUT_RECORD_v1.md` immediately after the first input read/hash pass and before mathematical assessment. No other mathematical file, audit, registry, source archive, search deliverable, candidate, or task was read. No executable mathematical computation, web access, or subagent was used. Operations consisted of text reads, hashes, and writing these comparator artifacts.

The reconstruction's complete actual-input manifest is embedded in its Section “Frozen actual-input manifest.” It reports precisely S-0001, the exact contract, and `CANDIDATES/FOUR_CLASS_v1/PREAUDIT_BRIEF_v1.md`, the latter with SHA-256 `b12739e6be59f4692df380cca6a8bbfac709e57984bbfad51c330c2ec04aebba`. The comparator did not separately read that brief: its complete relevant content is supplied by the authorized comparison manifest. The accepted sole strategy hint is “Use affine characters and ranges associated with subsets of the four partition classes.” The remaining brief content identifies the contract and S-0001, names no promoted dependencies, requests a complete proof, and forbids candidate/audit/search reads. No earlier checker's verdict was supplied as an input.

Promoted mathematical dependencies: **none**. The source papers, catalog, and earlier cases named inside S-0001 are not used in either four-class argument. This comparison does not independently certify the reconstruction's historical access log; it assesses the frozen reconstruction and its declared input closure.

## 2. Complete contract and object correspondence

For comparison, relabel candidate classes `0,1,2,3` as reconstruction classes `1,2,3,4` in that order. This is a bijective renaming of whole partition classes and does not change token labels or the probability law.

| Contract object, hypothesis, quantifier, or output | Candidate location and content | Reconstruction location and content | Finding |
|---|---|---|---|
| Every partition satisfying the hypotheses | Opening claim; argument fixes an arbitrary such partition | Claim and entire proof fix an arbitrary such partition | Same universal quantifier; no enumeration or omitted orbit |
| Dimension four; fifteen nonzero frequencies; both constants at each frequency | Opening definitions of `B_ca`, `chi_a`, and frequency sums | Claim and Section 1 use `V=F_2^4`, all `(a,b)` | Same thirty labelled tokens |
| Exactly four nonempty classes | Claim; labels `0,1,2,3`; nonemptiness used for nonconstant singleton functions | Claim; labels `1,2,3,4` | Same hypothesis |
| Complementary tokens at every frequency in different classes | Each frequency column has one `+1`, one `-1` | Every frequency is an edge with two distinct endpoints and opposite signs | Same all-separation condition |
| Every orientation and cross-frequency identification | Arbitrary endpoint signs `B_ca`; no restriction on repeated endpoints | Arbitrary `(-1)^b` endpoint signs and labelled frequency edges | Same coverage; no orientation is normalized away |
| Disconnected graphs, parallel edges, singleton and large classes | Bounds use only the two endpoints of each labelled frequency | Same; class sizes `n_c` are unrestricted | No connectivity, simplicity, or size premise added |
| All sixteen rows, including zero | Maxima/minima over `F_2^4` | All extrema over `V` | Same domain; no row deletion or coordinate change |
| Four independent fair class bits, shared across tokens in a class | Sixteen independent-sign assignments paired by complementation | Sixteen equally likely selected-class subsets paired by complementation | Same law, without independent row or cut assumptions |
| Affine token sign and singleton Fourier function | `B_ca chi_a(x)`; `q_c` | `(-1)^b chi_a(x)` per token; `f_c` | `q_c=f_c` after class renaming |
| Subset functions and ranges | `Q_S=sum q_c`; `R_S=max Q_S-min Q_S` | `f_S=sum f_c`; `r(S)=(max f_S-min f_S)/2` | `Q_S=f_S`, `R_S=2r(S)` |
| Seven complementary nontrivial subset pairs | Four singletons and three cuts containing class 0 | Four singletons and three cuts containing class 1 | Exact same seven pairs |
| Extremal singleton rows and directions | `x_c,y_c,d_c=x_c+y_c` | `p_c,q_c,z_c=p_c+q_c` | Same chosen objects; `x_c=p_c`, `d_c=z_c` |
| Linear image and equality fibers | Image `W`; kernel `{0,a_0}`; forced pairs `E_cd` | Map `T`; even-weight image; kernel `{0,a_0}`; `F_ij` | Same objects and frequencies after renaming |
| No sharpness hypothesis | Opening claim and conclusion explicitly exclude this requirement | Claim and conclusion use none | Neither proof invokes catalog membership or restrictions to hyperplanes |
| Required complete inequality proof | Final result `A_4<=15/2+102/32=171/16` | Final result `A_4<=15/2+51/16=171/16` | Same exact rational bound |
| No attainment, class-count reduction, or full campaign conclusion | Scope paragraphs call this a supporting special-class result | Opening and dependency closure expressly limit scope | Required supporting output supplied; no stronger output substituted |
| No promoted dependency; justify specialized inequalities and compatibility | Candidate Sections 1–3 provide the counts, equality structure, support argument, and parity contradiction | Reconstruction Sections 1–5 provide the reduction, defect bound, equality structure, and equivalent compatibility contradiction | Closed elementary argument in each; no dependency bypass |

The ambient S-0001 target quantifies over more class counts and has a none-sharp hypothesis. The contract deliberately proves a four-class supporting theorem with no sharpness hypothesis. That distinction is preserved; proving this contract does not establish the ambient target.

## 3. Mathematical validation of the reconstruction

### Exact normalization and range bounds

From `L_(a,b)=(1-(-1)^b chi_a)/2`, a fixed selected-class subset S has maximal score `(n_S-min f_S)/2`. The opposite endpoint signs give `sum f_c=0`, while `sum n_c=30`. Complementing S therefore gives paired maximal scores summing to `15+r(S)`. There are eight complementary pairs; the empty/full pair has range zero. Averaging over sixteen equiprobable subsets proves exactly

`A_4=15/2+(1/16)sum_Q r(S)`.

Each cut contains at most one surviving signed term per frequency. Dividing a row difference by two leaves precisely the signed terms whose frequencies satisfy `a dot w=1`. A nonzero w has exactly eight such frequencies, all nonzero. Thus every `r(S)` is an integer in `[0,8]`; also a singleton has `r({c})<=n_c`. These statements require no independence beyond the original class-bit law.

Consequently `D=30-sum r({c})` and `E=24-sum r(doubleton)` are nonnegative integers, and the desired inequality is exactly `D+E>=3`, since `sum_Q r=54-D-E`.

### Singleton defect and its complete equality consequences

At a maximizing/minimizing singleton pair, each incident frequency contributes respectively 1, 0, or 2 to `n_c-r({c})`, according to the three cases listed in reconstruction Section 2. These are exhaustive nonnegative integer contributions. A zero-weight T-image costs two across its distinct endpoints; a weight-one image costs at least one. Thus `D>=2N_0+N_1` is valid without cancellation or a sign assumption.

The rank cases in Section 2 exhaust all linear maps T. For rank at most two, the nonzero kernel already yields a lower bound six. Rank four yields four unit-image frequencies. For rank three, the image is the kernel of one nonzero parity-check vector h, the kernel has one nonzero frequency, and each zero coordinate of h contributes two weight-one frequencies. The lower bound is therefore `2+2(number of zero coordinates of h)`. Hence `D>=2`, with `D=2` possible only for the even-weight image.

For that image, the space of relations among the four z-vectors is exactly `{0,(1,1,1,1)}`. Each vector and pair sum is nonzero, and any three are independent. The unique nonzero kernel frequency `a_0` consumes the entire defect two. Every incidence at every other frequency must therefore have zero defect. This proves both the forced edge assignment for each two-element fiber `F_ij` and its positive sign alignment. Opposite endpoint signs yield `a dot(p_i+p_j)=1` for **both** frequencies in `F_ij`. No equality consequence needed later is being assumed without proof.

### Doubleton equality and incompatibility

If a doubleton half-range is eight, all eight frequencies with `a dot w=1` must cross its cut and align positively. For the cut `{i,j}|{k,l}`, the four forced internal frequencies `F_ij union F_kl` must annihilate w. They span dimension three: their two image vectors are independent, and the two-element fibers supply the nonzero kernel vector `a_0`. Their annihilator is therefore the one-dimensional space spanned by nonzero `z_i+z_j`; hence `w=z_i+z_j`.

The active frequencies are exactly the four crossing fibers. Positive alignment at the cut maximum p and at the singleton maximum `p_i` makes `p+p_i` annihilate `F_ik union F_il`. These four frequencies span dimension three and annihilate `z_j`, so `p+p_i` is a multiple of `z_j`. Exchanging i and j yields the companion relation. The forced edge equation for `F_ij` makes the two binary coefficients sum to one. Therefore

`r({i,j})=8 ==> p_i+p_j in {z_i,z_j}`.

If E were zero, all three complementary doubleton ranges would be maximal, hence every pair would satisfy this relation. For three distinct classes, the three pair differences sum to zero, but their proposed values select three vectors from three independent z-vectors. An odd total number of selected vectors cannot give even multiplicity for each independent vector. This contradiction proves `E>=1` when `D=2`; for `D>=3`, nonnegativity of E already suffices. The final arithmetic gives the stated bound.

The proof covers arbitrary choices of maximizing rows, tied extrema, all endpoint assignments, and all graph structures. No executable calculation is needed for these finite dimension and parity arguments.

## 4. Correspondence through the equality mechanism

The accepted brief's character/range mechanism is implemented directly in both arguments: affine token signs form the four functions, bit complementation gives seven ranges, a singleton extremal-direction map bounds their aggregate, and the remaining extremal case is excluded by compatibility across balanced cuts.

The candidate's singleton bound and reconstruction's defect bound are precisely the same inequality in different normalization. For the shared map T, `m(a)=weight(T(a))`, and over the fifteen nonzero frequencies

`sum_a min(2,m(a))=30-2N_0-N_1`.

Thus candidate inequality (2), after dividing its ranges by two, is exactly reconstruction inequality (4). Candidate singleton sum 56 is exactly reconstruction `D=2`; candidate singleton sum at most 54 is exactly `D>=3`. The exceptional even-weight image, kernel frequency, six two-frequency forced edge fibers, and endpoint sign equations coincide.

For a balanced cut, both arguments prove the identical intermediate implication that a maximal range must use direction `z_i+z_j`. The candidate proves it by the four-point intersection of two distinct affine frequency fibers and the limit of three unforced frequencies. The reconstruction proves it by annihilating the four forced internal frequencies of rank three. These are elementary derivations of the same direction constraint from the same forced frequencies, without a new hypothesis or imported result.

The candidate's last step uses a linear-section parity certificate, whereas reconstruction Section 4 writes the constraint as a relation between singleton maximizing rows. The next section shows exact equivalence; neither a weaker surrogate claim nor an unrelated proof route is being substituted.

## 5. Explicit equivalence of the terminal certificates

Work in the shared singleton equality case, using reconstruction class labels. Choose the candidate's linear right inverse `sigma` of T on its even-weight image, and write

`a_ij=sigma(e_i+e_j)`.

These representatives are members of the shared forced fibers `F_ij=E_ij`. Every edge equation holds at both `a_ij` and `a_ij+a_0`. Adding those equations gives, for `u_ij=p_i+p_j`,

`a_ij dot u_ij=1`, and `a_0 dot u_ij=0`.             (A)

For the balanced cut `{i,j}|{k,l}`, the candidate defines

`P_ij=(a_ik+a_il) dot p_i+(a_jk+a_jl) dot p_j`.

Linearity of sigma gives `a_ik+a_il=a_kl=a_jk+a_jl`. Therefore the candidate certificate simplifies to

`P_ij=a_kl dot u_ij`.                              (B)

The three frequencies `a_0,a_ij,a_kl` are independent: the latter two have distinct independent nonzero T-images, and the former is a nonzero kernel vector. Consequently the simultaneous equations (A) and `P_ij=0` define an affine line of exactly two row vectors. Both `z_i` and `z_j` satisfy these equations, because their pairings with these frequencies are respectively `(0,1,0)`. They are distinct. Hence, under the already established singleton equality equations,

`P_ij=0 <==> p_i+p_j in {z_i,z_j}`.                 (C)

This is exactly reconstruction implication (9)'s consequent, with its half-range-eight antecedent equal to the candidate's full-range-sixteen antecedent.

There is no discrepancy caused by choosing three representative cuts versus all six class pairs. The candidate parity for a cut equals that for its complement: their sum is the sum of the four crossing terms `a_cd dot(p_c+p_d)`, each equal to one, hence zero in F_2. Thus the candidate's three equations and the reconstruction's six pair constraints, after the standing edge equations, encode the same three complementary-cut conditions.

Finally, the candidate sums the three cut parities and obtains one from the three edges of a class triangle; the reconstruction rewrites the same parity constraints using (C) and obtains the impossibility of three choices from three independent z-vectors summing to zero. Both exclude the exact same simultaneous maximal-range configuration. Relation (C) gives a direct algebraic translation, rather than an appeal to their coincident numerical conclusion.

Accordingly, the terminal argument has not changed mechanism: the reconstruction exposes a different coordinate form of the candidate's equality-compatibility certificate. No new candidate is required on mechanism grounds for these frozen inputs.

## 6. Bounded disposition

**PASS** for mathematical validity of the frozen reconstruction, complete claim/output correspondence, dependency closure, the accepted brief mechanism, and exact candidate mechanism correspondence as proved above.

This report makes no claim about other class counts, global optimization, an attaining partition, `V_2`, or full campaign completion. It does not assess contextual historical assertions in the candidate's scope narrative. No status is promoted here, and no cross-family independent review is asserted. Any change in contract, proof, reconstruction, dependencies, or accepted mechanism requires a fresh version-bound assessment.
