# Exact comparison — `FINAL-ASSEMBLY-001`, version 1

Verification-record verdict: **PASS** for the exact candidate and reconstruction identified below. This is the comparison step only. The assembled claim remains **candidate** in this record; this comparator does not promote it, transfer another version's verdict, or confer an independently audited label.

## 1. Exact version and input boundary

Candidate: `CANDIDATES/FINAL_ASSEMBLY_v1/CANDIDATE_PROOF_v1.md`, SHA256 `beba89e10579a1a1bf81417d1f64f22b24cfff5734f3710e43d06114fcc11c5f`.

Reconstruction: `AUDITS/FINAL_ASSEMBLY_v1/RECONSTRUCTION_v1.md`, SHA256 `14772e0f252f5db8a7e4622c3546376727f580d5d23bf3c02d01c5db3c0a4c7e`.

Contract: `CANDIDATES/FINAL_ASSEMBLY_v1/CLAIM_CONTRACT_v1.md`, SHA256 `a92b32f97f1c24fdbf37b7312387a216572647f782e93d76a4be300eca200aaf`.

Accepted no-hint brief: `CANDIDATES/FINAL_ASSEMBLY_v1/PREAUDIT_RECONSTRUCTION_BRIEF_v1.md`, SHA256 `1fcf0fad55d5ba6ca0945b186bbb26c6658173f34d5ca4d0eeaa28372197c697`.

Fixed statement: `STATEMENT.md`, revision `S-0001`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.

Dependency interface: `CANDIDATES/FINAL_ASSEMBLY_v1/PROMOTED_DEPENDENCIES_v1.md`, SHA256 `a24ba0b58c1ce539b3149f635d07289ad87c3ab11237d4884de722adae1d582d`.

The author and reconstruction manifests were also read in full, at the exact hashes in `COMPARISON_INPUT_MANIFEST_v1.md`. These are the complete eight external file inputs. No referenced source proof, source contract, earlier author-history file, other audit, checklist, route, registry, inventory, web source or child-agent discussion was read. No mathematical computation was performed. All mathematical verification below is direct reasoning from these texts.

This comparison accepts the eight theorem statements at their supplied status and identity interface. It does not independently establish their source proofs, promotion records, or external-audit provenance, because those are outside the authorized inputs. The verdict concerns whether the reconstruction correctly proves the contracted claim from this same exact interface and corresponds to the candidate's mechanism.

## 2. Claim, object, hypothesis and quantifier mapping

The contract requires exactly the following three conclusions:
\[
\forall\pi\in\mathcal P_4,\quad A_4(\pi)\le\frac{171}{16},\qquad
\max_{\pi\in\mathcal P_4}A_4(\pi)=\frac{171}{16},\qquad
V_2\le\frac{57}{160}.
\]
Candidate Sections 7–8 and reconstruction Sections 5–6 prove these same conclusions. Neither replaces the unrestricted finite domain by only connected partitions, only separated partitions, or only none-sharp partitions. Thus the fixed statement's none-sharp all-separated claim is included, and the additional equality and game consequence explicitly required by the contract are supplied.

