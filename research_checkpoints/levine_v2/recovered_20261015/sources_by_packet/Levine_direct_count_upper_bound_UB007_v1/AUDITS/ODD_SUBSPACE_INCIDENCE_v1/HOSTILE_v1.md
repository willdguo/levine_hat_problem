# Hostile audit of ODD_SUBSPACE_INCIDENCE_v1

Date: 2026-10-08 UTC.

## Exact version-bound verdict

PASS: no mathematical defect or counterexample found in the deterministic and arbitrary-law conclusions of CONTRACT_v1.md, SHA-256 4e052dfea33a54e4cda677fa7f815e26c099c39c723f826df2c5214034465f25, as proved by PROOF_v1.md, SHA-256 acfc4a71c37a6a4921b579add582e49b58fd0a25b08f66cdbb580a25dc359811.

This is a hostile review of precisely those finite-space assertions, for every integer d>=3. It is not promotion, independent reconstruction, a different-model-family audit, a leakage-gate certification, or any conclusion about the Levine game or frozen target S0001. No mathematical premise was accepted from outside the two submitted mathematical files: the arguments were checked from their elementary definitions. The source narratives and claimed past exposures in PROOF Section 7 were read as disclosures, not independently verified facts or authorities. No finite computation, mathematical execution, web search, delegation, or other audit was used.

## 1. Refutation attempts and claim-by-claim evidence

### Local odd event

PROOF Section 1 correctly exhausts odd cardinalities 1,3,5,7 in the seven-point nonzero part of a three-space. The full seven-point sum is zero. A five-point zero-sum set would leave a distinct two-point zero-sum complement, which is impossible over F_2. A three-point zero-sum set is exactly a binary line, and the seven-point set contains one. Thus the local odd event is exactly presence of a complete binary line. This does not assert that arbitrary global odd relations contain a line.

A useful adversarial distinction is A={e1,e2,e3,e4,e1+e2+e3+e4} in F_2^4. Its only nonempty dependence is the five-point relation, so N(A)=0 although tau(A)=1: a functional taking value 1 on three basis vectors and 0 on the fourth takes value 1 on the sum and leaves just one zero. The packet correctly does not infer tau=0 from N=0, or global absence of odd relations from local absence. This was a deductive example, not an executed computation.

### Incidences in an arbitrary hyperplane

PROOF Section 2 does not need H to minimize j. For each nonzero point of H the quotient H/span(a) has dimension d-2; its nonzero vectors identify precisely r=2^(d-2)-1 binary lines through that point. Distinct nonzero a,b are independent, so each unordered selected pair determines exactly one line. Consequently rj=n1+2n2+3n3, binom(j,2)=n2+3n3 and L=n3. Their stated combination M=rj-binom(j,2)+L counts meeting lines exactly, also at j=0.

For U outside H, the restriction of its defining functional is nonzero, so W=U intersect H has dimension two. Applying that functional to an odd zero-sum witness forces an even number of outside points, hence a positive odd number of inside points. It follows that W meets D. The converse is not asserted or needed. For fixed W, V/W has dimension d-2 and H/W dimension d-3. Exactly 2^(d-2)-2^(d-3)=s quotient points lie outside H/W. Over the binary field each such point is a different quotient line and yields exactly one three-space with intersection W. Different intersections W partition the outside three-spaces. Thus the upper bound sM has neither an omitted multiplicity nor an invalid independence assumption.

For U inside H, the restricted functional is zero; the proof explicitly avoids using it as a nonzero local functional. Every counted U has a complete selected binary line, by the local equivalence. Each fixed two-space W in H is contained in exactly 2^(d-3)-1=s-1 three-spaces of H. Counting (line,U) pairs is an upper bound, because a counted U has at least one such line; multiple lines can only increase that bound. At d=3 the quotient has dimension zero and contributes no such U. The inside and outside classes are disjoint and exhaustive.

Adding gives N<=srj-s binom(j,2)+(2s-1)L. Substituting the selected-pair identity gives exactly N<=srj-s n2-(s+1)n3. Signs and both multiplicities agree. There is no unproved equality replacing an upper bound.

### Line bound and closure correction

Every complete line consumes three different unordered pairs, and no two different lines share a pair. This gives 3L<=binom(j,2). If j(j-1) is divisible by 6 and this inequality is equality, every selected pair has its third point in D. Then D union {0} is closed under addition: distinct nonzero summands use pair coverage, equal summands give zero, and summands involving zero are immediate. Scalar closure over F_2 is automatic. A basis then proves that its cardinality j+1 is a power of two.

Hence when divisibility holds but j+1 is not a power of two, integer L is at most j(j-1)/6-1. Otherwise the ordinary floor bound suffices. This implication is all that is needed; the proof never claims equality is attainable at every size or that the correction is optimal. lambda(0)=0 is separately defined. For j=1,2,3,4,9 the claimed values 0,0,1,1,11 follow exactly. The subtracted cases begin at j=4, so lambda never becomes negative. The unrestricted definition of lambda on nonnegative integers does not enlarge the possible hyperplane sizes.

