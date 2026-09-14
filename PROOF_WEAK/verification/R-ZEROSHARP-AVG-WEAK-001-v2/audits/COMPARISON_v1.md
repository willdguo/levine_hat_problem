# Exact comparison verdict: R-ZEROSHARP-AVG-WEAK-001 v2

**VERDICT: PASS**

This verdict is bound to candidate version 2, the accepted reconstruction brief version 2, and
proof-blind reconstruction version 1 at the exact hashes authenticated below. The reconstruction
is mathematically correct, reconstructs the candidate's complete mechanism, and changes no claim,
hypothesis, dependency, conclusion, endpoint, nonclaim, or scope.

## 1. Allowlist and authentication

Only the eight inputs permitted by
`AUDITS/R-ZEROSHARP-AVG-WEAK-001_v2_comparison_input_manifest_v1.md` were inspected. Every observed
byte count, LF count, and SHA-256 digest equals the frozen value:

| role | bytes | LF | observed SHA-256 | result |
|---|---:|---:|---|---|
| `PROOF_WEAK/STATEMENT_WEAK.md` | 3,061 | 70 | `968a761ae66a8e32616c458da38448f927b19d14be106ad96c1165b3744e34a4` | exact |
| `CANDIDATES/R-ZEROSHARP-AVG-WEAK-001-v2/CLAIM_CONTRACT_v2.md` | 5,897 | 112 | `372a56237be4519c46b51ef8d6cc75beb60b2bb4e5f4bd13e339571310a09842` | exact |
| `CANDIDATES/R-ZEROSHARP-AVG-WEAK-001-v2/PROMOTED_DEPENDENCIES_v2.md` | 7,471 | 159 | `07cf0f5a0cbf1028e410f3981a111679f49b3f9da7fef28e3c3c8f5e4409af91` | exact |
| `CANDIDATES/R-ZEROSHARP-AVG-WEAK-001-v2/CANDIDATE_PROOF_v2.md` | 9,135 | 256 | `daee5d6aaeabfb62caaa9ef53160cd96ea7daf6f2a527a5683e78501aec65b62` | exact |
| `CANDIDATES/R-ZEROSHARP-AVG-WEAK-001-v2/PACKAGE_MANIFEST_v2.sha256` | 1,008 | 10 | `46d48fd28ae976f7a1efdaae0a89539ea4b3f5ad3e724175b1972a7b1641fdbd` | exact |
| `CANDIDATES/R-ZEROSHARP-AVG-WEAK-001-v2/PREAUDIT_RECONSTRUCTION_BRIEF_v2.md` | 738 | 16 | `70189933f97ee711fdf0c72b85aa427785219eb2b5797a75cd526264cb5f5281` | exact |
| `AUDITS/R-ZEROSHARP-AVG-WEAK-001_v2_brief-v2_reconstruction_input_manifest_v1.md` | 1,567 | 23 | `a0078ff85740c80a171177efff1e7094160b0488bb0fffed1da05b3189561149` | exact |
| `AUDITS/R-ZEROSHARP-AVG-WEAK-001_v2_brief-v2_reconstruction_v1.md` | 13,304 | 327 | `7c8e99b911e3b6dfed3073fc6312f9a4b98dff5a7452d9bfab5aee7d868c528e` | exact |

The candidate package manifest's entries for the five comparison-allowlisted package inputs agree
with their authenticated hashes. The reconstruction input manifest's four entries agree with the
same authenticated files. Targets named inside the package manifest but excluded by the comparison
allowlist were not inspected.

## 2. Literal catalog-identity test

The reconstruction does not infer identity from the common cardinality 3,920.

1. It compares the selected catalog and fixed-plane catalog on the identical ordered fourteen-token
   domain, the same five ordered class-pair templates, the same seven endpoint-reversal bits, all of
   the same parity predicates (including the odd `& 75` predicate for the fifth template), the same
   full `GL(3,2)` frequency action, and the same restricted-growth canonicalization. Thus both
   constructions have exactly the same output for every eligible `(template, mask, matrix)` triple,
   proving literal equality \(\mathcal S_{\rm sel}=\mathcal S_{\rm fp}\).
2. It then proves that the source affine-column action and the promoted effective action are the
   same permutation action
   \((a,b)\mapsto(Ma,b+a\cdot t)\). The transpose calculation from
   \(L_{a,b}(Bx+t)\) is correct, and \(B^{\mathsf T}\) ranges over all of `GL(3,2)`.
