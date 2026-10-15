# Odd-subspace incidence: exact-version comparison v1

Date: 2026-10-08 UTC.

## Verdict and scope

PASS under PROTOCOL_AMENDMENT_EQUIVALENCE_v1.md for the exact candidate proof, theorem-only contract, and independent reconstruction identified by the SHA-256 inventory below. The reconstruction is mathematically correct and establishes every contract conclusion over its entire stated domain. The author argument also establishes that contract, and both use the same central direct hyperplane-incidence mechanism. Their differing local proofs and incidence bookkeeping are equivalent reorganizations under the amendment, not failures.

This is a comparison verdict only. It assigns no promotion, inherited gate, independent-novelty or outside-family credit; it does not validate unseen source or grouping files, and does not conclude the frozen Levine-game target. No mathematical premise was admitted. A changed byte sequence requires a fresh applicable assessment.

## Complete hypothesis, object, and quantifier correspondence

The contract's definitions and domain map to the author's Complete theorem and Sections 1–5 and the reconstruction's Sections 1–6 as follows.

1. The integer d is arbitrary with d>=3, and V is exactly F_2^d in all three documents. No dimension-four restriction is introduced. A ranges over every subset of V minus {0}. V is finite; A is not assumed to come from a graph, strategy, support family, or random construction.
2. An odd relation is a subset of distinct vectors of odd cardinality whose sum is zero. This excludes multiplicity and includes the requirement that all its members belong to the relevant restriction A intersect U. Neither proof changes this event. U ranges over all three-dimensional linear subspaces of V; N(A) is their event count, not a number of lines, witnesses, or independent samples.
3. A binary line is the three nonzero points of a two-dimensional linear subspace W. Both proofs correctly move between W and its nonzero points because D excludes zero. H is an arbitrary hyperplane at the incidence step, D=A intersect H, j=|D|, and L(D) counts complete binary lines in D. No minimality is needed or used until the later specialization to tau.
4. Both use exactly s=2^(d-3), r=2^(d-2)-1, k=2^(d-1)-1, and T=(2^d-1)(2^d-2)(2^d-4)/168. A hyperplane has k nonzero points, giving 0<=j<=k. T counts all three-spaces, not a normalized density. All coefficients and the total-space cap are identical.
5. Lambda is defined on all nonnegative integers with a separate zero case. For j>=1 the same epsilon is subtracted only when 6 divides j(j-1) and j+1 is not a power of two. The displayed values at 0,1,2,3,4,9 match. Evaluating lambda outside 0<=j<=k does not assert that such a j occurs in that H. B_d uses precisely the minimum of T and the corrected polynomial on 0<=j<=k.
6. Tau minimizes |A intersect ker(f)| over every nonzero linear f:V->F_2. Both proofs establish equality with minimization over all hyperplanes and over every nonzero coordinate vector t. They never use a zero global functional as an admissible minimizer. The minimizer exists because the index set is finite and nonempty. A restriction f|_U may be zero only in the separately handled U contained in H case.
7. In the probabilistic statement A has any law on the finite set of subsets of V minus {0}, p is any real in [0,1], and the lower probability bound is required separately for every three-space U under this same law. Both proofs preserve the order: choose d and a law satisfying all local bounds, apply deterministic inequalities pointwise, and then take expectations. There is no exchange with a supremum, random reorientation, conditioning, independence assumption, or change of law.

## Reconstruction correctness and dependency-by-dependency comparison

### Elementary structure and the total count

Author Sections 1, 2, 4 and reconstruction Sections 1, 3, 5 supply the needed finite binary-space facts: basis expansions, quotient dimensions, image/inverse-image correspondence, and the kernel description of a hyperplane. Counting ordered independent triples and dividing by the 168 ordered bases of each three-space proves T exactly. Counting vectors in H proves the domain bound. These are self-contained elementary steps, not imported lemmas.

### Local odd relation if and only if a complete line

Author Section 1 exhausts possible odd sizes 1,3,5,7 among the seven nonzero points. Size one is impossible; size three is precisely a line; size five would leave a distinct complementary pair of sum zero because the sum of all seven points is zero; size seven contains a line. Each step is correct.

Reconstruction Section 2 instead chooses an odd relation R of minimal cardinality. A proper nonempty zero-sum subset of odd size contradicts minimality directly; one of even size leaves a smaller nonempty odd zero-sum complement. Thus every proper subset of R is independent. Deleting one vector gives |R|-1<=3, so the odd size, excluding one, must be three. This is valid even when the original restriction contains five or seven points: R is the chosen witness, not necessarily the whole restriction. Conversely a complete line is an odd zero-sum witness.

