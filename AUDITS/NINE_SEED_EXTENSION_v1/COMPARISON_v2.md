# Exact reconstruction comparison v2

**Verdict: PASS for the exact pair `NINE-SEED-EXTENSION-001` v1 / `RECONSTRUCTION_v1.md`.** The reconstruction is a complete computer-assisted argument for the same nine contracted inequalities and implements the accepted brief's mechanism. The score, probability law, literal domains, complete class ranges, and required outputs agree. No substantive mathematical objection or unproved replacement dependency was found in the supplied packages.

This record does not promote a theorem, assess another verification record, or resolve `S-0001`. The theorem retains its input status, **candidate**, within this comparison record. Status advancement belongs to root after the full required cadence. No different-family review occurred here.

## 1. Exact version and input boundaries

The complete input set was frozen before substantive checking in `AUDITS/NINE_SEED_EXTENSION_v1/COMPARISON_INPUT_MANIFEST_v2.md`: the procedural assignment plus its thirty-eight hashed files. Every assigned hash matched on initial access and in the subsequent bounded check. The central version bindings are:

| Object | SHA256 |
|---|---|
| `STATEMENT.md` | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/NINE_SEED_EXTENSION_v1/CLAIM_CONTRACT_v1.md` | `e9f999fca7449aacb816b2e50bab31769cdb69bec8df3eb631764075c3b9554c` |
| `CANDIDATES/NINE_SEED_EXTENSION_v1/PREAUDIT_BRIEF_v1.md` | `afa691ba7aff41fc85abf81b4957f2966762e3f6b398939dade27edb300f0792` |
| `CANDIDATES/NINE_SEED_EXTENSION_v1/CANDIDATE_PROOF_v1.md` | `0a9dcdf1415d17d8ec2c263279bb16c0d0ecdd98ed8c4539cc7885b6870cafff` |
| `AUDITS/NINE_SEED_EXTENSION_v1/RECONSTRUCTION_v1.md` | `8ad008e2113232c6e36854eadac0e4944740db0ce0a0e62e4ae1b3d5ae2c9b79` |
| `EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_extension_v1.cpp` | `5cb3905dec6f8e00df0e4debd82eaf93f4be28600c5859acb063351c23a3d6d8` |
| `EVIDENCE/NINE_SEED_RECON_v1/recon_search_v3.cpp` and the byte-identical `recon_search_v4.cpp` | `3cf4110520c7f4ffac0fa17f1f2a1297a2c2d6fe872290c566f2add35381e78a` |

The candidate and reconstruction provenance manifests were read as inventories only. No unlisted reference was followed. No earlier comparison, hostile audit, leakage verdict, checklist, promotion record, registry, failed-route record, search discussion, historical executable, or historical execution plan was read. No web, children, or other agent was used. Communications with root concerned this assignment and the registration/result of the new bounded evidence check only. The reconstruction manifests report that its external mathematical inputs were exactly the statement, contract, and brief, with no promoted dependency; nothing in the inspected packages contradicts that inventory. This observation does not claim access to unseen historical conversations.

The new evidence is frozen separately in `AUDITS/NINE_SEED_EXTENSION_v1/COMPARISON_EVIDENCE_MANIFEST_v2.md`. No supplied source or proof was changed.

## 2. Complete contract correspondence

| Contract feature | Candidate and reconstruction correspondence |
|---|---|
| Original object | Both use arbitrary partitions of the same thirty labelled tokens \((a,b)\), with \(a\in\mathbb F_2^4\setminus\{0\}\) and \(b\in\mathbb F_2\). |
| Coordinates and rows | Both encode frequencies in low-bit-first order and evaluate all sixteen literal rows \(x=0,\ldots,15\), including zero. |
| Token orientation | Endpoint zero contributes \(\operatorname{parity}(a\mathbin{\&}x)\); endpoint one contributes its complement. Neither source reverses the prescribed seed orientations. |
| Probability law | Each nonempty class has one independent fair bit, reused at every token in the class. Complement pairing enumerates the full original bit cube exactly. |
| Separation | The sole pair restriction is inequality of endpoint class identities at each frequency. No restriction is imposed between distinct frequencies. |
| Fixed restriction | Frequencies \(1,\ldots,7\) are the literal hyperplane \(H=\{a:a_4=0\}\). Existing seed classes neither split nor merge. |
| Nine seed domains | The contract, both sources, and the candidate's literal seed outputs agree at all seven ordered pairs for each of `M1`, `M2`, `M3`, `M4`, `M5`, `M6`, `N3`, `N7`, and `U`. |
| Final class counts | Every \(C=r,\ldots,r+16\) is included: \(5,\ldots,21\) for the six `M` seeds, \(6,\ldots,22\) for `N3` and `N7`, and \(7,\ldots,23\) for `U`. |
| Other hypotheses | Neither proof requires nonsharpness of another plane, catalogue completeness, local-score classification, connectedness, simple class graphs, or a bound on class degrees. |
| Required output | Each of the nine exact-domain universal inequalities is \(A_4(\pi)\leq171/16\). Traversal work counters are not contracted outputs. |
| Dependencies and broader scope | Neither proof assumes any promoted lemma. Neither claims every partition has one of these restrictions or proves the global all-low-local case, `S-0001`, or the infinite-game conclusion. |

The candidate renames seed classes by first appearance. The reconstruction fixes their displayed names. For `N7`, the candidate's map on displayed names is \((0,1,2,3,4,5)\mapsto(0,1,2,3,5,4)\); every other seed uses the identity map. This is a class-name bijection, with the corresponding bijection of independent class bits. It preserves every token equivalence and endpoint orientation. The new finite check verified the source tuples, actual output tuples, and this renaming directly.

## 3. The reconstruction uses the original score law

Fix a prefix frequency set \(S\), put \(N=\lvert S\rvert\), and retain both tokens at each frequency. Write

\[
T_S(e,x)=\sum_{a\in S}\sum_{b\in\mathbb F_2}e_{c(a,b)}L_{(a,b)}(x),\qquad
M_S(e)=\sum_{a\in S}\bigl(e_{c(a,0)}\lor e_{c(a,1)}\bigr).
\]

At frequency \(a\), let \(u=c(a,0)\), \(v=c(a,1)\), and \(p=a\cdot x\). The contribution is \(e_up+e_v(1-p)\). If the two bits are equal, this equals their individual maximum for every row. If they differ, the maximum is attained precisely when \(p=e_u\). Therefore, at every assignment and row,

\[
M_S(e)-T_S(e,x)=\sum_{a\in S}\mathbf1[e_{c(a,0)}\ne e_{c(a,1)}]\mathbf1[a\cdot x\ne e_{c(a,0)}].
\]

Taking the minimum over the same sixteen rows proves the pointwise identity between the two packages' losses:

\[
F_S(e)=M_S(e)-\max_xT_S(e,x)=\delta_S(e).
\]

Separation means distinct class variables, not opposite bit values. Their independent fair distribution gives \(\mathbb E(e_u\lor e_v)=3/4\). Dependence between different frequency contributions remains intact. Linearity of expectation yields

\[
\mathbb E\max_xT_S(e,x)=\frac{3N}{4}-\mathbb E F_S(e).
\]

At full depth, \(N=15\), so the contracted inequality is exactly \(\mathbb E F_S\geq9/16\), with equality accepted. No local-plane probability distribution replaces this global original distribution.

For a legal descendant, all already present class variables retain their independent fair marginal law; only new variables are added. On each extended assignment, adding frequencies adds nonnegative terms inside the same minimum over rows. Thus the descendant loss is at least the prefix loss pointwise. Integrating over the new variables proves that any prefix satisfying \(\mathbb E F_S\geq9/16\) certifies every one of its descendants. This argument also covers a new class born at the final token and never reused.

## 4. Exact relation between the two score evaluators

Let the prefix have \(C\) classes and \(h=2^{C-1}\). At every row exactly \(N\) retained token functions equal one. Consequently

\[
T_S(1-e,x)=N-T_S(e,x).
\]

The original assignment cube decomposes into disjoint pairs \(\{e,1-e\}\); no pair is a fixed point. Using the representative whose last bit is zero, define \(R(e)=\max_xT_S(e,x)-\min_xT_S(e,x)\). The paired sum of maxima is \(N+R(e)\), and hence

\[
\mathbb E F_S=\frac N4-\frac{1}{2h}\sum_{e\text{ representative}}R(e).
\]

This proves the reconstruction's exact implemented inequality

\[
8\sum_{e\text{ representative}}R(e)\leq(4N-9)h.
\]

The source's `bound` function builds each class's sixteen actual token contributions, initializes the all-zero assignment, and enumerates all \(h\) representatives in reflected Gray order. For every positive iteration, the XOR of consecutive Gray words has exactly one set bit. The code adds the corresponding contribution vector when that bit turns on and subtracts it when it turns off. Inductively its sixteen stored scores are exactly \(T_S(e,x)\); it then adds their true maximum minus minimum. The held-fixed bit is the last class bit, the Gray loop varies exactly the other \(C-1\) bits, and the loop includes the all-zero representative and row zero. The inequality uses integer arithmetic and inclusive comparison.

For the candidate's evaluator, fix an assignment and let \(K(e)\) count active pairs. Let \(c_x=M_S(e)-T_S(e,x)\). Complementing all class bits keeps the active frequencies and reverses every active demand, so its costs are \(K(e)-c_x\). Thus

\[
F_S(e)+F_S(1-e)=\min_xc_x+K(e)-\max_xc_x=K(e)-R(e).
\]

This is exactly the candidate's ternary-table entry. Both \(K\) and \(R\) are invariant under complementation; their sum over complementary-pair representatives is independent of whether class zero or the last class is held fixed. Since each pair is active with probability \(1/2\), the representative sum of \(K\) is \(Nh/2\). Therefore the candidate numerator and the reconstruction range sum satisfy

\[
D(P)=\sum_{e\in\{0,1\}^C}F_S(e)=\frac{Nh}{2}-\sum_{e\text{ representative}}R(e).
\]

The candidate test \(16D(P)\geq9\,2^C\) is consequently identical to the reconstruction test. Complement losses themselves need not be equal; neither proof assumes they are.

I also checked the candidate implementation, rather than validating its objective through reconstruction totals. Its geometry table visits every ternary word and all sixteen rows, and computes the mismatch mask against literal parities. An inactive digit contributes no equation. Class birth duplicates the currently valid pattern array into the new bit's two halves; two births perform two such doublings. A pair changes only its previously unused frequency digit. Undoing that exact digit restores the parent's valid portion of the array. Any stale entries outside the parent's valid portion are overwritten by the next required expansion. Induction through initialization, birth, pair addition, recursion, and undo therefore establishes its exact original-assignment encoding throughout the tree.

## 5. Full extension coverage, including the reconstruction's symmetry

Distinguish the \(r\) seed classes by their nonempty seed intersections. Scan the sixteen outside tokens in the specified frequency order, endpoint zero before endpoint one. Name each class absent from the seed at its first outside occurrence. With \(u\) current names, the next endpoint uses an old name or exactly the next fresh name. After a fresh first endpoint, the second endpoint may use an old name or a second fresh name; it must differ from the first endpoint.

This gives precisely \(u(u-1)\) old-old choices, \(2u\) choices with one birth, and one choice with two births. For every contracted partition, the first-occurrence naming supplies one legal path. At a putative first divergence between two paths for the same partition, the next token's equivalence to previously scanned tokens determines the same old or fresh name, a contradiction. Every path conversely preserves the seed restriction and all pair separations, and creates only nonempty classes. Thus this is a bijection before any pruning or symmetry. Arbitrary later reuse of newly born classes is included.

The candidate traverses this entire canonical tree. The reconstruction uses one explicitly justified first-pair symmetry. Let \(t=(0,0,0,1)\) and let \(\tau\) interchange the two outside tokens at every frequency \(8,\ldots,15\), leaving seed tokens fixed. Then

\[
L_{(a,b)}(x+t)=L_{(a,b+a\cdot t)}(x).
\]

Here \(a\cdot t=0\) on \(H\) and is one outside. Applying \(\tau\) to a partition, with corresponding class bits, changes its score at \(x\) to the original score at \(x+t\). This is a row bijection, so it preserves the original score and the literal seed. It also preserves the pointwise prefix loss after matching class variables, since individual pair maxima are unchanged.

At the first outside pair, two distinct old names \((u,v)\) and \((v,u)\) define disjoint branches in bijection under \(\tau\). The same holds for old-new and new-old branches after canonical renaming of new classes. Retaining \(u<v\) therefore requires weight two for those branches. The two-new branch is mapped to itself after exchanging the two fresh class names; its entire subtree is retained with weight one. No claim of a free action inside that subtree is needed, and no further quotient occurs. The source's root comparison and weight condition implement exactly these cases. Subsequent calls retain the inherited weight and enumerate every later child.

The weighted root coefficients are consequently \(r(r-1)\), \(2r\), and one, exactly those of the unquotiented tree. This proves coverage of the omitted orientations, not merely agreement of a global count.

## 6. Descendant accounting and finite certificate boundaries

For a prefix with \(u\) classes and \(m\) remaining pairs, let \(B_m(u,C)\) count its completions with \(C\) final classes. The bijection above proves

\[
B_0(u,C)=\mathbf1[u=C],\qquad
B_m(u,C)=u(u-1)B_{m-1}(u,C)+2uB_{m-1}(u+1,C)+B_{m-1}(u+2,C).
\]

At each visit, the reconstruction does exactly one of four things: discharge the whole vector after the exact bound passes; charge an unsafe full leaf to `bad`; charge a whole timed-out subtree to `unresolved`; or visit its disjoint canonical children. A stopped flag does not silently discard later siblings: each is explicitly charged to `unresolved`. Omitting the score test at depths zero through two only causes additional child visits. At depth eight the bound is always evaluated before a leaf can be discharged. The representative weight multiplies every type of credit consistently.

Induction on remaining depth, together with the root bijections, proves conservation of the complete class-by-class count and that every discharged object satisfies the desired inequality. Thus zero `bad` and zero `unresolved`, with complete traversal and all totals discharged, certifies every contracted extension. Matching counts alone would not prove this induction; the score and traversal checks above provide its indispensable hypotheses.

The candidate uses the same recurrence. Its safe prefixes form an antichain in the canonical tree. Exact safe descendant charges and unsafe terminal leaves account for disjoint sets of full objects. In the actual `full` mode, the minimum-class parameter is zero, so the separate restricted-mode condition never removes a contracted object. A cap changes the status away from complete, and unaccounted objects remain `pending`. Complete status requires zero pending. The source's residual local-plane calculations occur only after an unsafe leaf is found; they do not prune any branch or supply any premise.

The independent count can be derived without either traversal recurrence. Put \(k=C-r\). Give the \(k\) new classes temporary distinct names, require them all to occur, and keep the old names distinguished. Inclusion-exclusion gives

\[
D(r,k)=\frac1{k!}\sum_{j=0}^k(-1)^j\binom kj\bigl[(r+k-j)(r+k-j-1)\bigr]^8.
\]

The division is valid because every temporary new name occurs, so renaming acts freely. The old seed names are not divided out. Alternatively, surjective colorings of the graph consisting of a distinguished \(r\)-clique and eight disjoint outside edges give

\[
B_8(r,C)=\frac1{C!}\sum_{q=0}^C(-1)^{C-q}\binom Cq(q)_r[q(q-1)]^8.
\]

Both count the same partitions: the seed-clique vertices must be in distinct blocks, and outside endpoints have only their within-pair conflicts. Algebraically, \(\binom Cq(q)_r/C!=1/((C-q)!(q-r)!)\) for \(q\geq r\); substituting \(j=C-q\) gives the first expression. At \(k=0\), the count is \([r(r-1)]^8\); at \(k=16\), it is one because every outside token has its own new class. All intermediate counts are included.

The independently written reconstruction coverage checker was inspected along with its runner and output. It checks literal seeds, all seventeen rows for each seed, exact counts, and complete status. Its final output is `INDEPENDENT_COVERAGE_PASS entries=153 seeds=9`; its bounded run records exit zero. The fresh comparator check additionally binds both packages to each other and requires their exact terminal records. It exited zero in approximately \(0.073\) seconds and reported `COMPARISON_FINITE_CHECK_PASS seed_domains=9 paired_final_class_entries=153`. It did not execute either historical search.

| Seed domain | Final classes independently reconciled | Exact full-object count per seed | Candidate unsafe/pending; reconstruction bad/unresolved |
|---|---|---:|---|
| Each of `M1` through `M6` | \(5,\ldots,21\) | \(54842962680385\) | All zero |
| Each of `N3` and `N7` | \(6,\ldots,22\) | \(286551104244401\) | All zero |
| `U` | \(7,\ldots,23\) | \(1363729957204481\) | All zero |

The candidate's output ends with the unique `end` record, mode `full`, nine completed seeds, and zero errors. Each seed has status `complete` and `no_residual_terminal`. Its summary exactly matches the actual result records. The certificate records successful compilation and execution and hashes matching the supplied source, runner, output, summary, and empty logs.

The reconstruction's `v3` run covers `M1`, and `v4` covers exactly the other eight seeds. Their sources are byte-identical. Each supplied seed output ends with its sole `STATUS COMPLETE_BOUND`, contains exactly the required class-count rows, and has zero unresolved and bad counts. The run logs record successful compilation and all nine successful search returns; their hashes agree with the permitted source, runner, and output files. The runners have closed stdin and real external subprocess timeouts. No timed-out result is used as a complete certificate.

Historical binaries and plans were not authorized inputs and were not read; their hashes remain reported provenance only. The verdict uses the inspected self-contained sources, inspected runners, and their bound execution records under the ordinary trusted-language/runtime model of this computer-assisted proof. It is not a newly rerun exhaustive search or a proof-assistant certificate.

## 7. Arithmetic and implementation boundary checks

For every reachable reconstruction recurrence state, \(u+2m\leq r+16\leq23\). A recursive call with positive remaining depth has \(u\leq21\), so all children fit the arrays indexed through class \(23\); the terminal state with \(23\) classes has no child. Contribution vectors use class indices \(0,\ldots,22\), and the representative mask has at most \(22\) varying bits. Row contributions and scores lie between zero and \(N\leq15\). Thus the Gray range sum is at most \(15\,2^{22}<2^{26}\), and both sides of its pruning comparison fit well inside signed \(64\)-bit arithmetic.

Every canonical outside-token relation is represented by sixteen labels drawn from at most \(23\) names. Full or subtree completion counts are therefore bounded by \(23^{16}<2^{80}\). A weighted subtree counts disjoint actual objects under the proved root bijection, so its count obeys the same bound. Nonnegative recurrence sums cannot overflow unsigned \(128\)-bit arithmetic. Work counters are not used in a score or coverage proof; their actual reported values also fit their types.

The candidate's ternary domain is \(3^{15}<2^{24}\); a byte stores the paired loss, which is at most \(15\). Its representative array contains \(2^{22}\) entries. Expansion into the second half occurs only when the resulting class count is at most \(23\). Its auxiliary completion array truncates above \(23\), which is harmless on every reachable state by the same \(u+2m\) bound. Even its unused auxiliary states have at most \(506\) effective choices per level and eight levels, safely within unsigned \(128\)-bit count capacity. All threshold and literal score numerators fit their \(64\)-bit types.

The candidate's workers share only immutable geometry and completion tables. Each worker's current relation, pattern array, and coverage arrays belong to its own search object. Dispatch/completion/error counters are atomic and output records use a mutex. No mutable score state is shared across seeds. The reconstruction runs one seed per process, so its static state is fresh for each recorded search. No floating-point value decides a score inequality or a count; elapsed time can only produce an incomplete status.

Disconnected components, parallel frequency edges, high-degree classes, classes absent from some local restrictions, and singleton new classes all remain in the canonical domain. At no point is the loss decomposed by components or different hyperplanes treated as independent. Equality at the threshold is retained in both sources. There is no upper-class exclusion inferred from the much smaller maximum class count actually evaluated before pruning: all larger descendant class counts are certified by the bit-marginal argument and charged separately.

## 8. Mechanism and dependency verdict

The accepted brief asks for direct work with labelled partitions and original shared fair class bits, all class births with independently checked finite coverage, and separate treatment of computational completeness and boundaries. Both packages implement all three obligations. More strongly, their central invariant is pointwise identical: the reconstruction's \(F_S\) is the candidate's \(\delta_S\). Their two exact score evaluators satisfy the explicit algebraic relation proved above and test precisely the same inequality. Their extension objects and child multiplicities coincide, with the reconstruction's sole symmetry accounted for by a complete score-preserving bijection.

The Gray-order evaluator, delayed first tests, and root symmetry are implementation differences within that same proved mechanism. They introduce no new assumed theorem, do not change the contracted claim, and do not bypass loss monotonicity, shared-bit evaluation, or any part of full extension coverage. Each computational package has its own included finite source and execution evidence; these are checked proof components, not imported unpromoted mathematical premises. The reconstruction therefore validates this exact candidate pair rather than requiring a different-claim or different-mechanism candidate.

All nine required universal inequalities follow for their literal domains. No unresolved gap remains in this comparison of the supplied exact versions. The broader conjecture is outside this claim contract and this verdict.
