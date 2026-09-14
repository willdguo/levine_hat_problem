# Hostile audit: R-ZEROSHARP-AVG-WEAK-001 v2

Status: **FINAL, VERSION-BOUND PASS**

## Verdict

**PASS** for the immutable candidate whose authenticated core files are:

- CLAIM_CONTRACT_v2.md — SHA-256 372a56237be4519c46b51ef8d6cc75beb60b2bb4e5f4bd13e339571310a09842
- CANDIDATE_PROOF_v2.md — SHA-256 daee5d6aaeabfb62caaa9ef53160cd96ea7daf6f2a527a5683e78501aec65b62
- PROMOTED_DEPENDENCIES_v2.md — SHA-256 07cf0f5a0cbf1028e410f3981a111679f49b3f9da7fef28e3c3c8f5e4409af91

Exact audited theorem:

\[
A_4(\Pi)\le \frac{2415}{224}=\frac{345}{32}
\quad\text{for every admissible }\Pi,
\qquad
V_2\le\frac{161}{448}=\frac{805}{2240}.
\]

No mathematical, citation, object-identity, dependency, quantifier, polarity, incidence, marginal-law, case-coverage, edge-case, or arithmetic defect was found. No counterexample was found. This verdict does not promote the candidate and does not discharge later blind-reconstruction, comparison, promotion, or publication-package gates.

## 1. Authority and input authentication

The sole evidentiary authority was AUDITS/R-ZEROSHARP-AVG-WEAK-001_v2_hostile_input_manifest_v1.md. Every allowlisted input was authenticated before its content was used.

| Input | Actual bytes | Actual LF | Actual SHA-256 | Result |
|---|---:|---:|---|---|
| PROOF_WEAK/STATEMENT_WEAK.md | 3,061 | 70 | 968a761ae66a8e32616c458da38448f927b19d14be106ad96c1165b3744e34a4 | PASS |
| CANDIDATES/R-ZEROSHARP-AVG-WEAK-001-v2/CLAIM_CONTRACT_v2.md | 5,897 | 112 | 372a56237be4519c46b51ef8d6cc75beb60b2bb4e5f4bd13e339571310a09842 | PASS |
| CANDIDATES/R-ZEROSHARP-AVG-WEAK-001-v2/CANDIDATE_PROOF_v2.md | 9,135 | 256 | daee5d6aaeabfb62caaa9ef53160cd96ea7daf6f2a527a5683e78501aec65b62 | PASS |
| CANDIDATES/R-ZEROSHARP-AVG-WEAK-001-v2/PROMOTED_DEPENDENCIES_v2.md | 7,471 | 159 | 07cf0f5a0cbf1028e410f3981a111679f49b3f9da7fef28e3c3c8f5e4409af91 | PASS |
| CANDIDATES/R-ZEROSHARP-AVG-WEAK-001-v2/PACKAGE_MANIFEST_v2.sha256 | 1,008 | 10 | 46d48fd28ae976f7a1efdaae0a89539ea4b3f5ad3e724175b1972a7b1641fdbd | PASS |
| /Users/williamguo/Downloads/levine_hat_improved_upper.pdf | 252,745 | binary | 392d088130026a24f9024153c56832f0f343c6472861191dbd7b24c53b7f18b1 | PASS |
| AUDIT_CHECKLIST.md, revision AC-0063 | 170,422 | 2,098 | 25b4ad5b1870ace1f247e3fcfcd7ef4657852299ad53c869c8cc4b30dc81bfe7 | PASS |

The package-manifest entries for the allowlisted candidate core, statement, and source PDF agree with the independently measured hashes. Targets not allowlisted by the hostile-input manifest were not opened and are not used as hidden premises; the frozen dependency view instead supplies the exact dependency statements and their content identities.

## 2. Source PDF verification

The authenticated source is a six-page, unencrypted PDF. Text extraction and rendering of all six pages agree and reveal no clipped, overlapped, missing, or unreadable mathematical content.

- Pages 1–2 state and prove the balanced-matrix hint directly for measurable infinite strategies, including the null collision event and measurable least-choice handling. Section 2 gives the affine matrices, all \(2(2^d-1)\) distinct balanced columns, and \(V_2\le [2(2^d-1)]^{-1}\max_\pi A_d(\pi)\); at \(d=4\) the denominator is 30.
- Page 3 states Proposition 3 exactly: \(A_3\le81/16\), exactly 3,920 labelled equality partitions, every other partition \(A_3\le161/32\), and eight equality orbits under \(AGL(3,2)\). It also fixes the token order \((1,0),(1,1),\ldots,(7,0),(7,1)\).
- Page 4 states that affine expansion of the eight Appendix representatives produces 3,920 distinct labelled equality partitions and that the symmetry-free equality count is also 3,920, hence the orbit union is the full equality set.
- Page 5 independently states the same sevenfold score incidence inequality and its fixed-state maximum direction and marginal-bit justification. The candidate nevertheless proves this step itself.
- Page 6 gives the eight Appendix A restricted-growth representatives. They match \(E_0,\ldots,E_7\) in the dependency view and \(F_0,\ldots,F_7\) in the candidate entry for entry.

The source theorem, not its imperative reproduction commands or unattached computation summary, is used as the external mathematical premise.

## 3. Literal catalog identity and the first v1 repair

The proof’s catalog comparison is valid in two distinct stages.

First, the selected-one and fixed-plane catalog definitions use the same ordered fourteen-token domain, the same five endpoint-owner templates, the same reversal-bit convention, the same parity predicates with masks 75, 51, 45, and 30, the same \(GL(3,2)\) frequency action, and the same RGS relabeling. These complete extensional definitions imply
\[
\mathcal S_{\rm sel}=\mathcal S_{\rm fp}.
\]

Second, the fixed-plane catalog and source equality set use the same full action
\[
(a,b)\mapsto(Ma,b+a\cdot t).
\]
The candidate correctly derives it from
\[
L_{a,b}(Bx+t)=L_{B^{\mathsf T}a,b+a\cdot t}(x),
\]
and \(B^{\mathsf T}\) ranges over all \(GL(3,2)\). The separately exposed lists satisfy \(F_i=E_i\) for every \(0\le i\le7\). Therefore their orbit unions are literally equal.

An independent regeneration from only the exposed data gave:

| Check | Exact result |
|---|---|
| \(|GL(3,2)|\) | 168 |
| admissible masks for templates 1–5 | 32, 32, 32, 16, 16 |
| five template-image sizes | 1,344; 672; 112; 448; 1,344 |
| pairwise disjoint template images | yes |
| selected/fixed union size | 3,920 |
| eight affine orbit sizes | 336; 336; 1,344; 112; 224; 672; 224; 672 |
| pairwise disjoint affine orbits | yes |
| affine orbit union size | 3,920 |
| selected/fixed minus affine union | 0 |
| affine union minus selected/fixed | 0 |
| score of every union member | exactly \(81/16\) |
| all union members separated | yes |

Thus the inference uses literal generators and actions, not the common cardinality alone. This repairs the selected/fixed/source catalog-closure defect identified for v1.