3. All fourteen coordinates of each of the eight separately named pairs \(F_i,E_i\) agree. Since
   the promoted catalog and source equality set are respectively the unions of the orbits of these
   representatives under the same action, equality holds orbit by orbit:
   \(\mathcal S_{\rm fp}=\mathcal E\).
4. The orbit-size sum is correctly checked as
   \(336+336+1344+112+224+672+224+672=3920\), but is used only as a consistency check.
5. Transport to an arbitrary hyperplane is well defined: two linear identifications differ by
   `GL(3,2)`, under which the three equal catalog objects are invariant.

Therefore the reconstruction correctly derives, rather than assumes,
\[
\mathcal S_{\rm sel}=\mathcal S_{\rm fp}=\mathcal E,
\]
where \(\mathcal E\) is exactly the source \(A_3=81/16\) equality set. Consequently every local
partition outside the selected catalog is subject to the source second-value bound
\(A_3\le161/32\).

## 3. Incidence, maximum, and marginal-law test

For every nonzero normal \(z\), the reconstruction uses
\(H_z=\{a:a\cdot z=0\}\). Nondegeneracy gives a three-dimensional hyperplane, and over
\(\mathbb F_2\) the fifteen nonzero normals give the fifteen distinct hyperplanes. For a fixed
nonzero frequency \(a\), the space \(a^\perp\) has eight vectors, seven nonzero, so each labelled
token occurs in exactly seven restrictions.

The reconstruction's local row space \(V/\langle z\rangle\) is the same eight-row object as the
candidate's \(H_z^*\): the dot-product map has kernel \(\langle z\rangle\) and is onto. Hence, for
each fixed global class-bit assignment \(\varepsilon\), its pointwise identity and maximum step are
exactly
\[
\sum_{z\ne0}F_{z,\varepsilon}(x+\langle z\rangle)=7F_\varepsilon(x),
\qquad
7\max_xF_\varepsilon(x)
=\max_x\sum_{z\ne0}F_{z,\varepsilon}(x+\langle z\rangle)
\le\sum_{z\ne0}\max_{\bar x}F_{z,\varepsilon}(\bar x).
\]
The required direction is \(\le\): permitting a separate maximizing local row can only increase
the right side.

For a fixed restriction, its induced classes are in bijection with the global classes meeting its
fourteen-token domain. The corresponding global bits form an exact independent product-uniform
marginal; absent bits sum out with the displayed normalization. Thus the expectation of its local
maximum is exactly \(A_3(\Pi|H_z)\). Restrictions may share bits, but linearity of expectation does
not require different restrictions to be independent. Averaging the pointwise inequality therefore
correctly proves
\[
A_4(\Pi)\le\frac17\sum_{z\ne0}A_3(\Pi|H_z).
\]

## 4. Complete contract-to-reconstruction map

