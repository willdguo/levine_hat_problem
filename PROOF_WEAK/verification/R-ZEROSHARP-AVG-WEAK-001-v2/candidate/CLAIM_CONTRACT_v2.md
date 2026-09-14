# Exact claim contract: R-ZEROSHARP-AVG-WEAK-001 v2 — \(A_4\le2415/224\), \(V_2\le805/2240\)

Status: **candidate contract**. This version is immutable once its package manifest is frozen.

## 1. Ambient objects and quantifiers

Let \(V=\mathbb F_2^4\),
\(\Omega_4=(V\setminus\{0\})\times\mathbb F_2\), and
\(L_{a,b}(x)=a\cdot x+b\pmod2\), regarded as the integer zero or one. A partition \(\Pi\) of the
thirty distinct labelled tokens in \(\Omega_4\) has \(C\) nonempty classes. One independent fair
bit is assigned to each class; \(e_\Pi(a,b)\) is the bit of the class containing \((a,b)\). Define
\[
A_4(\Pi)=2^{-C}\sum_{e\in\{0,1\}^C}\max_{x\in V}
 \sum_{a\ne0}\sum_{b\in\mathbb F_2}e_\Pi(a,b)L_{a,b}(x).
\]
The maximum includes all sixteen rows, including zero. The quantifier ranges over every set
partition, every \(1\le C\le30\), every loop/parallel-edge pattern, and every cross-frequency class
identification.

For nonzero \(z\in V\), put \(H_z=\{a:a\cdot z=0\}\). The restriction \(\Pi|H_z\) is obtained by
intersecting global classes with
\((H_z\setminus\{0\})\times\mathbb F_2\) and deleting empty intersections. Distinct global classes
never merge. Its score is \(A_3(\Pi|H_z)\), independent of the chosen linear identification
\(H_z\cong\mathbb F_2^3\).

Define
\[
s_\Pi=\bigl|\{a\ne0:\Pi(a,0)\ne\Pi(a,1)\}\bigr|.
\]
The partition is all-separated exactly when \(s_\Pi=15\).

## 2. Exact source and promoted premises

The mathematical source PDF is `/Users/williamguo/Downloads/levine_hat_improved_upper.pdf`,
252,745 bytes, SHA-256
`392d088130026a24f9024153c56832f0f343c6472861191dbd7b24c53b7f18b1`. Its exact premises used
here are:

1. the balanced-matrix reduction \(V_2\le(1/30)\max_\Pi A_4(\Pi)\);
2. Proposition 3: every rank-three partition has \(A_3\le81/16\); exactly 3,920 labelled
   partitions attain equality; every other partition has \(A_3\le161/32\); and the equality set is
   the union under the effective affine-column action of the eight Appendix A representatives.

The exact promoted premises are:

- `P-SLE14-001`: \(s_\Pi\le14\Rightarrow A_4(\Pi)\le171/16\), with no promoted dependency;
- `P-SELECTED-ONE-001`: an all-separated global relation with at least one restriction in its
  literal 3,920-member selected catalog has \(A_4\le171/16\), with no promoted dependency;
- `P-ZSC-FP-001`: the separated seven-frequency catalog defined by the same five templates and
  parity rules has 3,920 members and the exact eight effective-affine orbits recorded in its
  promoted contract, with no promoted dependency.

`PROMOTED_DEPENDENCIES_v2.md` freezes not only these premise statements and content identities but
also the literal comparison data omitted from the v1 reconstruction input: the common token order,
both catalog definitions, all parity predicates, the affine-column action, and separately named
copies of the promoted and source eight-representative lists. Those exposed data are not a new
premise asserting catalog identity; a proof must derive that identity from them.
`P-ZSC-UNION-001` is not a premise of candidate version 2.

## 3. Exact theorem

For every partition \(\Pi\) described above,
\[
\boxed{A_4(\Pi)\le\frac{2415}{224}=\frac{345}{32}.}
\]
Consequently,
\[
\boxed{V_2\le\frac{161}{448}=\frac{805}{2240}.}
\]

## 4. Required outputs

A complete proof of this contract must:

1. derive literal object identity between the selected-plane catalog and the PDF equality set,
   using the common token order, templates/parity conditions, affine action, and the two explicitly
   exposed eight-representative lists rather than cardinality alone;
2. prove the rank-four incidence inequality with the correct maximum/expectation direction and the
   exact marginal law of every induced restriction, without assuming independence between planes;
3. exhaust all partitions by the non-all-separated, all-separated selected-plane, and
   all-separated zero-selected-plane alternatives and bind the first two to the exact promoted
   hypotheses;
4. apply the PDF second-value clause to all fifteen restrictions in the last alternative and check
   every rational simplification exactly;
5. derive the infinite-game consequence from the thirty-column reduction.

## 5. Edge cases and nonclaims

All inequalities are nonstrict at their own endpoints. The averaging factor is \(1/7\), so the
zero-sharp endpoint is equality
\((1/7)\cdot15\cdot(161/32)=2415/224\). The strict comparison in the first two alternatives is
\(171/16=2394/224<2415/224\). Restrictions may share global class bits, classes may disappear on
restriction, and a partition may have any number of selected planes, including zero, one, or many.

This theorem is weaker than the historical bound \(A_4\le171/16\) by \(3/32\) and does not prove
that historical statement. It uses no new finite computation. Search outputs and audit verdicts are
not mathematical premises.

## 6. Version boundary and completion

Candidate version 1 remains immutable. Its blind reconstruction established every analytic and
case-analysis step conditional on catalog identity but found that the frozen v1 dependency view did
not expose the literal data required to reconstruct that identity. Version 2 changes no theorem,
hypothesis, catalog, proof mechanism, inequality, or numerical endpoint. It repairs only that
dependency-closure defect and makes the catalog comparison in its proof explicitly two-stage.

Candidate version 2 consists exactly of this contract, `CANDIDATE_PROOF_v2.md`,
`PROMOTED_DEPENDENCIES_v2.md`, `PREAUDIT_RECONSTRUCTION_BRIEF_v2.md`, and the subsequently frozen
package manifest. It becomes verifier-backed only if its exact brief passes leakage and its exact
candidate passes hostile audit at the named current checklist revision, proof-blind reconstruction,
and exact comparison, plus any checklist supplement. Promotion must record this exact version in
`PROVED.md`.