These arguments prove exactly the same deterministic equivalence for exactly the same three-space restriction. They differ in exhaustive presentation versus minimal dependent witness, not in the intermediate fact or central mechanism. The amendment expressly permits equivalent local reorganizations; no failure is warranted here.

### Arbitrary-hyperplane outside count

Author Section 2 and reconstruction Section 3 both construct f with H=ker(f). For U not contained in H, f|_U is nonzero and its kernel W=U intersect H has dimension two. Applying f to an odd zero-sum witness shows that an odd positive number of its terms lies in H; the reconstruction uses the equivalent contradiction if none lies there. Hence W meets D. This is a necessary condition only, used in the upper-bound direction.

For any W of dimension two in H, extensions U intersecting H exactly in W correspond to the one-dimensional quotient subspaces of V/W outside H/W. Binary one-dimensional spaces have a unique nonzero vector, giving exactly 2^(d-2)-2^(d-3)=s extensions. Different intersections W partition the outside U, so the bound sM has no undercounting risk.

The author introduces n_m for lines with m selected points, obtaining rj=n_1+2n_2+3n_3, binom(j,2)=n_2+3n_3, L=n_3. The reconstruction sums the identity 1_{m>0}=m-binom(m,2)+1_{m=3}, valid for m=0,1,2,3. Term by term these are the identical selected-point and selected-pair counts. Each point belongs to r lines by quotienting H by its span; each pair determines a unique line. Both obtain M=rj-binom(j,2)+L(D).

### Inside count and main inequality

For U contained in H, both use the proved local equivalence to obtain a complete line in D. Each such line is contained in s-1 three-spaces of H, by quotienting H by its two-dimensional span. Multiple complete lines in one U cause harmless overcounting. The count is zero when d=3, correctly covering a two-dimensional H. Adding the disjoint inside and outside classes gives in both arguments

N(A)<=sM+(s-1)L(D)=srj-s binom(j,2)+(2s-1)L(D).

The author's alternative form srj-s n_2-(s+1)n_3 follows by the two displayed incidence identities. It is algebraically the same bound, not an additional assumption or a genuinely different central claim. This shared direct outside/inside incidence decomposition is the central mechanism.

### Closure correction and deterministic consequences

Author Section 3 and reconstruction Section 4 count three pairs per complete line and use uniqueness of the line through a pair. Therefore 3L<=binom(j,2). If equality holds, every distinct pair x,y in D has x+y in D; after adding zero, equal and zero summands are also covered. D union {0} is a binary subspace, so j+1 is a power of two. When the unrounded pair bound is integral and this power-of-two condition fails, integrality improves it by one. The separate j=0 case is handled correctly. No converse equality/attainability claim is required or made. The author additionally checks nonnegativity of the corrected formula; there is no unmatched contract obligation arising from that explanatory check.

Because 2s-1>0, substituting lambda preserves the upper-bound direction. Combining with N<=T gives B_d. Substituting L<=binom(j,2)/3 yields the exact coefficient -(s+1)/3, and nonnegativity of binom(j,2) yields N<=srj. No sign reversal or dropped domain occurs.

### Nonzero-functional interface and global zero boundary

Author Section 4 and reconstruction Section 5 prove both directions of the hyperplane/kernel equivalence and the coordinate-vector representation of each functional. Finite minimization gives 0<=tau<=k. Substitution of a minimizing H into the bounds already proved for every H gives N<=B_d(tau) and N<=sr tau. The author does not separately display the B_d(tau) specialization, but its proved arbitrary-H inequality and attained minimum establish it immediately, with no further lemma or compatibility condition. This is an explicit verified specialization, not an unproved required step.

For tau=0 a nonzero functional equals one on every a in A, excluding every global odd relation. Conversely, if no global odd relation exists, assigning to a vector in span(A) the parity of a subset representation is well-defined: symmetric differences of representations are zero-sum subsets and must have even size. The same symmetric-difference identity gives additivity. Extending this functional to V preserves value one on nonempty A, hence nonzeroness. Empty A is treated separately in both proofs. This establishes the full global equivalence, without asserting that every global odd relation is contained in a three-space.

### Arbitrary-law consequence and boundaries