| item | candidate/contract | reconstruction | comparison |
|---|---|---|---|
| Ambient object | \(V=\mathbb F_2^4\), thirty distinct tokens \((a,b)\) with \(a\ne0\) | Same definitions | exact |
| Partition quantifier | Every set partition, \(1\le C\le30\), arbitrary identifications | Arbitrary partition with \(C\) nonempty classes; range and patterns explicitly retained | exact |
| Random law and score | One independent fair bit per global class; \(A_4=\mathbb E\max_x\sum e_cL_{a,b}(x)\) | Same product law and score | exact |
| Row convention | All sixteen rows, including zero | Maximum over all \(x\in V\), with zero-row coverage explicit | exact |
| Separation hypothesis | \(s_\Pi\) counts frequencies whose two labelled endpoints are in distinct classes; all-separated iff 15 | Same definition and equivalence | exact |
| Hyperplanes | Fifteen \(H_z\), \(z\ne0\) | Same objects, dimension and distinctness proved | exact |
| Restriction law | Intersect global classes, delete empty intersections, never merge distinct classes | Same induced law; disappearing classes and preserved identities explicit | exact |
| Local rows/coordinates | Rank-three score independent of a linear identification | Quotient-row construction gives all eight local rows; `GL(3,2)` invariance makes catalog transport independent | equivalent presentation |
| Selected catalog | Exact token order, templates, reversal convention, predicates, frequency action, and RGS rule | All data reproduced and compared term by term | exact |
| Fixed-plane catalog | Same generator data plus exact eight-orbit table | Same data and exact orbit-union use | exact |
| Source equality set | Eight Appendix representatives under the source affine-column action | Same eight representatives and same action, compared coordinate and orbit wise | exact |
| `P-SLE14-001` | \(s_\Pi\le14\Rightarrow A_4\le171/16\) with its full universal scope | Applied only under the exact hypothesis, with edge scope preserved | exact |
| `P-SELECTED-ONE-001` | All-separated plus at least one literal selected restriction implies \(A_4\le171/16\) | Applied only under both exact hypotheses; one through fifteen selected planes covered | exact |
| `P-ZSC-FP-001` | Generator definition and exact orbit table, with no promoted dependency | Used only for those authorized catalog facts | exact |
| Source Proposition 3 | Equality set at \(81/16\); every other rank-three partition at most \(161/32\) | Equality set identified literally, then second-value clause applied only outside it | exact |
| Excluded dependency | `P-ZSC-UNION-001` is not a premise | Not invoked | exact |
| Incidence mechanism | Sevenfold token incidence, pointwise maximum inequality, exact restriction marginals | All three steps proved directly | exact |
| Case 1 | \(s_\Pi\le14\) | Exact promoted bound and strict endpoint comparison | exact |
| Case 2 | \(s_\Pi=15\) and at least one selected restriction | Exact promoted bound; all possible counts of selected planes covered | exact |
| Case 3 | \(s_\Pi=15\) and none of all fifteen restrictions is selected | Every induced restriction remains separated, lies outside \(\mathcal E\), and receives \(161/32\); all fifteen enter the sum | exact |
| Exhaustiveness | Non-all-separated / all-separated with a selected plane / all-separated with none | Same complementary alternatives | exact |
| Rank-four conclusion | \(A_4(\Pi)\le2415/224=345/32\) universally | Same nonstrict endpoint and universal conclusion | exact |
| Infinite-game output | Use \(V_2\le(1/30)\max_\Pi A_4(\Pi)\) to obtain \(161/448=805/2240\) | Same reduction and exact output | exact |
| Edge cases | Every class count, loop/parallel pattern, cross-frequency merger, shared bit, disappearing class, selected-plane count, and zero row; no cross-plane independence | Each is explicitly allowed or handled by the induced-class/marginal argument | exact |
| Endpoint convention | Nonstrict bounds; equality allowed in Case 3; strict comparison in Cases 1 and 2 | Same conventions | exact |
| Nonclaims/scope | Does not prove the historical \(171/16\) universal bound; no new finite computation; no audit/search premise | Proves only the contracted weaker endpoint, derives analytic steps from exposed data, and uses only its enumerated authorized premises | unchanged |

The reconstruction's use of quotient rows instead of the candidate's dual-space notation, and its
normalized bit-sum proof instead of the candidate's verbal marginal argument, are presentations of
the same mechanism rather than changes to it.

## 5. Exact arithmetic ledger

Every rational simplification and endpoint comparison in the candidate and reconstruction checks:

\[
\frac{171}{16}=\frac{171\cdot14}{16\cdot14}=\frac{2394}{224},
\qquad 2415-2394=21>0,
\]
so Cases 1 and 2 are strictly below the target. Also
\[
\frac17\cdot15\cdot\frac{161}{32}
=\frac{15\cdot161}{7\cdot32}
=\frac{2415}{224}
=\frac{345}{32},
\]
using \(15\cdot161=2415\), \(7\cdot32=224\), and division of numerator and denominator by 7
for the last equality. Finally,
\[
\frac1{30}\cdot\frac{2415}{224}
=\frac{2415}{6720}
=\frac{161}{448}
=\frac{805}{2240},
\]
where the middle reduction divides by 15 and the last form multiplies by 5. The candidate's scope
checks are also exact:
\[
\frac{2415}{224}-\frac{171}{16}
=\frac{21}{224}=\frac3{32},
\qquad \frac1{30}\cdot\frac3{32}=\frac1{320}.
\]

## 6. Accepted-brief mechanism and defects

The reconstruction implements all three accepted strategy hints: it uses the exact hyperplane
restrictions and only the authorized promoted/source statements; derives catalog identity from the
exposed encodings and affine actions; and works directly from the affine-score definition and
rank-four incidence geometry. It also supplies all five outputs required by the exact contract.

**Defects found: none.** There is no changed claim, mechanism, dependency, or scope, and therefore
no new candidate cadence is required.

**FINAL VERSION-BOUND VERDICT: PASS — R-ZEROSHARP-AVG-WEAK-001 v2 at candidate proof SHA-256
`daee5d6aaeabfb62caaa9ef53160cd96ea7daf6f2a527a5683e78501aec65b62` and reconstruction SHA-256
`7c8e99b911e3b6dfed3073fc6312f9a4b98dff5a7452d9bfab5aee7d868c528e`.**