| Contracted object or condition | Candidate correspondence | Reconstruction correspondence and check |
|---|---|---|
| \(V=\mathbb F_2^4\), prescribed low-bit-first coordinates, thirty distinct tokens \((a,b)\) with \(a\ne0\) | Sections 1 and 8 | Sections 2–3 and 6 use the same contracted objects; \(j:W\to H_0\) in Section 3 is a frequency embedding, whereas candidate Section 8 uses \(j\) for a column index; these are locally bound different notations, with no object conflation. |
| Every partition into nonempty classes, \(1\le C\le30\), arbitrary identifications | Sections 1 and 7 | Section 2 begins on all \(\mathcal P_4\); Section 5 exhausts separated and nonseparated partitions without adding a class bound. |
| Exactly one independent fair bit per actual class, shared across its tokens | Sections 1, 3–5 and 8 | Section 2 uses the actual class-label set, counts token occurrences separately, and carries bits under token transport and class renaming. Sections 3, 5 and 6 retain this law locally, at averaging leaves, and at matrix columns. |
| Every bit assignment and all sixteen rows including zero; binary affine values interpreted as integers | Sections 1, 3–4 and 8 | Sections 2 and 6 use the complete score and row bijections. Binary complementation is applied to integer zero-one values, not to an integer sum modulo two. |
| Separation only in intermediate domains | Sections 5–7 | Sections 3–5 assume separation only where the corresponding premise requires it; Section 5 invokes `D-NONSEP` for all other partitions. |
| Actual hyperplane restrictions, deleting absent classes without splitting or merging | Sections 1, 3 and 6 | Section 3 defines \(c_\rho(a,b)=c_\pi(i(a),b)\), removes absent classes only, and identifies the actual local functionals and fair-bit law. |
| Every three-dimensional frequency subspace, equivalently all fifteen \(H_z\) | Sections 1 and 6 | Section 4 proves the equivalence using the nondegenerate dot product and the kernels of nonzero linear functionals. No plane is omitted. |
| Connected class graph only for `D-LOW` and averaging leaves | Sections 6–7 | Sections 4–5 use exactly ordinary undirected connectivity of the original class graph. No orientation, simplicity or extra class-count assumption is added. |
| Unrestricted measurable infinite strategies, correct observation/choice order and success event | Sections 1, 2 (`D-MATRIX`) and 8 | Section 6 applies the same \(V_2\) to arbitrary measurable \(f,g:S\to\mathbb N\), explicitly including completed-measure and almost-everywhere versions supplied by the dependency. |

The reconstruction does not separately reprove the candidate's connected-graph estimate \(2\le C\le16\). This is not an omitted premise or a bypassed substantive step: the exact `D-LOW` interface has no class-count restriction, and `D-COMP` already supplies the stated bound for its leaves. The estimate in candidate Section 6 is additional elementary context. It is itself correct because a connected graph with fifteen edge occurrences has a spanning tree with \(C-1\) edges. Neither argument depends on an unproved stronger graph theorem.

## 3. All eight direct dependencies, exactly mapped

The following source-contract identities are those stated in the authorized contract and dependency bundle; the referenced files were not opened. Both arguments use precisely these eight mathematical premises, with no source-version replacement.

| Premise and exact source version | Supplied status and source-contract SHA256 | Candidate use | Reconstruction use and scope check |
|---|---|---|---|
| `D-CATALOG`: `LOCAL_HIGH_CATALOGUE_v2`, `LHC-1` | promoted; `1558f7385cdbc4ad7ffb22f9d45f7aee27b554150805d20664ee9e576095333a` | Sections 2, 5 and 6 | Sections 1, 3 and 4: separated fourteen-token restrictions, all eight local rows, actual local classes, exact mask action, complete high-score classification and literal sharp-catalogue identity. |
| `D-SEEDS`: `NINE_SEED_EXTENSION_v1`, `NINE-SEED-EXTENSION-001` | promoted; `e9f999fca7449aacb816b2e50bab31769cdb69bec8df3eb631764075c3b9554c` | Sections 2 and 5 | Sections 3–4: full separated extensions of precisely the same nine ordered seeds on \(H_0\), all \(r\le C\le r+16\), and no restriction on other planes. |
| `D-COMP`: `COMPONENT_AVERAGING_v1`, `COMPONENT-AVERAGING-001` | independently audited; `5289efdb4eed18034caebb7b64b253dff59b06107905be06e9bede28095576c8` | Sections 2 and 7 | Section 5: same-token finite exact convex representation, nonnegative weights summing to one, separated connected leaves scored with their own actual class bits. |
| `D-ATTAIN`: `ATTAINMENT_v1`, `ATTAINMENT-001` | independently audited; `50d253cd7784156dd3dd011574faeedca964a39c52eb341ac753562954ad88a7` | Sections 2 and 7 | Section 5: the same complete ordered fifteen-pair witness with six nonempty classes and original score \(171/16\). No none-sharp property is asserted for it. |
| `D-SHARP`: `P-SELECTED-ONE-001`, version 2 | independently audited; `204c995ab0846d23a963f394ea5bf810592f2fd1e651944b29f3fd4ad5b6e191` | Sections 2 and 6 | Section 4: existence of a single actual restriction in the identical transported literal catalogue; no uniqueness or independence hypothesis is introduced. |
| `D-NONSEP`: `P-SLE14-001`, version 1 | independently audited; `fa89b80d718cf9c0a4401e5c0b031740e8a2838459ecd3a1b13d6d75cb9ee0fd` | Sections 2 and 7 | Section 5: every partition with \(s_\pi\le14\), including loops, all allowed class identifications, class counts and rows. |
| `D-MATRIX`: `BALANCED_MATRIX_BOUND_v1` | promoted; `818977f64bd09c722ca4ce90f3f3ff2bbe87cd08d4ff1960d711d012a906cd8a` | Sections 2 and 8 | Section 6: \(m=16\), \(n=30\), pairwise distinct balanced labelled columns, all column partitions, and the identical unrestricted measurable game. |
| `D-LOW`: `ALL_LOW_CONNECTED_v4`, `ALL-LOW-CONNECTED-001` | promoted; `3eb97fd9d65e898da60d6193bb429edd2b76cdbf548852d98b52b8c0e7923f45` | Sections 2 and 6 | Section 4: connected separated original class graph, every actual local score at most five, the exact full score and local laws, and no additional class-count or identification restriction. |