Author Section 5 and reconstruction Section 6 use identical indicator variables I_U for the unchanged local event. Pointwise N=sum_U I_U, so finite linearity gives E[N]>=pT. Pointwise N<=sr tau gives E[N]<=sr E[tau]. Every random variable is bounded on a finite set. Since s,r>=1 for d>=3, division is valid. Simplifying T/(sr) gives exactly (2^d-1)(2^(d-1)-1)/(21*2^(d-3)), hence E[tau]>=p at d=3 and >=5p/2 at d=4. The endpoints p=0,1 require no different argument.

Author Section 6 additionally checks the small-dimensional deterministic coefficients and compares the exact mean coefficient with (2^d-1)/6. These explanatory calculations are correct by substitution: the difference is (2^d-1)(s-2)/(42s). They do not replace the contract coefficient or impose a new hypothesis. The reconstruction proves the exact coefficient, so its omission of this optional comparison is no mismatch.

## Output and dependency accounting

Every contract output has been accounted for: exact total count T; the arbitrary-H incidence bound and j range; lambda and its listed values; B_d and the quadratic and linear relaxations; all three tau descriptions and its range; both minimized bounds; both directions of the global zero boundary; the arbitrary-law exact coefficient and its d=3,4 values. There is no missing claim, weakening, added hypothesis, or required unproved step.

The dependency graph is: elementary binary-space facts feed T and incidence counts; local odd/line equivalence feeds the inside count; quotient extensions and selected-pair bookkeeping feed the outside count; those two counts feed the main inequality; pair uniqueness and equality closure feed lambda; main inequality, lambda and T feed B_d; the pair relaxation feeds N<=srj; the nonzero-functional interface permits minimization; indicator linearity and pointwise minimization feed the mean bound. The global zero-boundary equivalence has its own parity-extension proof and is not silently inferred from N=0. Every node needed for the contract is proved internally in each argument.

Author Section 7 and its manifest name source presentations, source manifests, and a grouping artifact. Their paths, hashes, and historical descriptions were exposed as text in the allowed inputs only. They are bookkeeping provenance, not mathematical premises; none was opened or independently verified. This comparison adjudicates equivalence between the current author proof and current reconstruction. It does not independently certify the unseen historical presentations or alter their group manifest. The amendment governs the equivalence standard used here; it does not cure mathematical gaps, and none was found in these checked arguments.

## Frozen-statement boundary

STATEMENT.md defines V_2 using all deterministic measurable strategies on infinite sign sequences and requires a universal 7/20 upper bound plus an explicit lower witness. The compared theorem concerns finite binary subspace incidence and arbitrary finite-set probability laws. Neither proof supplies the missing bridge to that game or either target proof obligation. This comparison PASS is therefore not a proof or refutation of V_2=7/20 and does not change the campaign baseline.

## Exact input bindings

- STATEMENT.md
  SHA-256: f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5
- PROTOCOL_AMENDMENT_EQUIVALENCE_v1.md
  SHA-256: bdc20a8d0c1ea5112d1f1ec3e86ddc2ced2281f13ef4724925a5a1523c59a441
- CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/PROOF_v1.md
  SHA-256: acfc4a71c37a6a4921b579add582e49b58fd0a25b08f66cdbb580a25dc359811
- CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/CONTRACT_v1.md
  SHA-256: 4e052dfea33a54e4cda677fa7f815e26c099c39c723f826df2c5214034465f25
- CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/BRIEF_v1.md
  SHA-256: 7254c8b9f3c8c4f560fecb8a85cdea6556023456d004c06de8084aea2cc7f2f0
- CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/AUTHOR_INPUT_MANIFEST_v1.md
  SHA-256: fb0590ca2b7e4e996a2d5e7fc25b4c8a2feee6fd8987f106046e69cde72fd26c
- AUDITS/ODD_SUBSPACE_INCIDENCE_v1/RECONSTRUCTION_v1.md
  SHA-256: 4f1acb258c26e163647936cf880c8f13e1d35795afb1ce67c49088ae2aa9f3bb
- AUDITS/ODD_SUBSPACE_INCIDENCE_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md
  SHA-256: b24d9d5f0e83c8f6cf432987657a043f0005809cc7dc860d8ac2d72ea2f9f2c4

All eight input files were read only within the allowlist. The two reconstruction digests match the commissioning values exactly. The companion manifest records complete exposures and creation details.