Since s>=1, 2s-1 is positive, so substituting lambda in the incidence upper bound is legitimate. Substituting L<=binom(j,2)/3 gives coefficient -s+(2s-1)/3=-(s+1)/3, exactly as stated. The subsequent omission of this nonpositive term is valid. Thus all three successive upper bounds hold for every admissible H, not just a minimizer.

### Total count, cap, and minimization

The numerator (2^d-1)(2^d-2)(2^d-4) counts ordered independent triples. Every three-space has exactly 7*6*4=168 ordered bases, so T is precisely the total number of three-spaces. Therefore N<=T and the minimum defining B_d is a valid cap. There is no extrapolation from a finite test to general d.

A nonzero functional has a codimension-one kernel, and every hyperplane is such a kernel. Coordinate representations f(x)=sum t_i x_i run through exactly the nonzero functionals when t is nonzero. The finite nonempty collection of such kernels ensures a minimizing hyperplane exists. Its size of nonzero points is k, so 0<=tau<=k. Substituting a minimizing H into the already proved bounds gives both N<=B_d(tau) and N<=sr tau. The former is explicit in the contract and follows directly from the proof even though Section 4 singles out the latter.

### Zero-deletion equivalence and empty cases

If A misses ker(f), every selected point has f-value 1, so every zero-sum subset has even cardinality. Conversely, absence of odd relations makes the parity of any representation by distinct selected vectors well defined on span(A): the symmetric difference of two representations is a zero-sum subset and must be even. Symmetric difference also proves additivity. Extending a basis extends this parity functional to V. For nonempty A its value 1 somewhere ensures it is nonzero. For empty A the proof separately chooses a nonzero coordinate functional, available because d>=3. Thus tau=0 if and only if there is no global odd relation, with no accidental reliance on the local three-space characterization.

For A empty, D empty in every H, N=tau=L=0, and all deterministic bounds have zero right-hand side except the harmless total cap. If merely D is empty in some H, the outside parity argument rules out every local odd event and the inside class contains no selected line; the global functional argument rules out every odd relation as well. The zero functional is excluded from the minimization and explicitly handled when a restriction becomes zero.

### Arbitrary probability law and exact coefficient

The sample space of possible subsets A is finite; no measurable-selection issue or limiting operation arises. For every state, N=sum_U I_U and N<=sr tau. All indicators are evaluated on the same original random subset. The per-U hypothesis gives E[N]>=pT by finite linearity, while the deterministic bound gives E[N]<=sr E[tau]. No independence, exchangeability, graph realization, orientation symmetry, conditioning, or change of law is used. Since s,r>=1, division is valid.

Factoring 2^d-2=2(2^(d-1)-1) and 2^d-4=4r gives T=(2^d-1)(2^(d-1)-1)r/21 and T/(sr)=(2^d-1)(2^(d-1)-1)/(21s). No factor is lost. At p=0 the conclusion is simply E[tau]>=0; at p=1 the same argument applies without any endpoint division or strictness assumption. An arbitrary law satisfying the hypothesis is the only premise.

## 2. Dimension boundaries and adversarial endpoints

At d=3, s=r=T=1 and k=3. The possible pairs (j,L) are (0,0),(1,0),(2,0),(3,1). The first incidence bound has respective right-hand sides 0,1,1,1. lambda equals the corresponding L throughout this domain, so B_3 has the same values. The quadratic upper bound has respective right-hand sides 0,1,4/3,1, all consistent; it is not claimed to equal the integer count. The inside-kernel count s-1 vanishes, and exactly one outside three-space extends the unique two-space H. The expected-tau coefficient is exactly 1. All j, empty, and zero-restriction boundaries therefore survive in the smallest stated dimension.

At d=4, s=2,r=3,k=7,T=15 and the exact expected-tau coefficient is 15/6=5/2. The expression is 6j-2 binom(j,2)+3L. The lambda values for j=0 through 7 are 0,0,0,1,1,3,4,7, giving substituted upper expressions 0,6,10,15,15,19,18,21 before the cap. These are compatible with the total cap, including the j=4 and j=6 corrections. No impossible assertion that every lambda is attained is needed.

For the endpoint j=k, D is all nonzero points of H and L=k(k-1)/6=kr/3 because k-1=2r. The incidence expression becomes kr(2s-1)/3, a nonnegative upper bound. For A=V minus {0}, N=T; this endpoint is not contradicted: the outside count is exact and the inside count is an overcount by complete-line incidences (exactly zero inside at d=3). This also confirms that treating the inside-line count as an equality would be wrong, whereas the submitted argument treats it correctly.

The comparison-only coefficient identity is also correct: subtracting (2^d-1)/6 from (2^d-1)(4s-1)/(21s) gives (2^d-1)(s-2)/(42s). It is negative at d=3, zero at d=4, and positive for d>4. The submitted theorem always retains its exact coefficient.

## 3. Every stable audit-checklist item

The checklist read was r7 at SHA-256 5972d4e93e04422f572c2f01647cc088f5e93c1d4d8169b38927dfd2f07008a4. Historical unchecked entries are not retroactively changed by this report.