The candidate's Section 2 restatement of `D-CATALOG` is equivalent to the supplied excerpt on its used domain: all scores above five are covered by the nine seed orbits or the sharp set, and no score above \(81/16\) is left unclassified. Each of the nine ordered tuples agrees with the bundle, including the literal noncanonical names of \(N_7\); no endpoint pair is sorted. The five sharp templates, each template's mask predicates, the class canonicalization, and the frequency transport also agree exactly between candidate and dependency bundle. The reconstruction uses that same bundle rather than substituting another catalogue based only on a cardinality. Thus the application of `D-SHARP` is an application to the same labelled-partition set.

No internal proof of `D-LOW`, `D-SEEDS`, or any other dependency is imported into the reconstruction. Elementary linear algebra, coordinate counting, finite sums, and token/class bijections are explicitly justified within the two arguments; they are not new unpromoted theorem premises. The exact conclusion is never assumed while proving a bridge between dependencies.

## 4. Direct mathematical verification and exact mechanism correspondence

### 4.1 Local laws and frequency transport

Candidate Section 3 proves transport by \(T\) sends the row variable to \(T^{\mathsf T}y\). Reconstruction Section 2 proves the more compact combined identity with row variable \(F^{\mathsf T}x+u\). Setting \(u=0\) and \(\varepsilon=0\) in that identity gives precisely the candidate's linear-frequency transport. In both cases the transpose is invertible, so every row is retained in the maximization.

Reconstruction Section 3 identifies each functional on \(P\) with a unique \(x\in W\) through \(i(a)\mapsto a\cdot x\). This is correct: pulling back by the linear isomorphism \(i\) identifies \(P^*\) with \(W^*\), and the coordinate dot product identifies \(W^*\) with \(W\). The uniqueness is local in \(W\); it does not claim that all ambient vectors restrict differently to \(P\). Candidate Section 3 instead first realizes all local functionals by ambient rows; repeated ambient realizations do not change a maximum. These are the same local score identification.

A surviving local class is the intersection of exactly one original class with the local token set, so distinct surviving local classes receive a subcollection of the original independent fair bits. Both texts use this marginal-law fact only for one restriction at a time. Neither replaces globally shared classes by independent copies on different planes.

### 4.2 The full mask space, including its extra reversal generator

Both arguments define \(K(q)=\sum_{a\ne0}q_a a\), prove that \(K\) has rank three, and derive
\[
\ker K=\{q:q_a=a\cdot t+\varepsilon,\ t\in W,\ \varepsilon\in\mathbb F_2\}.
\]
They therefore identify all sixteen allowed masks, not merely the eight linear-evaluation masks.

