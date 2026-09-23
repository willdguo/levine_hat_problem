# Exact comparison of `BALANCED_MATRIX_BOUND_v1`, version 1

Comparison verdict: **PASS — VALIDATING** for the exact candidate and exact reconstruction identified below. This is a version-bound comparison record only. The mathematical status of both input arguments remains **candidate** in this record; no promotion, other cadence verdict, or outside-family review is asserted.

## Bound inputs and review boundary

The complete mathematical inputs actually read were precisely these seven files, with the observed identities matching the assignment:

| Input | SHA256 |
|---|---|
| `STATEMENT.md`, revision `S-0001` | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/BALANCED_MATRIX_BOUND_v1/CANDIDATE_PROOF_v1.md` | `1286f20fb7d0f183080229a88fc30c868534487c40083820dd828f5d73aa3677` |
| `CANDIDATES/BALANCED_MATRIX_BOUND_v1/CLAIM_CONTRACT_v1.md` | `818977f64bd09c722ca4ce90f3f3ff2bbe87cd08d4ff1960d711d012a906cd8a` |
| `CANDIDATES/BALANCED_MATRIX_BOUND_v1/PREAUDIT_BRIEF_v2.md` | `3781680a68168504e3640fcd3b45828a7e236cf9e4325fde4d809070b72528e4` |
| `CANDIDATES/BALANCED_MATRIX_BOUND_v1/INPUT_MANIFEST_v1.md` | `9aa5ee5e0141683376eaef163d1069abe9610aa4ef71b7003d6b0e19e4ecb00e` |
| `AUDITS/BALANCED_MATRIX_BOUND_v1/RECONSTRUCTION_v1.md` | `a4fafbe592ba9eaa6d5d2045567aab7ec02efcaebbc3e636229185088eb764f6` |
| `AUDITS/BALANCED_MATRIX_BOUND_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md` | `8c3347938021abcfc387e39c855de38575ba8ba116f5b5ae36ce38fa7ce5dbec` |

No embedded reference was followed. In particular, no source draft, working note, earlier brief, checklist, other audit or verdict, registry, search record, source document, or dependency file was opened. Promoted dependencies: none. Review was analytic; no mathematical experiment was run.

## Exact claim and complete correspondence

The contract requires, for every positive even integer \(m\), every positive integer \(n\), and every binary \(m\times n\) matrix \(M\) with pairwise distinct labelled columns of weight \(m/2\), the inequality
\[
V_2\le \frac1n\max_{\tau\in\mathcal P_n}A_M(\tau).
\]
Both arguments prove precisely that inequality for the same strategy supremum and the same partition functional. The notation \(B_M\) in the reconstruction is explicitly the maximum on the right, without an additional hypothesis or a changed object.

| Contract item | Candidate implementation | Reconstruction implementation | Comparison |
|---|---|---|---|
| All admitted \(m,n,M\) | Theorem and conventions; uniform row sequence in the coupling | Claim and definitions; product row space \(\mathcal R\) | Same unrestricted admitted parameter range |
| Labelled columns; distinctness; each column has \(m/2\) ones | Balance proves each generated stack is fair; distinctness is unused by the inequality | Same balance calculation; distinctness explicitly retained but unused | Same hypotheses; neither proof requires an extra structural condition |
| Repeated labelled rows and maximum over every row | \(R_{f(Y)}\) is bounded pointwise by the full row maximum | \(\rho_{g(X)}\) is bounded pointwise by the same full row maximum | Exact correspondence under the player relabelling below |
| Every set partition, including all class counts | Equality of \(g(Z^j)\) defines \(\tau_R\in\mathcal P_n\) | Equality of \(f(Y^{(j)})\) defines \(\tau_\rho\in\mathcal P_n\) | Same equivalence-class construction after relabelling |
| One original shared fair bit per actual class | \(\mathbf1_{\{Y_{k_c}=1\}}\), with distinct \(k_c\) across classes | \((1+X_{q_c})/2\), with distinct \(q_c\) across classes | Same bit law and same sharing rule |
| Independent infinite fair stacks | Uniform column mixture has the game law | Every coupled pair has the game law | The finite sum and finite mixture are exactly interchangeable as explained below |
| All measurable \(f,g:S\to\mathbb N\) | Fixed arbitrary pair, then supremum | Fixed arbitrary pair, then supremum | No bounded-range or finite-coordinate restriction in either proof |
| Completed-measure and almost-everywhere conventions | Explicit everywhere-defined measurable versions and null-event comparison | Explicit everywhere-defined measurable versions and null-event comparison | Both cover the full contract |
| Dependencies | No promoted dependencies; direct proof | No promoted dependencies; direct proof | No changed, hidden, or circular theorem-level premise |
| Required output | Bound on each pair, then displayed bound on \(V_2\) | \(np(f,g)\le B_M\), division by positive \(n\), then the same bound | Exactly the one required inequality; no altered optimum, equality, or attainment requirement |

The specialized numerical target and sharpness definitions in `STATEMENT.md` are not premises of either standalone matrix argument. This comparison makes no assertion that this auxiliary inequality alone settles that target.

## Central mechanism: exact relabelling, not merely matching conclusions

The candidate generates a family of stacks on the first player's side, keeps the other stack independent, partitions columns by the second player's selected coordinates, and averages a uniformly selected column. The reconstruction generates a family on the second player's side, keeps the first stack independent, partitions by the first player's selected coordinates, and sums all column successes. These are the same sampled-row and conditional-class-bit argument under the following explicit identification.

For this comparison only, use subscripts \({\rm c}\) and \({\rm r}\) to distinguish candidate and reconstruction names. Set
\[
f_{\rm c}=g_{\rm r},\qquad g_{\rm c}=f_{\rm r},\qquad
Y_{\rm c}=X_{\rm r},\qquad Z_{\rm c}^{j}=Y_{\rm r}^{(j)},\qquad
R_{\rm c}=R_{\rm r}.
\]
The corresponding strategy success events exchange their two factors. The law of an independent pair of identically distributed stacks is invariant under exchanging the stacks, so
\[
p(f_{\rm r},g_{\rm r})=p(g_{\rm r},f_{\rm r}).
\]
This identity follows directly by exchanging the coordinates of the product probability space; it requires neither a symmetric strategy nor a new game assumption. Thus the relabelling preserves the quantified fixed-pair result as well as the supremum.

Under the displayed identification, the candidate indices \(k_j=g_{\rm c}(Z_{\rm c}^j)\) equal the reconstruction indices \(I_j=f_{\rm r}(Y_{\rm r}^{(j)})\). Their induced partitions and class-coordinate selections are consequently identical for each row sequence. The candidate selected row \(R_{f_{\rm c}(Y_{\rm c})}\) becomes \(R_{g_{\rm r}(X_{\rm r})}\). Each candidate summand before division by \(n\) becomes exactly
\[
\mathbf1_{\{X_{\rm r,I_j}=1\}}\,M_{R_{g_{\rm r}(X_{\rm r})},j},
\]
the corresponding summand in reconstruction \(T\). Hence the candidate's conditional average over a uniform independent column \(J\) is reconstruction \(T/n\), pointwise in the independent stack and row sequence. Introducing an auxiliary uniform \(J\) into the reconstruction, or integrating it out in the candidate, gives exactly the other normalization. No estimate is lost or substituted at this step.

The shared central chain is therefore: independent row samples produce fair marginal stacks; selected-coordinate equality produces an actual column partition; fixing the row sequence leaves distinct coordinates of the independent stack as the independent class bits; the actually selected row is bounded pointwise by the full row maximum; bounded integration gives \(A_M\) of that actual partition; maximizing over all partitions and taking the strategy supremum gives the contract. All links of that chain are present in both proofs. The reconstruction does not replace any of these links by a different lemma or bypass the conditional shared-bit step.

The accepted `PREAUDIT_BRIEF_v2.md` supplies **no strategy hints**. There is therefore no additional prescribed mechanism to compare against beyond its exact contract. The explicit alignment above also verifies agreement of the actual central arguments; absence of hints has not been used to accept a proof merely because its endpoint agrees.

## Independent check of the entire reconstruction

1. **Measurable versions.** For each fibre \(\{h=k\}\), the completion convention supplies a product-measurable representative with symmetric difference contained in a measurable null set. The countable union of these null sets remains null. The least-index definition of \(h_0\), with default value \(1\), has exactly the stated measurable fibres and agrees with \(h\) off that union. Changes of \(f\) are tested at the marginal stack \(Y\), and changes of \(g\) at the marginal stack \(X\), so the union of exceptional success events has probability zero. Extension of an almost-everywhere function on its null exceptional set is measurable in the completion and is covered. These arguments do not require bounded strategy values.

2. **Coupling law.** For each fixed column, balance gives both sign probabilities \(1/2\). Distinct sampled row coordinates are independent, so every finite sign cylinder has probability \(2^{-t}\). The generated stack has precisely the fair product law. Its independence from the separately sampled \(X\) follows because it is a measurable function of \(R\). Thus every pair \((X,Y^{(j)})\) has the game law. No claim of joint independence of the different generated stacks is used. This is sufficient for the finite linearity-of-expectation identity \(\mathbb E T=np(f,g)\).

3. **Success identity and selected coordinates.** For each \(j\), \(E_j\) is exactly the first success indicator and \(M_{R_{g(X)},j}\) is exactly the second. Both evaluate the strategies on the other stack as required by the game definition. The sum \(T\) therefore counts the coupled successes with no reassignment of strategy arguments or omission of a factor.

4. **Actual partition and conditional bits.** Fixing \(\rho\) fixes all the selected positive integers \(i_j(\rho)\). Equality of these integers gives a partition of all labelled columns, with no split or merger beyond that equality. Distinct classes have distinct coordinate indices \(q_c\). Integrating over the independent product law of \(X\) makes their finitely many bits independent and fair, and columns of one class use the very same bit. The partition does not depend on \(X\). This verifies the exact joint law required by \(A_M(\tau_\rho)\), rather than just its one-bit marginals.

5. **Pointwise maximum.** For every \(X,\rho\), the value \(g(X)\) is a positive integer and \(\rho_{g(X)}\) is a labelled row. The actual sum is therefore at most the maximum over all labelled rows with the same class bits. Dependence of \(g(X)\) on those bits is allowed by this pointwise inequality. It is unnecessary that every row occur in \(\rho\), that the selected row have a particular conditional distribution, or that rows be distinct.

6. **Measurability and integration.** Compositions \(f(Y^{(j)}(\rho))\) are measurable into the discrete countable index set. Their equality events are measurable; explicitly, each is the countable union of events specifying their common integer value. The finite partition-valued map is consequently measurable. Selected-coordinate evaluations are measurable by the reconstruction's countable-union formula, applied also to \(R_{g(X)}\). All displayed sums and maxima are measurable, finite, and bounded by \(n\). The fixed-\(\rho\) integrals and the later integration in \(\rho\) are thus valid product-space integrations. They do not condition on a positive-probability singleton and require no independence between local or class-derived maximizers. The resulting inequality \(np(f,g)\le B_M\) holds for every arbitrary globally defined measurable pair. Taking the supremum and invoking the already proved version reduction covers all contracted pairs.

7. **Edge and scope checks.** The least admitted \(m\) is \(2\); the construction is valid there. For \(n=1\), the induced partition has its one actual class and no pairwise distinctness check is needed. One-class, singleton-class, and intermediate partitions all have the exact law established above. Labelled repeated rows, all-zero or all-one rows, and arbitrary unbounded selected indices introduce no new condition. Pairwise distinct columns are retained as a hypothesis but are not needed by either inequality proof; observing an unused hypothesis does not change the required claim. No finite cutoff, limit of strategy truncations, claimed attainment, hat-specific numerical value, or source reduction is invoked.

## Optional candidate observation and provenance comparison

The candidate additionally proves that distinct matrix columns generate pairwise unequal infinite stacks almost surely. The reconstruction does not include this unused observation. The contract requests only the matrix inequality, so this omission is not a missing required output or a different mechanism. The observation itself is correct: if columns \(i,j\) differ in \(d_{ij}\ge1\) labelled rows, the probability that their first \(N\) generated signs agree is \((1-d_{ij}/m)^N\), tending to zero; continuity for decreasing events gives zero probability of full agreement, and the finite union over column pairs stays null. For \(d_{ij}=m\) the finite-prefix probability is already zero; for \(n=1\) there are no pairs. Neither argument needs to recover the selected column from the observed stack.

The proof-author manifest records exposure to a source draft, including material beyond this standalone argument; the reconstruction manifest instead records only the fixed statement, exact contract, and accepted version-two brief as supplied mathematical sources. The latter also discloses its own generated working note and draft. Those generated files were not opened by this comparator, and no claim about their unseen contents is needed. Nothing in the authorized manifests supplies an additional mathematical dependency for either finished argument. The author manifest mentions the old brief's identity and hint; this comparator did not open that old brief and compared the actual accepted version-two brief listed above. This is a comparison of the recorded inputs, not an independent certification of other actors' unrecorded activity.

## Final version-bound determination

The reconstruction is mathematically complete for the exact contract. Every quantified hypothesis, object, strategy convention, dependency set, and required output maps to the candidate as recorded above. The player exchange is an explicit measure-preserving relabelling of the same argument, and the sum-versus-uniform-mixture distinction is an exact finite averaging identity. Neither constitutes a new proof mechanism or a bypassed step. No substantive correctness or claim-alignment objection was found in this analytic comparison.

The verdict is **PASS — VALIDATING** for `CANDIDATE_PROOF_v1.md` SHA256 `1286f20fb7d0f183080229a88fc30c868534487c40083820dd828f5d73aa3677` against `RECONSTRUCTION_v1.md` SHA256 `a4fafbe592ba9eaa6d5d2045567aab7ec02efcaebbc3e636229185088eb764f6`, under `CLAIM_CONTRACT_v1.md` SHA256 `818977f64bd09c722ca4ce90f3f3ff2bbe87cd08d4ff1960d711d012a906cd8a` and `PREAUDIT_BRIEF_v2.md` SHA256 `3781680a68168504e3640fcd3b45828a7e236cf9e4325fde4d809070b72528e4`. This verdict confers only this comparison result. It does not certify unseen leakage or hostile-audit records, advance a status, or assert cross-family independence.