Transport to an arbitrary hyperplane is well-defined: changing the linear chart composes with \(GL(3,2)\), under which both labelled sets are invariant. Hence a nonmember is outside the complete source equality set and Proposition 3 supplies \(A_3\le161/32\).

## 4. Incidence direction, local rows, and marginal law

For each nonzero \(z\), \(H_z\) has seven nonzero frequencies. The fifteen nonzero normals give fifteen distinct hyperplanes. For each fixed nonzero frequency \(a\), \(a^\perp\) contains eight normals including zero, so exactly seven allowed hyperplanes contain \(a\).

For fixed global bits and row \(x\), every affine-column contribution is consequently counted seven times:
\[
\sum_{z\ne0}T_{z,e}(x)=7T_e(x).
\]
Choosing one global maximizer \(x_e\), including \(x_e=0\) when applicable, and then bounding its value in each restriction by that restriction’s own maximum gives
\[
7\max_xT_e(x)\le\sum_{z\ne0}\max_xT_{z,e}(x).
\]
The direction is correct and is established before expectation.

The map \(V\to H_z^*\) has kernel \(\langle z\rangle\), rank three, and image all eight local functionals. Independent geometry enumeration confirmed fifteen distinct seven-frequency planes, seven incidences per nonzero frequency, eight local functionals per plane, and two global-row preimages per local functional.

For a fixed restriction, its classes are precisely nonempty intersections with surviving global classes. No two owners merge and no owner is resampled. The local maximum depends only on surviving global bits; summing absent bits out of the global product law leaves the exact independent fair local law. Shared bits across different restrictions remain the same global bits, but only linearity of expectation is used. Therefore
\[
7A_4(\Pi)\le\sum_{z\ne0}A_3(\Pi|H_z).
\]

Exact stress tests on all bit states of adversarial partitions with one owner, loops, parallel owner pairs, cross-frequency mergers, and disappearing owners reproduced both the statewise incidence inequality and the independently marginalized local expectations.

## 5. Exhaustive cases, quantifiers, and edge cases

For every partition, \(s_\Pi\) is an integer in \([0,15]\).

1. If \(s_\Pi\le14\), the exact promoted SLE14 premise gives \(A_4\le171/16\).
2. If \(s_\Pi=15\) and at least one restriction is in the literal selected catalog, the exact promoted selected-one premise gives \(A_4\le171/16\). The proof requires only one plane and permits any number of additional selected planes.
3. If \(s_\Pi=15\) and no restriction is in the selected catalog, all fifteen restrictions remain separated and, by the proved catalog identity and source gap, each has \(A_3\le161/32\). The incidence inequality yields the target.

The split is disjoint and exhaustive. It covers every class count, same-owner complementary pair, parallel owner pair, cross-frequency merger, class disappearing on restriction, shared owner among restrictions, zero or multiple selected planes, all fifteen hyperplanes, and the zero global row. No independence or compatibility among different restrictions is assumed.

Exact global refutation fixtures gave:

| Fixture | \(C\) | \(s_\Pi\) | selected planes | \(A_4\) | Applicable branch result |
|---|---:|---:|---:|---:|---|
| all tokens merged | 1 | 0 | 0 | \(15/2\) | \(s\le14\), safe |
| two owners separated by \(b\) | 2 | 15 | 0 | \(19/2\) | zero-selected, safe |
| exactly one complementary loop | 2 | 14 | 0 | \(19/2\) | \(s\le14\), safe |
| \(F_0\) embedded on \(H_8\) | 6 | 15 | 1 | \(329/32\) | selected-one, safe |
| mixed loops and cross-frequency mergers | 5 | 12 | 0 | \(309/32\) | \(s\le14\), safe |

These fixtures are refutation attempts and edge-case checks, not premises of the universal proof.

## 6. Exact arithmetic and the second v1 repair

All arithmetic checks pass:

\[
\frac1{7}\,15\,\frac{161}{32}
=\frac{2415}{224}
=\frac{345}{32},
\qquad
\frac{171}{16}=\frac{2394}{224}<\frac{2415}{224},
\]
\[
\frac1{30}\frac{2415}{224}
=\frac{161}{448}
=\frac{805}{2240}
=\frac{23}{64}.
\]

Further scope checks give
\[
\frac{2415}{224}-\frac{171}{16}=\frac3{32},\qquad
\frac{809}{2240}-\frac{805}{2240}=\frac1{560},\qquad
\frac{161}{448}-\frac{57}{160}=\frac1{320}.
\]

The zero-selected endpoint is nonstrict equality; only the first two branches are strict relative to \(2415/224\). Every allowlisted v2 title, theorem, conclusion, and manifest label uses the replacement endpoints \(2415/224\) and \(805/2240\). Occurrences of \(171/16\) are expressly stronger branch premises or historical comparisons, never the completion target. This passes the AC-429 endpoint-label repair.

## 7. Citations, dependency use, and polarity

- SLE14, selected-one, and fixed-plane are cited with their exact theorem statements and content hashes in the frozen dependency view.
- The exact source PDF hash is consistent in the contract, dependency view, package manifest, and hostile manifest.
- P-ZSC-UNION-001 is expressly excluded and is not used.
- The desired three-catalog identity is not authorized as a premise; the candidate derives it from the exposed literal data.
- The source second-value clause is used as a source theorem, not inferred from equality counts and not relabeled as a promoted computation.
- The proof compares labelled partition objects and \(A_3\) scores. It does not identify opposing one-sided loss polarities, so no hidden complement or sign convention enters the catalog equality.
- The incidence lemma is elementary and direct, not circular. The source reduction and Proposition 3 are strictly prior external premises; the promoted branch theorems do not depend on this candidate according to the frozen view.

## 8. Defect vector

No defects found.

- Mathematical defects: none.
- Source/citation defects: none.
- Catalog/action/object-identity defects: none.
- Quantifier or edge-case defects: none.
- Endpoint-polarity defects: none.
- Incidence-direction defects: none.
- Marginal-law defects: none.
- Case-exhaustion defects: none.
- Rational-arithmetic defects: none.
- Dependency-circularity or version-identity defects: none.

## 9. AC-001 through AC-435 matrix

A PASS means the item is applicable and satisfied. N/A means its named antecedent mechanism or artifact is absent from this analytic candidate. Route-specific one-shot, coding, gluing, frontier, archive, schema, execution, and publication mechanisms are not silently imported merely because they appear in the append-only checklist.