Candidate Section 4 proves that each nonzero evaluation word has four-point affine-plane support whose vector sum is zero. It separately includes the all-ones word and uses its weight seven to establish linear independence from the three-dimensional evaluation space. Reconstruction Section 3 expands coordinates: the sums of \(a_j\) and of \(a_j a_k\) are even, with respectively four, four when \(j=k\), and two when \(j\ne k\) contributing nonzero vectors. This proves the same kernel membership for every evaluation word and the same all-ones word. Its injectivity argument distinguishes nonzero evaluation functionals from constants using both a nonzero kernel vector and a vector where the functional is one. Thus it supplies exactly the independence used by the candidate's weight argument, followed by the same dimension comparison.

This is an elementary proof of the same finite-dimensional mask identity, with the same evaluation-plus-constant generators and no new structural assumption. It does not substitute a different group, discard masks, or postulate a global compatibility property.

### 4.3 Combined ambient operation versus the candidate's three operations

The reconstruction defines
\[
c_{\pi'}(Fa,b)=c_\pi(a,b+a\cdot u+\varepsilon).
\]
Let \(d=b+a\cdot u+\varepsilon\). Direct substitution gives
\[
(Fa)\cdot x+b=a\cdot(F^{\mathsf T}x+u)+d+\varepsilon.
\]
Consequently its displayed fixed-assignment identities are correct: for \(\varepsilon=0\) the score becomes \(f_e(F^{\mathsf T}x+u)\), while for \(\varepsilon=1\) it becomes \(T(e)-f_e(F^{\mathsf T}x+u)\). Here \(T(e)\) counts every token occurrence. This is exactly the candidate's frequency map, evaluation swap and optional global reversal, composed in the prescribed source-frequency convention.

The reversal proof is also the same, including the step that only preserves the score after expectation. Set \(B(e)=T(e)\) and \(\bar e=1-e\). Both texts use
\[
f_{\bar e}(x)=15-f_e(x),\qquad \mathbb E B(e)=15.
\]
The reconstruction's equation
\[
\mathbb E\min_x f_e(x)=15-A_4(\pi)
\]
is obtained by taking expectations in \(\min f_e=15-\max f_{\bar e}\). Substituting that identity into \(\mathbb E(B-\min f_e)\) is exactly the candidate's equation
\[
\max_xF_{\pi_R,e}(x)=\max_xF_{\pi,1-e}(x)+B(e)-15
\]
followed by expectation. Thus no fixed-assignment symmetry is incorrectly asserted for reversal, and no independence of repeated token occurrences is needed. Complementing the complete actual class-bit vector is a measure-preserving bijection even for arbitrary shared classes and loops.

For an explicit correspondence of the lifts, choose the candidate's initial map \(T_0\) so that \(T_0i(a)=j(a)\), where \(j:W\to H_0\) is the reconstruction's embedding. Let \(T_1\) be its subsequent map with \(T_1j(a)=j(Ma)\), and let \(s\) be its evaluation-swap vector in these transported coordinates. Taking
\[
F=T_1T_0,\qquad u=T_0^{\mathsf T}s
\]
gives
\[
F i(a)=j(Ma),\qquad i(a)\cdot u=j(a)\cdot s=a\cdot t.
\]
These are exactly the reconstruction's two extension requirements. Conversely, the reconstruction's arbitrary invertible extension \(F\) and extending functional \(u\) can be expressed this way by selecting an initial \(T_0\) and defining \(T_1=FT_0^{-1}\) and \(s=(T_0^{\mathsf T})^{-1}u\). Their outside-plane choices need not agree: the candidate already permits any functional extension in Section 4, and `D-SEEDS` permits every outside identification. The score-preserving maps, exact local endpoint action, and extension theorem being used are the same mechanism, not a new route to the conclusion.

### 4.4 Orbit direction, full-class renaming and literal seed application

The reconstruction's group argument is brief but mathematically complete when expanded directly. If \((M,q)\) is followed by \((N,r)\), the source mask is \(u_a=q_a+r_{Ma}\); its frequency sum is \(K(q)+M^{-1}K(r)=0\). The inverse has source mask \(\widetilde q_v=q_{M^{-1}v}\), whose sum is \(M K(q)=0\). These are the precise formulas written in candidate Section 5 and justify the reconstruction's assertions about transport, composition and inversion. The inverse formula uses the inverse in the argument of the mask function and the forward map on its frequency sum; there is no direction mismatch.

It follows that orbit membership produces the transformation from the actual restriction to a displayed literal seed, not only its reverse. The reconstruction then constructs \(F\) and \(u\) by extending bases and a functional, and obtains
\[
c_{\pi'}(j(Ma),b)=c_\rho(a,b+q_a).
\]
This is the exact candidate action \(c'(Ma,b)=c(a,b+q_a)\) on the selected plane, with the same ordered endpoint labels. There is no presumed invariance for an arbitrary mask outside the identified mask group.

Both arguments extend the local class-name bijection to actual full classes and give all remaining classes fresh distinct names. This is possible because every surviving local class identifies a distinct actual full class; it cannot force a merge or split outside the plane. Every actual global class remains nonempty and its bit law is preserved. Sixteen tokens lie outside \(H_0\), so at most sixteen new classes are possible beyond the seed's \(r\) classes. This proves the exact \(r\le C\le r+16\) domain needed for `D-SEEDS`; no smaller finite enumeration bound is silently used. Applying that supplied universal theorem proves the same high-nonsharp-plane implication as candidate Section 5, without requiring connectedness or any condition on other planes.

### 4.5 The connected case split has a common refinement

Candidate Section 6 checks for any sharp restriction first, then checks whether all restrictions are low. Reconstruction Section 4 checks whether all restrictions are low first, then chooses any high restriction and classifies it. This ordering difference neither replaces a substantive step nor changes the mechanism:

- If all local scores are at most five, both apply `D-LOW` to the identical actual connected partition. Since \(81/16>5\), such a partition has no sharp restriction.
- If there is no sharp restriction but there is a high restriction, both apply `D-CATALOG`, the exact ambient lift, and `D-SEEDS` to such a restriction.
- If the reconstruction's chosen high restriction is sharp, both have the same eligible literal-catalogue witness for `D-SHARP`.
- If some restriction is sharp but the reconstruction chooses a different, nonsharp high restriction, its application is exactly the unconditional high-nonsharp-plane implication already proved in candidate Section 5. The candidate's subsequent preference for `D-SHARP` in this situation does not remove or weaken that earlier implication. Neither argument needs to assume the sharp restriction is unique, or to preserve sharpness during the lift.

This explicit common refinement accounts for the only case-order difference. The reconstruction uses both the sharp and nonsharp high mechanisms and proves the candidate's global lift. It does not avoid an unproved compatibility step by changing the statement. The equality boundary at five belongs to the all-low alternative, and the equality boundary at \(81/16\) belongs to the literal sharp alternative when that plane is selected. The complete high catalogue excludes a missing greater-than-sharp case.

### 4.6 Disconnected objects, nonseparated objects and attainment

Both texts first prove the connected separated bound on the entire connected separated domain, then apply the exact `D-COMP` identity. Termwise bounding each leaf is justified because its coefficient is nonnegative and the coefficients sum to one. A leaf can have different local scores or sharpness from its parent; it remains covered by the already established entire connected domain. No local condition is assumed to survive component averaging.

For a non-all-separated partition, one of the fifteen separation inequalities fails, so \(s_\pi\le14\). This is precisely the antecedent of `D-NONSEP`, with original token identity retained even at loops. Together these alternatives cover the complete domain, including the one-class partition, singleton classes, parallel edges and arbitrary class counts.

The reconstruction repeats the exact fifteen ordered endpoint pairs of `D-ATTAIN`; each entry agrees with the candidate's premise and the dependency bundle. It invokes that premise's exact score and six-class membership, rather than introducing an unaudited numerical witness. A partition set on thirty fixed tokens is finite and nonempty, and that witness attains the universal upper bound. Both therefore prove an actual maximum equal to \(171/16\), not only a supremum or a special-case equality.

### 4.7 Matrix and measurable-game conclusion

Candidate Section 8 supplies explicit row and column index bijections. Reconstruction Section 6 selects arbitrary bijections on the same finite labelled sets. This is exactly the same affine matrix up to indexing; `D-MATRIX` permits every such labelling. No column is removed, and the row at zero is present.

For each nonzero frequency, a coordinate vector pairs the sixteen rows by a fixed-point-free translation with complementary column entries. Both proofs therefore establish exactly eight ones per column. Both establish pairwise column distinctness by evaluating first at zero to identify the constant, then at the coordinate rows to identify the frequency. These directly verify every structural hypothesis of `D-MATRIX` for \(m=16\) and \(n=30\).

The arbitrary column-index bijection induces a bijection on all partitions, actual classes and fair-bit assignments. For every matched row and assignment the token sum is identical. Thus maxima and expectations agree, giving \(A_M(\tau)=A_4(\pi)\) on the entire unrestricted partition domains. This is exactly candidate Section 8's explicit pullback argument, with no assumption of separation or connectedness.

The same infinite game is used on both sides of the dependency application, including all arbitrary measurable strategies and the stipulated completed-measure versions. Both arguments use the exact theorem after checking its finite hypotheses; neither substitutes finite-coordinate strategies for the contracted supremum. Finally,
\[
\frac{1}{30}\frac{171}{16}=\frac{171}{480}=\frac{57}{160},
\]
so the final bound has the required normalization and direction.

## 5. Brief, provenance and new-candidate test

The supplied brief contains the exact contract, the same eight named promoted theorem interfaces and no strategy hints. It does not prescribe an ordered derivation or an intermediate lemma. The reconstruction meets this brief by deriving the three exact conclusions from those interfaces. A no-hint brief alone would not make any proof of the same conclusion validating; Sections 3–4 above separately check the actual mechanisms against the candidate.

The author manifest describes a nonisolated producing context with earlier preparation and author-owned drafts. Its references were read only as text and were not followed. The reconstruction manifest names exactly the fixed statement, claim contract, no-hint brief and promoted-dependency bundle as its mathematical input files. Their recorded hashes agree with the actual comparator inputs. It reports no exposure to the candidate, author history, source proofs, audit, checklist or search material. Nothing in the available texts contradicts that manifest. This verifies the stated input boundary at the available-record level; it does not purport to inspect inaccessible conversation history.

The reconstructed affine-mask proof, combined coordinate formula, reversal expectation calculation, exact orbit transport, full-class renaming, local-case common refinement, component averaging, attainment and matrix specialization all have the explicit candidate counterparts established above. They preserve every contracted object, hypothesis, dependency and required output. No reconstruction-only mathematical dependency is present. No substantive candidate step is bypassed by a changed theorem or new mechanism. The small changes of coordinates, proof presentation and order are analytic refinements of the same operations, with their exact identities supplied above. Consequently the reconstruction does not require a separate new-candidate cadence merely to validate this candidate version.

## 6. Exact verdict and limits

**PASS**: `RECONSTRUCTION_v1.md` at SHA256 `14772e0f252f5db8a7e4622c3546376727f580d5d23bf3c02d01c5db3c0a4c7e` is mathematically correct relative to the eight exact supplied premises, proves all of `FINAL-ASSEMBLY-001` version 1 on its contracted domains, and reconstructs the mechanism of `CANDIDATE_PROOF_v1.md` at SHA256 `beba89e10579a1a1bf81417d1f64f22b24cfff5734f3710e43d06114fcc11c5f` under the accepted no-hint brief.

No missing hypothesis, quantifier mismatch, changed required output, circular invocation, unsupported local-to-global assertion, additional dependency or nonvalidating alternate mechanism was found. This is an exact version-bound comparison verdict, not a source-theorem audit, leakage verdict, hostile audit, checklist supplement, promotion record or different-family review. No claim status is advanced by this document alone.