- AC-001: S0001 source/conventions read as the authorized baseline; the linked source and blob were not independently retrieved. No source-verification claim.
- AC-002: Exact frozen target V_2=7/20 is retained. Nothing in this packet changes it.
- AC-003: Remaining baseline/protocol artifacts were excluded from this task and not certified. The explicit input restrictions were followed.
- AC-004: This packet is not a complete proof or refutation of S0001. It is correctly scoped as a finite-space theorem.
- AC-005: No special-class, finite-space, or reduction result is substituted for campaign completion. Scope limitation is explicit in proof, contract, and this verdict.
- AC-006: No independent leakage gate was performed. Full actual input exposure is recorded in the companion manifest, including indirect source descriptions read inside the allowed proof and checklist.
- AC-007: This report performs the requested hostile audit of the exact pinned packet. Its pass is version-bound and limited to the stated assertions.
- AC-008: Independent reconstruction was not assigned or performed. Reading and auditing the proof is not proof-blind reconstruction.
- AC-009: Proof versus contract comparison passes; all contract conclusions are covered. Comparison against S0001 establishes only non-completion. No unseen reconstruction was compared.
- AC-010: No promotion decision or inherited promotion evidence is supplied.
- AC-011: Fresh task context and four-file isolation are the independence limits. No different-family or outside-family reviewer claim is made; no other auditor or team history was inspected.
- AC-012: Historical-source files were not read. No older rank-4 or 57/160 result is used or carried over.
- AC-013: No campaign-wide status changes are made. The word PASS here is an audit verdict, not assignment of promotion or production credit. Source disclosures confer no status.
- AC-014: No selectors, observed triples, or output coordinate ranges occur. The analogous local-domain issue is checked: U has dimension three; outside intersections have dimension two; A excludes zero and relations use distinct vectors.
- AC-015: No first-level matrices, transpose pairing, or infinite rearrangement occurs. All sums are finite and their indices explicitly match the counted objects.
- AC-016: No strategy maps, stopping times, freshness, or null fallbacks occur. Functional construction is total, the minimization has a finite nonempty domain, and empty A receives a valid nonzero functional.
- AC-017: No collision or Fourier-energy inequality occurs. No energy term is dropped. Both inside- and outside-hyperplane contributions are included in the actual incidence bound.
- AC-018: Dimension-uniform claims have direct basis/quotient counting proofs for arbitrary d>=3. Boundary arithmetic is illustrative rather than the basis of the proof. No optimizer or mathematical execution is used.
- AC-019: There is no auxiliary counterexample promoted to a game-value conclusion. The deductive five-point example above only tests a possible mistaken converse, which the packet does not claim.
- AC-020: No probabilistic symmetry quotient is used. Quotient-space bijections count actual subspaces and do not replace a joint law by marginal data.
- AC-021: No opponent optimization or unused-coordinate score exists. The relevant zero-functional and empty-domain hazards are expressly handled, not silently included or discarded.
- AC-022: No color identification, conditioning, or replacement selector occurs. Each local indicator uses the same original A under its original law.
- AC-023: No support-changing game perturbation or inactive output label occurs. A and D remain their actual specified subsets; arbitrary H is allowed from the outset.
- AC-024: No policy relaxation or convexified action menu occurs. The minimizing functional is an actual member of a finite deterministic collection; the random-law argument averages already valid pointwise inequalities.
- AC-025: No state symmetry, residual envelope, or symmetry-based computation occurs. Quotient-space enumeration is a proved bijection for the exact counted quantity.
- AC-026: No expected-maximum/centroid transfer, energy normalization, or countable/nonattainment limit occurs. The finite expectation inequality and exact factors T,s,r are verified directly.
- AC-027: No affine-root centering or assumed zero-sum root shifts occurs. Zero-sum statements concern literal vector sums, with their parity consequences proved using an actual linear functional.
- AC-028: No global bit complementation, oriented equation-loss table, balanced-cut quotient, or statewise loss invariance is used. Odd witnesses and every local indicator retain the original subset A. The coefficient is obtained by direct counting and averaging, not complement pairing.

## 4. Exposure and reproducibility limits

Only STATEMENT.md, AUDIT_CHECKLIST.md, PROOF_v1.md, and CONTRACT_v1.md were opened. The first read computed SHA-256 digests and returned their full text. The expected proof, contract, and checklist hashes matched. Administrative directory creation, exclusive output writes, and output hashing were used afterward. No candidate manifest, brief, author notes, grouping file, route/source file, root notes, ledgers, leakage report, other audit, broad listing, team/history query, external URL, or delegation was accessed.

The allowed proof itself names two earlier presentations and a grouping manifest, with hashes and exposure descriptions; the checklist itself names historical failure modes and sources. Those inline descriptions were necessarily visible. They were not followed, treated as premises, or silently omitted from the exposure accounting. This is a proof-informed hostile review, not proof-blind work. The companion input manifest records exact input digests and the output digest of this report. There are no requested corrections to this pinned packet.