| ID | Result | Evidence or reason |
|---|---|---|
| AC-001 | PASS | Contract 7–18 and proof 7–18 use all 30 labelled affine tokens and all 16 rows, expressly including zero. |
| AC-002 | PASS | Contract 16–18 and proof 197–236 quantify over every partition, class count, loop, parallel pattern, and cross-frequency merger. |
| AC-003 | PASS | Proof 36–40 and 188–192 preserves global owner identity; absent owners vanish and surviving owners are neither split nor merged. |
| AC-004 | PASS | Proof 180–193 first proves the fixed-state maximum inequality in the required direction and only then averages. |
| AC-005 | PASS | Proof 174–179 counts seven nonzero normals per nonzero frequency and excludes the zero normal. |
| AC-006 | PASS | All local objects are restrictions of one fixed global partition; no converse gluing or pairwise-sufficiency claim is made. |
| AC-007 | PASS | The proof uses exact promoted/source orbit-union premises and a common action; independent expansion gave the stated eight orbit sizes and exact union. |
| AC-008 | PASS | Every decisive comparison is rational; independent exact arithmetic reproduced all endpoints and gaps. |
| AC-009 | PASS | Catalog identity is derived from literal definitions and orbit unions, and incidence is proved directly; neither restates the target. |
| AC-010 | PASS | Source PDF pp. 1–2 proves the measurable infinite-stack reduction and null-event handling; p. 2 gives n=30; proof 240–248 applies it exactly. |
| AC-011 | N/A | this artifact is a proof, not a claimed counterexample. |
| AC-012 | PASS | Proof 229–236 gives disjoint exhaustive integer and catalog-membership alternatives and covers disappearing classes. |
| AC-013 | PASS | Contract 32–58 and the frozen dependency view state exact premise contents and hashes; no stronger certainty is claimed. |
| AC-014 | PASS | No new computation is a premise. The external Proposition 3 is cited as a source theorem; the new catalog equality and incidence steps are proved. |
| AC-015 | PASS | The authenticated PDF was treated only as mathematical source content. |
| AC-016 | N/A | no reconstruction brief or leakage verdict is within this hostile-audit input boundary. |
| AC-017 | N/A | antecedent absent; v2 uses no R-WALSH/wave1 mechanism or artifact. |
| AC-018 | N/A | antecedent absent; v2 uses no R-WALSH/wave1 mechanism or artifact. |
| AC-019 | N/A | antecedent absent; v2 uses no R-WALSH/wave1 mechanism or artifact. |
| AC-020 | N/A | antecedent absent; v2 uses no R-WALSH/wave1 mechanism or artifact. |
| AC-021 | N/A | antecedent absent; v2 uses no R-CUT/leakage-v1 mechanism or artifact. |
| AC-022 | N/A | antecedent absent; v2 uses no R-GRANK/kill-v1 mechanism or artifact. |
| AC-023 | N/A | antecedent absent; v2 uses no R-GRANK/kill-v1 mechanism or artifact. |
| AC-024 | N/A | antecedent absent; v2 uses no R-GRANK/kill-v1 mechanism or artifact. |
| AC-025 | N/A | antecedent absent; v2 uses no R-WALSH/wave3 mechanism or artifact. |
| AC-026 | N/A | antecedent absent; v2 uses no R-WALSH/wave3 mechanism or artifact. |
| AC-027 | N/A | antecedent absent; v2 uses no R-WALSH/wave1 mechanism or artifact. |
| AC-028 | N/A | antecedent absent; v2 uses no R-WALSH/wave3 mechanism or artifact. |
| AC-029 | PASS | Proof 42–153 keeps labelled endpoint relations, token order, reversal parity, RGS encoding, affine action, and complete orbit unions distinct. |
| AC-030 | PASS | Proof 180–193 compares one fixed global maximizing row with each local maximum and counts every frequency seven times; no ceiling mechanism is invoked. |
| AC-031 | N/A | no local-to-global gluing certificate or sufficiency argument is used. |
| AC-032 | PASS | Proof 204–230 allows one, many, or zero selected planes and never infers a shared-state law from local expectations. |
| AC-033 | N/A | antecedent absent; v2 uses no R-WALSH/wave4 mechanism or artifact. |
| AC-034 | N/A | antecedent absent; v2 uses no R-DIRECT/kill-v1 mechanism or artifact. |
| AC-035 | N/A | antecedent absent; v2 uses no R-DIRECT/kill-v1 mechanism or artifact. |
| AC-036 | N/A | antecedent absent; v2 uses no R-WALSH/wave5 mechanism or artifact. |
| AC-037 | N/A | antecedent absent; v2 uses no R-WALSH/wave5 mechanism or artifact. |
| AC-038 | N/A | antecedent absent; v2 uses no R-WALSH/wave5 mechanism or artifact. |
| AC-039 | N/A | antecedent absent; v2 uses no R-WALSH/wave5 mechanism or artifact. |
| AC-040 | N/A | antecedent absent; v2 uses no R-OSLACK/wave2 mechanism or artifact. |
| AC-041 | N/A | antecedent absent; v2 uses no R-OSLACK/wave2 mechanism or artifact. |
| AC-042 | N/A | antecedent absent; v2 uses no R-OSLACK/wave2 mechanism or artifact. |
| AC-043 | N/A | antecedent absent; v2 uses no R-OSLACK/wave2 mechanism or artifact. |
| AC-044 | N/A | antecedent absent; v2 uses no R-OSLACK/wave2 mechanism or artifact. |
| AC-045 | N/A | antecedent absent; v2 uses no R-GRANK5/kill-v1 mechanism or artifact. |
| AC-046 | N/A | antecedent absent; v2 uses no R-GRANK5/kill-v1 mechanism or artifact. |
| AC-047 | N/A | antecedent absent; v2 uses no R-GRANK5/kill-v1 mechanism or artifact. |
| AC-048 | N/A | antecedent absent; v2 uses no R-GRANK5/kill-v1 mechanism or artifact. |
| AC-049 | N/A | antecedent absent; v2 uses no R-PC/root-v1 mechanism or artifact. |
| AC-050 | N/A | antecedent absent; v2 uses no R-PC/root-v1 mechanism or artifact. |
| AC-051 | N/A | antecedent absent; v2 uses no R-PC/root-v1 mechanism or artifact. |
| AC-052 | N/A | antecedent absent; v2 uses no R-PC/root-v1 mechanism or artifact. |
| AC-053 | N/A | antecedent absent; v2 uses no R-WALSH/wave6 mechanism or artifact. |
| AC-054 | N/A | antecedent absent; v2 uses no R-WALSH/wave6 mechanism or artifact. |
| AC-055 | N/A | antecedent absent; v2 uses no R-WALSH/wave6 mechanism or artifact. |
| AC-056 | N/A | antecedent absent; v2 uses no R-WALSH/wave6 mechanism or artifact. |
| AC-057 | N/A | antecedent absent; v2 uses no R-WALSH/wave6 mechanism or artifact. |
| AC-058 | N/A | antecedent absent; v2 uses no R-WALSH/wave6 mechanism or artifact. |
| AC-059 | N/A | antecedent absent; v2 uses no R-OSLACK/wave3 mechanism or artifact. |
| AC-060 | N/A | antecedent absent; v2 uses no R-OSLACK/wave3 mechanism or artifact. |
| AC-061 | N/A | antecedent absent; v2 uses no R-OSLACK/wave3 mechanism or artifact. |
| AC-062 | N/A | antecedent absent; v2 uses no R-OSLACK/wave3 mechanism or artifact. |
| AC-063 | N/A | antecedent absent; v2 uses no R-OSLACK/wave3 mechanism or artifact. |
| AC-064 | N/A | antecedent absent; v2 uses no R-OSLACK/wave3 mechanism or artifact. |
| AC-065 | N/A | antecedent absent; v2 uses no R-PC/candidate-v1 mechanism or artifact. |
| AC-066 | N/A | antecedent absent; v2 uses no R-PC/candidate-v1 mechanism or artifact. |
| AC-067 | N/A | antecedent absent; v2 uses no R-PC/candidate-v1 mechanism or artifact. |
| AC-068 | N/A | antecedent absent; v2 uses no R-PC/candidate-v1 mechanism or artifact. |
| AC-069 | N/A | antecedent absent; v2 uses no R-PC/candidate-v1 mechanism or artifact. |
| AC-070 | N/A | antecedent absent; v2 uses no R-PC/candidate-v1 mechanism or artifact. |
| AC-071 | N/A | antecedent absent; v2 uses no R-OSLACK/root-aggregate-v1 mechanism or artifact. |
| AC-072 | N/A | antecedent absent; v2 uses no R-OSLACK/root-aggregate-v1 mechanism or artifact. |
| AC-073 | N/A | antecedent absent; v2 uses no R-OSLACK/EPD-v1 mechanism or artifact. |
| AC-074 | N/A | antecedent absent; v2 uses no R-OSLACK/EPD-v1 mechanism or artifact. |
| AC-075 | N/A | antecedent absent; v2 uses no R-OSLACK/EPD-v1 mechanism or artifact. |
| AC-076 | N/A | antecedent absent; v2 uses no R-OSLACK/AS-v1 mechanism or artifact. |
| AC-077 | N/A | antecedent absent; v2 uses no R-OSLACK/AS-v1 mechanism or artifact. |
| AC-078 | N/A | antecedent absent; v2 uses no R-OSLACK/AS-v1 mechanism or artifact. |
| AC-079 | N/A | antecedent absent; v2 uses no R-WALSH/wave7 mechanism or artifact. |
| AC-080 | N/A | antecedent absent; v2 uses no R-WALSH/wave7 mechanism or artifact. |
| AC-081 | N/A | antecedent absent; v2 uses no R-WALSH/wave7 mechanism or artifact. |
| AC-082 | N/A | antecedent absent; v2 uses no R-WALSH/wave7 mechanism or artifact. |
| AC-083 | N/A | antecedent absent; v2 uses no R-WALSH/wave7 mechanism or artifact. |
| AC-084 | N/A | antecedent absent; v2 uses no R-WALSH/wave7 mechanism or artifact. |
| AC-085 | N/A | antecedent absent; v2 uses no R-PC/leakage-v1 mechanism or artifact. |
| AC-086 | N/A | antecedent absent; v2 uses no R-OSLACK/wave4 mechanism or artifact. |
| AC-087 | N/A | antecedent absent; v2 uses no R-OSLACK/wave4 mechanism or artifact. |
| AC-088 | N/A | antecedent absent; v2 uses no R-OSLACK/wave4 mechanism or artifact. |
| AC-089 | N/A | antecedent absent; v2 uses no R-OSLACK/wave4 mechanism or artifact. |
| AC-090 | N/A | antecedent absent; v2 uses no R-OSLACK/wave4 mechanism or artifact. |
| AC-091 | N/A | antecedent absent; v2 uses no R-OSLACK/VW-v1 mechanism or artifact. |
| AC-092 | N/A | antecedent absent; v2 uses no R-OSLACK/VW-v1 mechanism or artifact. |
| AC-093 | N/A | antecedent absent; v2 uses no R-OSLACK/VW-v1 mechanism or artifact. |
| AC-094 | N/A | antecedent absent; v2 uses no R-OSLACK/wave5 mechanism or artifact. |
| AC-095 | N/A | antecedent absent; v2 uses no R-OSLACK/wave5 mechanism or artifact. |
| AC-096 | N/A | antecedent absent; v2 uses no R-OSLACK/wave5 mechanism or artifact. |
| AC-097 | N/A | antecedent absent; v2 uses no R-OSLACK/wave5 mechanism or artifact. |
| AC-098 | N/A | antecedent absent; v2 uses no R-OSLACK/wave5 mechanism or artifact. |
| AC-099 | N/A | antecedent absent; v2 uses no R-WALSH/wave8 mechanism or artifact. |
| AC-100 | N/A | antecedent absent; v2 uses no R-WALSH/wave8 mechanism or artifact. |
| AC-101 | N/A | antecedent absent; v2 uses no R-WALSH/wave8 mechanism or artifact. |
| AC-102 | N/A | antecedent absent; v2 uses no R-WALSH/wave8 mechanism or artifact. |
| AC-103 | N/A | antecedent absent; v2 uses no R-WALSH/wave8 mechanism or artifact. |
| AC-104 | N/A | antecedent absent; v2 uses no R-WALSH/wave8 mechanism or artifact. |
| AC-105 | N/A | antecedent absent; v2 uses no R-OSLACK/root-R3EG-v1 mechanism or artifact. |
| AC-106 | N/A | antecedent absent; v2 uses no R-OSLACK/root-R3EG-v1 mechanism or artifact. |
| AC-107 | N/A | antecedent absent; v2 uses no R-OSLACK/root-R3EG-v1 mechanism or artifact. |
| AC-108 | N/A | antecedent absent; v2 uses no R-OSLACK/root-R3EG-v1 mechanism or artifact. |
| AC-109 | N/A | antecedent absent; v2 uses no R-DIRECT/wave2 mechanism or artifact. |
| AC-110 | N/A | antecedent absent; v2 uses no R-DIRECT/wave2 mechanism or artifact. |
| AC-111 | N/A | antecedent absent; v2 uses no R-DIRECT/wave2 mechanism or artifact. |
| AC-112 | N/A | antecedent absent; v2 uses no R-DIRECT/wave2 mechanism or artifact. |
| AC-113 | N/A | antecedent absent; v2 uses no R-OSLACK/B-v1 mechanism or artifact. |
| AC-114 | N/A | antecedent absent; v2 uses no R-OSLACK/B-v1 mechanism or artifact. |
| AC-115 | N/A | antecedent absent; v2 uses no R-OSLACK/B-v1 mechanism or artifact. |
| AC-116 | N/A | antecedent absent; v2 uses no R-OSLACK/B-v1 mechanism or artifact. |
| AC-117 | N/A | antecedent absent; v2 uses no R-OSLACK/B-v1 mechanism or artifact. |
| AC-118 | N/A | antecedent absent; v2 uses no R-OSLACK/B-v1 mechanism or artifact. |
| AC-119 | N/A | antecedent absent; v2 uses no R-OSLACK/B-v1 mechanism or artifact. |
| AC-120 | N/A | antecedent absent; v2 uses no R-OSLACK/B-hostile-v1 mechanism or artifact. |
| AC-121 | N/A | antecedent absent; v2 uses no R-OSLACK/B-hostile-v1 mechanism or artifact. |
| AC-122 | N/A | antecedent absent; v2 uses no R-WALSH/wave9 mechanism or artifact. |
| AC-123 | N/A | antecedent absent; v2 uses no R-WALSH/wave9 mechanism or artifact. |
| AC-124 | N/A | antecedent absent; v2 uses no R-WALSH/wave9 mechanism or artifact. |
| AC-125 | N/A | antecedent absent; v2 uses no R-WALSH/wave9 mechanism or artifact. |
| AC-126 | N/A | antecedent absent; v2 uses no R-OSLACK/R3-code-v1 mechanism or artifact. |
| AC-127 | N/A | antecedent absent; v2 uses no R-OSLACK/R3-code-v1 mechanism or artifact. |
| AC-128 | N/A | antecedent absent; v2 uses no R-OSLACK/R3-code-v1 mechanism or artifact. |
| AC-129 | N/A | antecedent absent; v2 uses no R-OSLACK/R3-code-v1 mechanism or artifact. |
| AC-130 | N/A | antecedent absent; v2 uses no R-OSLACK/R3-code-v1 mechanism or artifact. |
| AC-131 | N/A | antecedent absent; v2 uses no R-OSLACK/S14-combination-v1 mechanism or artifact. |
| AC-132 | N/A | antecedent absent; v2 uses no R-OSLACK/S14-combination-v1 mechanism or artifact. |
| AC-133 | N/A | antecedent absent; v2 uses no R-OSLACK/S14-combination-v1 mechanism or artifact. |
| AC-134 | N/A | antecedent absent; v2 uses no R-OSLACK/S14-combination-v1 mechanism or artifact. |
| AC-135 | N/A | antecedent absent; v2 uses no R-OSLACK/S14-combination-v1 mechanism or artifact. |
| AC-136 | N/A | antecedent absent; v2 uses no R-OSLACK/S14-combination-v1 mechanism or artifact. |
| AC-137 | N/A | antecedent absent; v2 uses no R-G6-ORIENTATION/fixed-v1 mechanism or artifact. |
| AC-138 | N/A | antecedent absent; v2 uses no R-G6-ORIENTATION/fixed-v1 mechanism or artifact. |
| AC-139 | N/A | antecedent absent; v2 uses no R-G6-ORIENTATION/fixed-v1 mechanism or artifact. |
| AC-140 | N/A | antecedent absent; v2 uses no R-G6-ORIENTATION/fixed-v1 mechanism or artifact. |
| AC-141 | N/A | antecedent absent; v2 uses no R-G6-ORIENTATION/fixed-v1 mechanism or artifact. |
| AC-142 | N/A | antecedent absent; v2 uses no R-G6-ORIENTATION/fixed-v1 mechanism or artifact. |
| AC-143 | N/A | antecedent absent; v2 uses no R-G6-ORIENTATION/fixed-v1 mechanism or artifact. |
| AC-144 | N/A | antecedent absent; v2 uses no R-WALSH/sle14-v1 mechanism or artifact. |
| AC-145 | N/A | antecedent absent; v2 uses no R-WALSH/sle14-v1 mechanism or artifact. |
| AC-146 | N/A | antecedent absent; v2 uses no R-WALSH/sle14-v1 mechanism or artifact. |
| AC-147 | N/A | antecedent absent; v2 uses no R-WALSH/sle14-v1 mechanism or artifact. |
| AC-148 | N/A | antecedent absent; v2 uses no R-WALSH/sle14-v1 mechanism or artifact. |
| AC-149 | N/A | antecedent absent; v2 uses no R-WALSH/sle14-v1 mechanism or artifact. |
| AC-150 | N/A | antecedent absent; v2 uses no R-WALSH/sle14-v1 mechanism or artifact. |
| AC-151 | N/A | antecedent absent; v2 uses no R-WALSH/sle14-v1 mechanism or artifact. |
| AC-152 | N/A | antecedent absent; v2 uses no R-NONEDGE-MERGE/obstruction-v1 mechanism or artifact. |
| AC-153 | N/A | antecedent absent; v2 uses no R-NONEDGE-MERGE/obstruction-v1 mechanism or artifact. |
| AC-154 | N/A | antecedent absent; v2 uses no R-NONEDGE-MERGE/obstruction-v1 mechanism or artifact. |
| AC-155 | N/A | antecedent absent; v2 uses no R-NONEDGE-MERGE/obstruction-v1 mechanism or artifact. |
| AC-156 | N/A | antecedent absent; v2 uses no R-NONEDGE-MERGE/obstruction-v1 mechanism or artifact. |
| AC-157 | N/A | antecedent absent; v2 uses no R-NONEDGE-MERGE/obstruction-v1 mechanism or artifact. |
| AC-158 | N/A | antecedent absent; v2 uses no R-SIGNED-CODE-INDUCT/signed-domain mechanism or artifact. |
| AC-159 | N/A | antecedent absent; v2 uses no R-SIGNED-CODE-INDUCT/bit-encoding mechanism or artifact. |
| AC-160 | N/A | antecedent absent; v2 uses no R-SIGNED-CODE-INDUCT/minimum-certificate mechanism or artifact. |
| AC-161 | N/A | antecedent absent; v2 uses no R-SIGNED-CODE-INDUCT/route-scope mechanism or artifact. |
| AC-162 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/ancestor-chain mechanism or artifact. |
| AC-163 | PASS | No count-only orbit inference occurs: definitions are compared extensionally, then representative lists and the full common action are compared. |
| AC-164 | N/A | the proof compares labelled relation sets and A-scores; it uses no one-sided loss-pruning polarity. |
| AC-165 | PASS | All frozen inputs were authenticated before content review; the candidate and manifest versions were not rewritten. |
| AC-166 | N/A | no textual/numeric serialized ordering or canonical-sort claim is used. |
| AC-167 | N/A | no shortcut bucket or loss-skipping census is used. |
| AC-168 | N/A | no augmented frontier classification is used. |
| AC-169 | N/A | no interface frontier is cited. |
| AC-170 | PASS | Proof 204–230 tests membership over all fifteen restrictions; one nonselected restriction is never treated as zero selected planes. |
| AC-171 | N/A | no reported exception witness is used. |
| AC-172 | N/A | no frontier orbit/relation accounting is used. |
| AC-173 | PASS | The fixed-plane catalog is only one dependency; the universal result also uses the exact SLE14 and selected-one premises plus the proved zero-selected average. |
| AC-174 | PASS | The dependency view exposes the token order, templates, parity predicates, action, and two separately named representative lists; the proof derives identity. |
| AC-175 | N/A | no changing G7/G8 quotient transition is used. |
| AC-176 | N/A | no raw-preimage accounting is used. |
| AC-177 | N/A | no intermediate certificate method label is used. |
| AC-178 | N/A | no independent line-cover mechanism is used. |
| AC-179 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/orbit-count-lower-bound mechanism or artifact. |
| AC-180 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/relative-frequency-embedding mechanism or artifact. |
| AC-181 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/selected-plane-threshold mechanism or artifact. |
| AC-182 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/two-plane-threshold mechanism or artifact. |
| AC-183 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/marked-augmentation mechanism or artifact. |
| AC-184 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/two-plane-gluing mechanism or artifact. |
| AC-185 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/marked-pair-accounting mechanism or artifact. |
| AC-186 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/restriction-packing-marginals mechanism or artifact. |
| AC-187 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/restriction-packing-feasibility mechanism or artifact. |
| AC-188 | PASS | Every derived fact used downstream is either explicitly authorized by the source/promoted view or proved in proof §2–§3. |
| AC-189 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/provisional-preflight-status mechanism or artifact. |
| AC-190 | N/A | no equality of opposite loss functionals or loss histograms is invoked; identity is at the labelled-relation level. |
| AC-191 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/filter-serialization mechanism or artifact. |
| AC-192 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/candidate-archive-closure mechanism or artifact. |
| AC-193 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/ultralow-intrinsic-closure mechanism or artifact. |
| AC-194 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/marked-group-action mechanism or artifact. |
| AC-195 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/marked-parent-accounting mechanism or artifact. |
| AC-196 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/partial-matching-gluing mechanism or artifact. |
| AC-197 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/union-census-accounting mechanism or artifact. |
| AC-198 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/union-frontier-serialization mechanism or artifact. |
| AC-199 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/coverage-and-scope mechanism or artifact. |
| AC-200 | N/A | no archive is an input to this candidate. |
| AC-201 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/raw-vs-logical-tar-enumeration mechanism or artifact. |
| AC-202 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/runner-source-binding mechanism or artifact. |
| AC-203 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/full-group-before-subgroup-normalization mechanism or artifact. |
| AC-204 | N/A | this is a mathematical hostile audit, not a backend-schema audit. |
| AC-205 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/text-role-closure mechanism or artifact. |
| AC-206 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/binary-index-referents mechanism or artifact. |
| AC-207 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/resource-and-restart-semantics mechanism or artifact. |
| AC-208 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/current-schema-reuse-identity mechanism or artifact. |
| AC-209 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/shard-bind-path-bijection mechanism or artifact. |
| AC-210 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/resource-log-codec mechanism or artifact. |
| AC-211 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/stage-resource-composition mechanism or artifact. |
| AC-212 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/restart-resource-continuity mechanism or artifact. |
| AC-213 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/peak-rss-measurement mechanism or artifact. |
| AC-214 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/workspace-byte-measure mechanism or artifact. |
| AC-215 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/empty-frontier-calibration mechanism or artifact. |
| AC-216 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/optional-bound-availability mechanism or artifact. |
| AC-217 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/cross-role-packing-canonicality mechanism or artifact. |
| AC-218 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/residual-parent-referent mechanism or artifact. |
| AC-219 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/single-digest-referent mechanism or artifact. |
| AC-220 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/acyclic-role-evidence mechanism or artifact. |
| AC-221 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/canonical-obstruction-lexemes mechanism or artifact. |
| AC-222 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/closed-resource-limit-vocabulary mechanism or artifact. |
| AC-223 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/proved-auxiliary-envelope mechanism or artifact. |
| AC-224 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/emergency-abort-reserve mechanism or artifact. |
| AC-225 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/statistic-file-object-map mechanism or artifact. |
| AC-226 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/immutable-snapshot-paths mechanism or artifact. |
| AC-227 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/no-false-boundary-closure mechanism or artifact. |
| AC-228 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/authority-carrier-chain mechanism or artifact. |
| AC-229 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/prerequisite-root-codec mechanism or artifact. |
| AC-230 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/stage-vs-work-prerequisite-identity mechanism or artifact. |
| AC-231 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/role-time-prerequisite-resolution mechanism or artifact. |
| AC-232 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/runtime-config-codec mechanism or artifact. |
| AC-233 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/root-and-path-ownership mechanism or artifact. |
| AC-234 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/source-dependency-closure mechanism or artifact. |
| AC-235 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/all-executable-source-ownership mechanism or artifact. |
| AC-236 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/build-input-output-separation mechanism or artifact. |
| AC-237 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/no-same-stage-input-cycle mechanism or artifact. |
| AC-238 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/single-field-production mechanism or artifact. |
| AC-239 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/schema-before-source mechanism or artifact. |
| AC-240 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/single-run-id-owner mechanism or artifact. |
| AC-241 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/retry-generation-allocation mechanism or artifact. |
| AC-242 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/no-future-certificate-hash mechanism or artifact. |
| AC-243 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/build-known-parent-parser mechanism or artifact. |
| AC-244 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/legal-stage-context-table mechanism or artifact. |
| AC-245 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/semantic-evidence-codecs mechanism or artifact. |
| AC-246 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/durable-prelaunch-population mechanism or artifact. |
| AC-247 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/replayable-process-cpu-population mechanism or artifact. |
| AC-248 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/wall-reading-delta mechanism or artifact. |
| AC-249 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/retry-effort-evidence mechanism or artifact. |
| AC-250 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/rss-raw-and-membership-evidence mechanism or artifact. |
| AC-251 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/workspace-snapshot-evidence mechanism or artifact. |
| AC-252 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/noncircular-finalization mechanism or artifact. |
| AC-253 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/hard-resource-meaning mechanism or artifact. |
| AC-254 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/residual-budget-before-launch mechanism or artifact. |
| AC-255 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/all-segment-durability mechanism or artifact. |
| AC-256 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/resource-policy-identity mechanism or artifact. |
| AC-257 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/attempt-status-total-map mechanism or artifact. |
| AC-258 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/boot-clock-epoch mechanism or artifact. |
| AC-259 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/emergency-failure-channel mechanism or artifact. |
| AC-260 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/root-policy-before-normative-bytes mechanism or artifact. |
| AC-261 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/no-certificate-self-digest mechanism or artifact. |
| AC-262 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/io-failure-lexemes mechanism or artifact. |
| AC-263 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/failure-phase-coverage mechanism or artifact. |
| AC-264 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/failure-envelope-independent-of-bad-input mechanism or artifact. |
| AC-265 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/done-publication-crash-states mechanism or artifact. |
| AC-266 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/failure-of-mandatory-evidence mechanism or artifact. |
| AC-267 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/abort-count-by-phase mechanism or artifact. |
| AC-268 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/abort-shard-bind-biconditional mechanism or artifact. |
| AC-269 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/restart-predecessor-authority mechanism or artifact. |
| AC-270 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/cross-root-resource-object mechanism or artifact. |
| AC-271 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/reducer-publication-state-machine mechanism or artifact. |
| AC-272 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/abort-check-checkpoint mechanism or artifact. |
| AC-273 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/final-certificate-publication-state mechanism or artifact. |
| AC-274 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/resource-aggregate-order mechanism or artifact. |
| AC-275 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/preflight-notstarted-resources mechanism or artifact. |
| AC-276 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-COMP/physical-abort-work-cardinality mechanism or artifact. |
| AC-277 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/domain-partitions-vs-output-shards mechanism or artifact. |
| AC-278 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/closed-empty-artifact-universe mechanism or artifact. |
| AC-279 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/acyclic-role-comparison-chain mechanism or artifact. |
| AC-280 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/logical-vs-run-evidence-layers mechanism or artifact. |
| AC-281 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/build-before-data-authority mechanism or artifact. |
| AC-282 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/fresh-retry-authority mechanism or artifact. |
| AC-283 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/narrow-shared-dependency-allowlist mechanism or artifact. |
| AC-284 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/physical-query-foreign-key mechanism or artifact. |
| AC-285 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/immediate-prerequisite-identity mechanism or artifact. |
| AC-286 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/family-global-reduction mechanism or artifact. |
| AC-287 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/external-closed-world-commit mechanism or artifact. |
| AC-288 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/explicit-operational-supersession mechanism or artifact. |
| AC-289 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/semantic-vs-operational-fields mechanism or artifact. |
| AC-290 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/audited-contract-binding mechanism or artifact. |
| AC-291 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/complete-comparator-branch mechanism or artifact. |
| AC-292 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/comparator-duty-input-coherence mechanism or artifact. |
| AC-293 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/optional-mode-prerequisites mechanism or artifact. |
| AC-294 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/closed-subtype-zero-totals mechanism or artifact. |
| AC-295 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/repeat-vs-retry mechanism or artifact. |
| AC-296 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/logical-vs-comparison-commitment mechanism or artifact. |
| AC-297 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/dependency-intersection-universe mechanism or artifact. |
| AC-298 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/deterministic-fixture-authority mechanism or artifact. |
| AC-299 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/complete-supersession-boundary mechanism or artifact. |
| AC-300 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/bytes-actually-consumed mechanism or artifact. |
| AC-301 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/algorithmic-vs-semantic-counters mechanism or artifact. |
| AC-302 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/maxima-vs-exact-counts mechanism or artifact. |
| AC-303 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/field-complete-certificate-split mechanism or artifact. |
| AC-304 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/no-resource-cap-ratchet mechanism or artifact. |
| AC-305 | PASS | The hostile manifest was fixed before review; no late unauthorized theorem result or conclusion was used. |
| AC-306 | N/A | no parallel kill-lane reconciliation is part of this candidate audit. |
| AC-307 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/fixed-none-unique-predecessor mechanism or artifact. |
| AC-308 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/seed-frontier-pointwise-identity mechanism or artifact. |
| AC-309 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/fiberwise-attachment-product mechanism or artifact. |
| AC-310 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/early-survivor-late-query-partition mechanism or artifact. |
| AC-311 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/terminal-provenance-bijection mechanism or artifact. |
| AC-312 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/single-authoritative-terminal-bucket mechanism or artifact. |
| AC-313 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/digest-stream-semantic-conformance mechanism or artifact. |
| AC-314 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/build-consumed-byte-closure mechanism or artifact. |
| AC-315 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/receipt-authorship-and-commit-point mechanism or artifact. |
| AC-316 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/final-noncommit-before-retry mechanism or artifact. |
| AC-317 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/comparator-lineage-antireplay mechanism or artifact. |
| AC-318 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/gate-prerequisite-version-binding mechanism or artifact. |
| AC-319 | N/A | no discarded event-stream digest is used as mathematical proof. |
| AC-320 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/parser-trust-boundary mechanism or artifact. |
| AC-321 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/auditor-independence mechanism or artifact. |
| AC-322 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/closed-tree-and-runtime-boundary mechanism or artifact. |
| AC-323 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/complete-kill-quorum mechanism or artifact. |
| AC-324 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/acyclic-parser-bootstrap mechanism or artifact. |
| AC-325 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/gate-audit-activation-and-source-self-binding mechanism or artifact. |
| AC-326 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/staged-current-build-data-authority mechanism or artifact. |
| AC-327 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/audited-enforcement-trust-root mechanism or artifact. |
| AC-328 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/transferable-store-authorship mechanism or artifact. |
| AC-329 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/durable-output-before-receipt mechanism or artifact. |
| AC-330 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/idempotent-durable-revocation mechanism or artifact. |
| AC-331 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/unique-job-slot-and-retry-projection mechanism or artifact. |
| AC-332 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/executed-lineage-intersection mechanism or artifact. |
| AC-333 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/platform-and-nonfile-input-boundary mechanism or artifact. |
| AC-334 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/field-complete-plan-supersession mechanism or artifact. |
| AC-335 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/strict-job-manifest-parser mechanism or artifact. |
| AC-336 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/exact-artifact-foreign-key-equations mechanism or artifact. |
| AC-337 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/same-lineage-terminal-candidate-extraction mechanism or artifact. |
| AC-338 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/retry-invariant-projection mechanism or artifact. |
| AC-339 | N/A | the one-shot terminal/universal two-stage route is not a premise of this weaker analytic candidate. |
| AC-340 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/canonical-successor-vocabulary mechanism or artifact. |
| AC-341 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/complete-map-not-summary mechanism or artifact. |
| AC-342 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/explicit-version-coherent-source-lists mechanism or artifact. |
| AC-343 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/row-gap-proof-bearing-boundary mechanism or artifact. |
| AC-344 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/whole-semantic-source-completeness mechanism or artifact. |
| AC-345 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/result-record-receipt-equivalence mechanism or artifact. |
| AC-346 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/true-single-attempt-namespace mechanism or artifact. |
| AC-347 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/local-durable-commit-order mechanism or artifact. |
| AC-348 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/schema-alignment-seal-order mechanism or artifact. |
| AC-349 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/transitive-mathematical-source-closure mechanism or artifact. |
| AC-350 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/exclusive-semantic-wire-trust-ownership mechanism or artifact. |
| AC-351 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/digest-opacity-and-streaming-soundness mechanism or artifact. |
| AC-352 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/typed-completeness-and-same-input-empty-cell mechanism or artifact. |
| AC-353 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/complement-loss-polarity-bridge mechanism or artifact. |
| AC-354 | PASS | Catalog equality has one proof location in candidate proof §2; the dependency view explicitly withholds it as a premise. |
| AC-355 | N/A | no one-shot executable-cadence graph is used by this candidate. |
| AC-356 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/fixed-effective-disposition-invariant mechanism or artifact. |
| AC-357 | PASS | The audit continued through source, proof, arithmetic, fixtures, and all 435 checklist rows after every potential issue. |
| AC-358 | PASS | This appendix records PASS, FAIL, or reasoned N/A separately for every AC-001 through AC-435. |
| AC-359 | N/A | no proof-bearing program is executed by the candidate. |
| AC-360 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/execution-source-and-route-totality mechanism or artifact. |
| AC-361 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/per-execution-control-totality mechanism or artifact. |
| AC-362 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/nonpremise-campaign-log-and-registry-links mechanism or artifact. |
| AC-363 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/private-containing-root-unreachability mechanism or artifact. |
| AC-364 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/runtime-loader-consumer-projection mechanism or artifact. |
| AC-365 | N/A | this is the initial version-bound hostile audit, not a supplemental one-shot hostile audit. |
| AC-366 | N/A | no one-shot complete-cadence manifest is under review. |
| AC-367 | N/A | no blind-reconstruction control mapping is under review. |
| AC-368 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/machine-consumed-artifact-boundary mechanism or artifact. |
| AC-369 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/finite-authorizing-artifact-slots mechanism or artifact. |
| AC-370 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/dual-orchestrator-execution-totality mechanism or artifact. |
| AC-371 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/build-before-theorem-data-authority mechanism or artifact. |
| AC-372 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/stage-specific-control-runner-consumption mechanism or artifact. |
| AC-373 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/postactivation-control-source-self-binding mechanism or artifact. |
| AC-374 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/exact-enforcement-trust-root mechanism or artifact. |
| AC-375 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/retained-cell-encoded-byte-count mechanism or artifact. |
| AC-376 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/actual-role-stage-projection-serialization mechanism or artifact. |
| AC-377 | N/A | the one-shot finite-spine collaboration-ingress mechanism is not a premise of the weaker analytic proof. |
| AC-378 | N/A | no local signing/commit supervisor or sibling-isolation claim is used. |
| AC-379 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/immutable-source-contract-binding mechanism or artifact. |
| AC-380 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/authenticated-logical-member-capability mechanism or artifact. |
| AC-381 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/strict-decoder-field-conservation mechanism or artifact. |
| AC-382 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/private-sealed-construction mechanism or artifact. |
| AC-383 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/two-phase-quarantine-failure-ownership mechanism or artifact. |
| AC-384 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/bounded-archive-declarations-and-streaming mechanism or artifact. |
| AC-385 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/catalog-rank-and-least-action-provenance mechanism or artifact. |
| AC-386 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/numeric-mask-key-order mechanism or artifact. |
| AC-387 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/opaque-action-and-mandatory-domain-agreement mechanism or artifact. |
| AC-388 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/complete-sharp-validation-and-witness-order mechanism or artifact. |
| AC-389 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/closed-minimum-and-query-result-variants mechanism or artifact. |
| AC-390 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/layer-boundary-no-invalid-shells mechanism or artifact. |
| AC-391 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/authenticated-exhaustive-minimum-capability mechanism or artifact. |
| AC-392 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/fixed-none-only-pruning-surface mechanism or artifact. |
| AC-393 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/early-before-late-stage-capability mechanism or artifact. |
| AC-394 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/streamed-assignment-and-replay-domain mechanism or artifact. |
| AC-395 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/packed-catalogue-exactness-and-provenance mechanism or artifact. |
| AC-396 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/factorized-batched-partial-canonicalization mechanism or artifact. |
| AC-397 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/transitive-role-local-semantic-source-closure mechanism or artifact. |
| AC-398 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/compile-link-version-closure mechanism or artifact. |
| AC-399 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/semantic-versus-diagnostic-fields mechanism or artifact. |
| AC-400 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/source-fixture-completeness mechanism or artifact. |
| AC-401 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/explicit-fixed-workload-budget mechanism or artifact. |
| AC-402 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/q0-to-q1-interface-sufficiency mechanism or artifact. |
| AC-403 | N/A | no Q0 source activation or diagnostic execution is involved. |
| AC-404 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/opened-object-identity-through-publication mechanism or artifact. |
| AC-405 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/diagnostic-capability-link-quarantine mechanism or artifact. |
| AC-406 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/exact-boundary-fixture-and-guard-reachability mechanism or artifact. |
| AC-407 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/bounded-exhaustive-factorization-oracle-family mechanism or artifact. |
| AC-408 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/positive-classification-and-owner-injection-fixtures mechanism or artifact. |
| AC-409 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/public-domain-and-rational-limit-fixtures mechanism or artifact. |
| AC-410 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/q0-language-q1-issuance-split mechanism or artifact. |
| AC-411 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/alignment-provenance-capability mechanism or artifact. |
| AC-412 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/compact-streamed-complete-alignment-fiber mechanism or artifact. |
| AC-413 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/complete-source-work-and-traffic-envelope mechanism or artifact. |
| AC-414 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/bounded-stack-frame-placement mechanism or artifact. |
| AC-415 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/action-led-sharp-generator-witness mechanism or artifact. |
| AC-416 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/path-counter-nonsemantic-placement mechanism or artifact. |
| AC-417 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/raw-container-adversary-completeness mechanism or artifact. |
| AC-418 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/inverse-transport-before-row-tie-elimination mechanism or artifact. |
| AC-419 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/radix-traffic-domain-closure mechanism or artifact. |
| AC-420 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/complete-q1-request-workload-envelope mechanism or artifact. |
| AC-421 | N/A | antecedent absent; v2 uses no R-ZEROSHARP-ONESHOT/q1-design-source-build-mode-binding mechanism or artifact. |
| AC-422 | N/A | no Q1 conditioned-request workload is used. |
| AC-423 | PASS | The five templates, reversal predicates, token order, eight representatives, and full affine action match; independent expansion gave equal 3,920-member labelled sets with zero differences. |
| AC-424 | PASS | Proof 188–193 proves the exact restriction marginal law, including absent-bit summation and no resampling of shared global bits. |
| AC-425 | PASS | Proof 167–193 covers all eight local functionals, chooses a global maximizer including zero, and proves 7A₄ ≤ ΣH A₃ before expectation. |
| AC-426 | PASS | Proof 197–236 gives exactly the three required global branches and binds the first two to their exact promoted hypotheses. |
| AC-427 | PASS | Exact checks give 15(161/32)/7=2415/224=345/32, 171/16=2394/224, the V₂ endpoint 161/448=805/2240, improvement 1/560, and historical gap 1/320. |
| AC-428 | PASS | The authenticated source PDF states Proposition 3’s exact second-value theorem; the candidate cites it explicitly as a source premise, not a promoted count inference, and uses no loss-polarity identification. |
| AC-429 | PASS | Statement, contract, proof, dependency-view title, package-manifest title, and this audit consistently label 2415/224 and 805/2240; 171/16 appears only as a stronger branch premise or historical comparison. |
| AC-430 | PASS | No manual-review waiver was used; this exact version received a fresh hostile audit and full checklist classification. |
| AC-431 | PASS | The candidate consistently uses 7A₄ ≤ ΣH A₃, fifteen planes total, seven through each frequency, and nonstrict equality at 2415/224. |
| AC-432 | PASS | The dependency view gives the full SLE14, selected-one, fixed-plane, and source-gap statements plus their exact content identities; no short-name-only premise is used. |
| AC-433 | N/A | this audit concerns the immutable candidate proof; the later publication package is not an allowlisted input and is a separate prepublication gate. |
| AC-434 | N/A | no final package LaTeX/PDF was submitted here. Rendering the six-page source PDF verifies the citation, not this future publication requirement. |
| AC-435 | N/A | the candidate invokes an authenticated published theorem, not paper-bundled search/checker code; final publication artifact classification is a later gate. |

## 10. Final version-bound disposition

**PASS — R-ZEROSHARP-AVG-WEAK-001 v2 proves exactly \(A_4\le2415/224\) and \(V_2\le805/2240\), conditional only on the authenticated source and exact promoted premises named in its contract.**
