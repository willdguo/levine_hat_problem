# A strict universal upper bound for Levine’s two-player hat problem

Result: V₂ ≤ 57/160 − 1/(310 × 2³¹).

Status: promoted, 7 October 2026. The exact proof reproduced below passed leakage review, hostile audit, proof-blind reconstruction and strict comparison. Its original frozen text still says candidate; that historical wording is retained unchanged. No cross-family or human audit has run. The conjecture V₂ = 7/20 remains unresolved.

This packet contains the unchanged upper-bound proof, exact dependency statements, the complementary-component theorem proof, and promotion records. The inherited rank-four computational certificate is identified rather than reproduced; its archival limitations remain explicit. Original source repository: https://github.com/willdguo/levine_hat_problem .

Outside-referee priorities: inherited rank-four certificate and scope; opposite-bit component coupling including loops; actual hyperplane restriction laws; leaf-only dyadic rounding and unrestricted measurable transfer.

## Upper-bound proof (unchanged)

# A dependency-modular strict upper bound — candidate proof v1

Date: 2026-10-07 UTC. Status: **candidate**, frozen for review. The two imported mathematical dependencies are the exact promoted statements E4-SOURCE v1 and CD001 v1, copied unchanged in this package. This new proof is not promoted or independently audited. The new dependency-modular candidate receives no inherited audit verdict, and earlier candidate/draft versions receive no retrospective validation. Its exact obligation is CONTRACT_v1.md; AUTHOR_MANIFEST_v1.md records the complete author exposure and output inventory.

This is a materially different dependency arrangement from the earlier self-contained structural proofs. It uses the exact admitted E4 and CD001 interfaces. It proves rank-four separation, actual hyperplane laws, finite arithmetic, and the full measurable transfer internally, while invoking rather than reproving the generic component theorem. The stronger cycle-space result is not used.

## 1. Definitions, exact promoted dependencies, and conclusion

For \(d\in\{4,5\}\), let
\[
G_d=\mathbb F_2^d,\qquad
J_d=(G_d\setminus\{0\})\times\mathbb F_2,\qquad
n_d=2(2^d-1),
\]
and let every \(x\in G_d\), including zero, be a row. For each labelled token \((a,b)\), put
\[
L_{a,b}(x)=a\cdot x+b\pmod2
=\frac{1-(-1)^{a\cdot x+b}}2,
\]
interpreted as an integer zero or one. Thus
\[
L_{a,0}(x)+L_{a,1}(x)=1\tag{1.1}
\]
for every frequency and row.

A complete partition \(\pi\) covers all of \(J_d\) with nonempty actual classes. Assign one independent fair bit \(e_c\) to each actual class, shared by all tokens in that class. Define
\[
S_\pi(x,e)=\sum_{(a,b)\in J_d}L_{a,b}(x)e_{c_\pi(a,b)},
\qquad
A_d(\pi)=\mathbb E_e\max_{x\in G_d}S_\pi(x,e).
\]
There is no restriction on class counts or identifications. A partition is all-separated if \((a,0)\) and \((a,1)\) belong to different classes for every nonzero \(a\).

Let \(\mathcal S=\{-1,1\}^{\mathbb N}\), with \(\mathbb N=\{1,2,\ldots\}\), carry its product sigma-algebra and fair product probability measure \(\nu\). For independent \(X,Y\sim\nu\) and deterministic measurable maps \(f,g:\mathcal S\to\mathbb N\), success means
\[
X_{f(Y)}=Y_{g(X)}=1.
\]
Let \(V_2\) be the supremum of the success probability over every such pair, without any finite-prefix or bounded-choice assumption and without assuming attainment.

### Admitted dependency E4

Every complete all-separated rank-four partition satisfies \(A_4\le171/16\). This includes all thirty labelled tokens, all sixteen rows, independent fair bits on actual classes, every class count from two through thirty, disconnected graphs, repeated edges, and all orientations and identifications.

Exact interface: EVIDENCE/UPPER_BOUND_AUDIT/ADMITTED_E4_STATEMENT_v1.md.
SHA-256: 7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc.
Its promotion is inherited, with the source and archival limitations stated there. No fresh validation of its historical computation or reconstruction is asserted.

### Promoted dependency CD001 v1

The following is the mathematical content of the exact promoted dependency CANDIDATES/COMPLEMENT_COMPONENTS_v1/PROMOTED_STATEMENT_v1.md, SHA-256 600169595ded3e338c551c85fa7579307272e3ec96ff1e730b2a74a717e1ddb6, copied unchanged as CD001_SOURCE_v1.md. Root supplied that exact promoted statement; its referenced proof and audits were not read. Its underlying contract has SHA-256 9ec5c8ac74d63f025ff332083ca1d717d9cb6e42a2a8b5dfd520a1d94a339217. Only the theorem statement, not its proof or cadence records, is imported.

Let \(R\) be any nonempty finite row set, \(q\ge1\), and \(T=\{1,\ldots,q\}\times\{0,1\}\). Suppose the fixed binary columns \(L_{i,b}:R\to\{0,1\}\) satisfy \(L_{i,0}+L_{i,1}=1\) pointwise. For every complete partition \(\pi\) of \(T\), define its score by the expected maximum over the whole row set using independent fair bits on its actual classes. Then there is a finite convex representation
\[
A(\pi)=\sum_{j=1}^M\lambda_jA(\rho_j),\qquad
M\ge1,\quad\lambda_j\ge0,\quad\sum_j\lambda_j=1,\tag{CD001}
\]
where the \(\rho_j\) are complete partitions of the same labelled tokens, their class graphs are connected, and each has at most \(q+1\) actual classes. Each score uses the original columns, the entire original row set, and independent fair bits on that leaf's actual classes. The class graph has one vertex per class and one labelled edge per \(i\) between the two token classes, allowing loops and parallel edges. The theorem applies to every original partition, including loop-only components and arbitrary class counts and sizes; no column balance is required. When the original partition is all-separated, the leaves can also be chosen all-separated.

We do not reprove CD001 here or use any proof, audit, or reconstruction record of it. Its exact promoted statement supplies the dependency. No stronger preservation assertion is assumed.

### Required conclusion from the two promoted statements

Using E4 and CD001 exactly as above,
\[
\boxed{A_5(\pi)\le\frac{1767}{80}-\frac1{5\cdot2^{31}}
\quad\text{for every complete rank-five partition }\pi,}\tag{1.2}
\]
and
\[
\boxed{V_2\le\frac{57}{160}-\frac1{310\cdot2^{31}}.}\tag{1.3}
\]
Only E4 and CD001 are imported mathematical premises. No cycle-space estimate, attainment witness, equality classification, or externally supplied measurable-game transfer is invoked.

## 2. Internal rank-four separation, including shared residual bits

We extend E4 to every complete rank-four partition. Suppose both tokens of one nonzero frequency \(a\) share an actual class \(c\). Delete these two tokens temporarily, retaining the induced classes on all remaining tokens and discarding a class only if it becomes empty. Call the remaining score \(R(x,z)\), where \(z\) has the inherited independent fair law on the remaining actual classes.

By (1.1), the deleted pair contributed the row-constant bit \(e_c\) to the original score, even if that same bit still controls other tokens in \(R\). Pointwise,
\[
\max_x S_\pi(x,e)=\max_xR(x,z)+e_c,
\]
so
\[
A_4(\pi)=\mathbb E_z\max_xR(x,z)+\frac12.\tag{2.1}
\]
There is no need for independence between \(R\) and \(e_c\) in this equality.

Restore the two deleted tokens as distinct fresh singleton classes with independent fair bits \(u,v\), independent also of \(z\), and leave all other class relations unchanged. This gives another complete partition \(\pi'\). For fixed \(z\), expectation of a maximum is at least the maximum of the expectations, hence
\[
\begin{aligned}
\mathbb E_{u,v}\max_x\bigl(R(x,z)+uL_{a,0}(x)+vL_{a,1}(x)\bigr)
&\ge\max_x\bigl(R(x,z)+\tfrac12L_{a,0}(x)+\tfrac12L_{a,1}(x)\bigr)\\
&=\max_xR(x,z)+\frac12.
\end{aligned}
\]
Average over \(z\) and use (2.1) to obtain \(A_4(\pi')\ge A_4(\pi)\).

This operation separates exactly the selected complementary pair without creating any newly co-classed complementary pair: every other token remains in its former induced class, and neither new singleton contains any other token. Iterating at most fifteen times gives a complete all-separated rank-four partition \(\sigma\) with \(A_4(\sigma)\ge A_4(\pi)\). E4 applies to \(\sigma\), proving
\[
A_4(\pi)\le171/16
\quad\text{for every complete rank-four partition.}\tag{2.2}
\]
The proof covers all original class counts, including one, and does not import any non-separated-partition theorem. This extension is needed because leaves supplied by CD001 for an arbitrary rank-five partition need not be all-separated.

## 3. Actual rank-four hyperplane laws and the unrounded rank-five ceiling

Let \(\pi\) be any complete rank-five partition. Let \(\mathcal H\) be all linear hyperplanes of its frequency space \(G_5\). They are the kernels of the thirty-one nonzero linear functionals; over \(\mathbb F_2\), distinct nonzero functionals have different kernels, because the only nonzero scalar is one. Thus \(|\mathcal H|=31\). A fixed nonzero frequency \(a\) lies in exactly fifteen such hyperplanes: functionals vanishing on \(a\) form a four-dimensional space, and excluding its zero functional leaves \(2^4-1=15\).

For each \(H\in\mathcal H\), restrict the token set to \(J_H=(H\setminus\{0\})\times\mathbb F_2\). The actual local classes are the nonempty intersections of original classes with \(J_H\). An original class contributes at most one local class; distinct surviving classes come from distinct original classes. No splitting or merging of surviving class identities occurs. Keep the original bit of each surviving class. Those bits form a subcollection of the original independent fair bits, so their marginal law is precisely the required independent fair law on the actual local classes. No independence between the restrictions for different hyperplanes is asserted.

For the same global assignment \(e\), put
\[
S_H(x,e)=\sum_{(a,b)\in J_H}L_{a,b}(x)e_{c_\pi(a,b)},
\qquad A_H=\mathbb E_e\max_{x\in G_5}S_H(x,e).
\]
Choose a linear isomorphism \(i:\mathbb F_2^4\to H\). The map sending a global row \(x\) to the linear functional \(a\mapsto a\cdot x\) on \(H\) is onto: extend a functional from a basis of \(H\) to a basis of \(G_5\), then represent that extension by the nondegenerate dot product. Its kernel is one-dimensional. Consequently the thirty-two global rows induce all sixteen local rows, each twice. After pulling labels back along \(i\), \(A_H\) is exactly the rank-four score of that complete induced partition. All local rows, including zero, are present; the repetitions do not affect a maximum. The class-bit law was checked above, so (2.2) gives
\[
A_H\le171/16.\tag{3.1}
\]
Pointwise for every global row and assignment,
\[
\sum_{H\in\mathcal H}S_H(x,e)=15S_\pi(x,e),
\]
since each frequency is counted fifteen times. Therefore
\[
15\max_x S_\pi(x,e)\le\sum_{H\in\mathcal H}\max_xS_H(x,e).
\]
Take expectations and use (3.1):
\[
A_5(\pi)\le\frac1{15}\sum_HA_H
\le\frac{31}{15}\frac{171}{16}
=\frac{1767}{80}=:B.\tag{3.2}
\]
We have only bounded the maximum of a sum by the sum of its maxima, not assumed that local maximizing rows can be selected compatibly. The bound applies to every actual rank-five partition, not merely to abstract independently chosen local restrictions.

## 4. Application of CD001 to arbitrary rank-five partitions

Fix any complete rank-five partition \(\pi\), with arbitrary class count and arbitrary co-classed complementary pairs. List the thirty-one nonzero frequencies as \(a_1,\ldots,a_{31}\); this is only a relabelling. Apply CD001 with
\[
R=G_5,\qquad q=31,\qquad
L_{i,b}(x)=L_{a_i,b}(x).
\]
The row set is finite and nonempty, all columns are binary, and their paired sums are one by (1.1). Pull \(\pi\) back along the bijection \((i,b)\mapsto(a_i,b)\). This bijection preserves the entire labelled token set, actual class identities, and scores. These verify every hypothesis of CD001. In particular CD001 does not require the original partition to be all-separated, does not require balanced columns, and includes graphs with loops.

Its conclusion, transported back by the same token bijection, is
\[
A_5(\pi)=\sum_{j=1}^M\lambda_jA_5(\rho_j),\qquad
\lambda_j\ge0,\quad\sum_j\lambda_j=1,\tag{4.1}
\]
where each complete leaf \(\rho_j\) has at most thirty-two actual nonempty classes and uses the original thirty-two rows and sixty-two columns with independent fair bits on its own actual classes. Its graph is connected, though connectedness itself is not additionally needed for the following arithmetic. Since the original \(\pi\) may be non-separated, the \(\rho_j\) are not presumed all-separated. No attempt is made to rederive CD001's structural chain here; (4.1) is the precise promoted theorem invocation.

For a particular leaf with \(C_j\le32\) classes, each assignment maximum is an integer and its expected score averages exactly \(2^{C_j}\) equally likely assignments. Thus
\[
2^{C_j}A_5(\rho_j)\in\mathbb Z,
\qquad 2^{32}A_5(\rho_j)\in\mathbb Z.\tag{4.2}
\]
The second conclusion multiplies the first integer by \(2^{32-C_j}\). Apply (3.2) to the actual leaf and round on this justified lattice:
\[
A_5(\rho_j)\le2^{-32}\lfloor2^{32}B\rfloor.
\]
Since
\[
2^{32}B=\frac{1767\cdot2^{28}}5,
\qquad1767\equiv2\pmod5,
\qquad2^{28}=(2^4)^7\equiv1\pmod5,
\]
the scaled ceiling has fractional part \(2/5\). Hence every leaf obeys
\[
A_5(\rho_j)\le B-\frac{2}{5\cdot2^{32}}
=\frac{1767}{80}-\frac1{5\cdot2^{31}}.\tag{4.3}
\]
The weights in (4.1) need only be nonnegative and sum to one; they need not be dyadic. Averaging the uniform bound (4.3) proves (1.2) for the original arbitrary partition. We do not claim that the original score lies on the \(2^{-32}\) lattice: that lattice is used only for the individual small-class leaves. No maximum-over-partitions attainment or small-class-extremizer assertion is required by this modular argument.

## 5. Internal transfer to all measurable infinite strategies

We now establish the game's exact comparison directly. Nothing about this transfer is part of E4 or CD001.

Fix any admissible deterministic measurable pair \(f,g:\mathcal S\to\mathbb N\). On a product probability space take an iid sequence of uniform rows \(R_k\in G_5\), an independent uniform token \(J\in J_5\), and an independent stack \(Y\sim\nu\). For each labelled token \(j=(a,b)\), set
\[
Z^j_k=2L_{a,b}(R_k)-1\quad(k\in\mathbb N),
\qquad Z^j=(Z^j_k)_{k\ge1},\qquad X=Z^J.
\]
Each column is balanced: if \(a\ne0\), choose a coordinate vector \(v\) with \(a\cdot v=1\); the pairing \(x\leftrightarrow x+v\) flips that column's entry, giving sixteen ones and sixteen zeros. Consequently for fixed \(j\), the coordinates of \(Z^j\) are independent fair signs, since they depend on the independent rows \(R_k\). Every finite-coordinate distribution is therefore the fair product distribution, which determines the product law. Thus \(Z^j\sim\nu\). Conditional on each \(J=j\), \(X\) has that same law; mixing over \(J\) preserves it. Because \(X\) depends only on \((R,J)\), it is independent of \(Y\). The constructed \((X,Y)\) has exactly the original game's joint distribution.

The sixty-two stacks \(Z^j\) need not be independent of one another. Their columns are distinct affine functions (equality at zero forces equality of \(b\), and equality at the coordinate basis rows forces equality of \(a\)), but distinctness is not needed for the comparison.

For a fixed row sequence \(R\), put \(k_j=g(Z^j)\). These are positive integers. Partition the sixty-two labelled tokens by equality of those integers:
\[
j\sim_{\pi_R}j'\quad\Longleftrightarrow\quad k_j=k_{j'}.
\]
Let \(k_c\) be the common integer attached to class \(c\), and set \(e_c(Y)=\mathbf1_{\{Y_{k_c}=1\}}\). Different classes have different indices \(k_c\). With \(R\) fixed, integration in the independent product stack \(Y\) therefore makes the actual class bits independent and fair. Tokens in the same class share exactly one bit, as required by the finite definition.

For fixed \(R,Y\), averaging the success indicator over the uniform independent token \(J\) yields
\[
\begin{aligned}
\mathbb P(\mathrm{success}\mid R,Y)
&=\frac1{62}\sum_{j\in J_5}
\mathbf1_{\{Z^j_{f(Y)}=1\}}\mathbf1_{\{Y_{g(Z^j)}=1\}}\\
&=\frac1{62}\sum_{j\in J_5}L_j(R_{f(Y)})e_{c_{\pi_R}(j)}(Y)\\
&\le\frac1{62}\max_{x\in G_5}\sum_{j\in J_5}L_j(x)e_{c_{\pi_R}(j)}(Y).
\end{aligned}\tag{5.1}
\]
The inequality is pointwise: regardless of how \(f(Y)\) depends on the entire stack, \(R_{f(Y)}\) is one of the thirty-two allowed rows. No independence is needed between \(f(Y)\) and any of the selected class bits, and the chosen integer is not bounded.

Integrating (5.1) in \(Y\) for fixed \(R\), using the exact fair independent law on the actual classes of \(\pi_R\), gives
\[
\mathbb P(\mathrm{success}\mid R)\le\frac1{62}A_5(\pi_R)
\le\frac1{62}\left(\frac{1767}{80}-\frac1{5\cdot2^{31}}\right).\tag{5.2}
\]
Then integrate in \(R\). This bounds the success probability of the original arbitrary pair \(f,g\). Taking the supremum over every such pair gives the same bound for \(V_2\).

Here every integral can be read as an ordinary iterated integral on the explicit product space, rather than conditioning on an individual infinite row sequence of positive probability. To verify measurability in detail, each coordinate of \(Z^j\) is measurable in its row coordinate, so \(Z^j\) is measurable into the product sigma-algebra and \(g(Z^j)\) is a measurable integer-valued composition. Each equality \(k_j=k_{j'}\) is a countable union of measurable fibre intersections, and the event of any particular finite partition is a finite intersection of those equalities or their complements. Thus \(R\mapsto\pi_R\), with its finite range, is measurable. Selected-coordinate evaluations are measurable because
\[
\{Y_{g(Z^j)}=1\}=\bigcup_{q\ge1}\{g(Z^j)=q\}\cap\{Y_q=1\},
\]
and for any row \(x\),
\[
\{R_{f(Y)}=x\}=\bigcup_{q\ge1}\{f(Y)=q\}\cap\{R_q=x\}.
\]
Every variable class-bit occurrence can be expressed directly as \(\mathbf1_{\{Y_{g(Z^j)}=1\}}\), so no measurable choice of variable class names is assumed. All finite column sums, finite row maxima, and indicators are bounded measurable functions. These facts justify every iterated integral and the conditional-probability versions displayed above.

If either strategy is altered on a null input set, the original game's possible change is contained in the union of the corresponding null events for \(X\) or \(Y\). In the coupling, every \(Z^j\) has law \(\nu\), so changes of \(g\) affect only a finite union of null events across the sixty-two columns; changes of \(f\) affect a null event of \(Y\). Thus null modifications preserve the argument. The stipulated domain is the product sigma-algebra, and no restriction or finite-prefix approximation of these measurable maps has been made.

Finally,
\[
\frac{1767}{80\cdot62}=\frac{57}{160},
\qquad\frac1{5\cdot62\cdot2^{31}}=\frac1{310\cdot2^{31}},
\]
so (5.2) proves (1.3). The resulting upper bound is greater than \(7/20\), since \(57/160-7/20=1/160>1/(310\cdot2^{31})\). It does not resolve the equality conjecture.

## 6. Scope and dependency status

The two mathematical interfaces used are exactly E4-SOURCE v1 and CD001 v1. Rank-four separation, its unrestricted consequence, the inherited-class hyperplane marginal laws, complete local row coverage, the hyperplane multiplicity, the dyadic arithmetic on the actual CD001 leaves, and the all-measurable transfer have all been proved within this candidate. No stronger claim about the generic theorem's preservation of local scores, endpoint orientation, or class-bit coupling across different leaves is needed. CD001's assurance about each leaf's own law is sufficient.

The argument is dependency-modular: CD001 is applied directly to an arbitrary rank-five partition, rather than importing or reproducing the author's earlier separation/component-contraction chain at rank five. E4 retains its exact inherited promotion and archival limitations. CD001 is imported only through its exact promoted statement. Their promotion does not establish this candidate's correctness, provide an independent verdict for it, or validate any earlier author version. The new candidate must undergo its own required review. Any substantive defect or material change in either promoted interface requires dependent-version review.

All inputs and output hashes are recorded in AUTHOR_MANIFEST_v1.md. No proof, audit, verdict, or reconstruction of CD001, other route, global ledger, or team/history information was read. Earlier versions were not edited. All mathematical reasoning was symbolic. Administrative reads, text writes, and content hashing do not constitute mathematical execution; no program, enumerator, optimizer, or inherited verifier was executed. This is candidate production only, with no audit or search credit.

## Exact inherited rank-four dependency

# E4-SOURCE v1 — exact admitted source interface

Status: promoted, inherited unchanged from FINAL-ASSEMBLY-001 v1, restricted here to its all-separated upper conclusion. This is an admission of an existing recorded promotion, not a new proof, fresh replay, fresh reconstruction or outside-family review.

Let J=(F_2^4 minus {0}) x F_2. For every partition pi of all thirty labelled tokens into nonempty classes, assume (a,0) and (a,1) lie in different classes for each nonzero a. Assign one independent uniform bit e_c to each actual class, shared by all occurrences of that class. Set L_(a,b)(x)=(a dot x+b mod2), interpreted as an integer bit. Then

A_4(pi) = E_e max_{x in F_2^4} sum_{(a,b) in J} L_(a,b)(x)e_{c_pi(a,b)} <= 171/16.

All sixteen rows, every class count from two through thirty, disconnected class graphs, repeated edges, all orientations and identifications are included. No equality classification, strategy realization, lower witness, game transfer or numerical improvement is part of this admitted interface.

Exact source proof: EVIDENCE/UPPER_BOUND_AUDIT/REPOSITORY/CANDIDATES/FINAL_ASSEMBLY_v1/CANDIDATE_PROOF_v1.md, SHA256 beba89e10579a1a1bf81417d1f64f22b24cfff5734f3710e43d06114fcc11c5f, Section7 first paragraph using Sections3–6.
Source contract SHA256 a92b32f97f1c24fdbf37b7312387a216572647f782e93d76a4be300eca200aaf.
Exact historical promotion: REPOSITORY/AUDITS/FINAL_ASSEMBLY_v1/PROMOTION_RECORD_v1.md beneath the same audit directory, SHA256 2dee15d5f93d9611e41e84f5d5bdc2fd424cf8d1a8ac0d9983b95dee9bb2d720.

Recorded effective full cadence: leakage7479a2e6cf4812aa6aa4fd91f9c777b15721504b133dc588524872779ac96fe5; hostile83db259a11e3f3a0fe91eec02b347596a04e3784faea92e3ccf67f289ff25c73; reconstruction14772e0f252f5db8a7e4622c3546376727f580d5d23bf3c02d01c5db3c0a4c7e; comparison9c515e371b3278076ed7d2b24ce0e981694f40647eab91774643e23d500d59f9. Exact full records and input manifests are under CADENCE_SOURCE/AUDITS/FINAL_ASSEMBLY_v1.

Admission review: SOURCE_ADMISSION_REVIEW_v1.md SHA256 4cca6e740bff238fb65ecb3d3d92b88b8cdcffe111fd69c33f36ff0d771499ab. It records the current r6 applicability review, full read/exposure manifest, all32 final bindings, all80 lower audit bindings and30 proof/contract hashes. Prior source retrieval and cadence evidence: SOURCE_AUDIT_v1.md and CADENCE_IMPORT_AUDIT_v1.md, with their exact manifests.

Dependencies inherited from the same source proof: D-CATALOG, D-SEEDS, D-LOW, D-COMP and D-SHARP, plus D-LOW's six graph premises. No D-NONSEP, D-ATTAIN or D-MATRIX is used for this interface. The exact effective source versions and historical promotions are recorded in the admission review and IMPORT_READINESS_v1.json.

Limitations retained: historical computational correctness and isolated reconstructions are inherited, not rerun here; some older selected-plane separate archival manifests are unavailable, with embedded hashes and full reports retained. The older nonseparated mechanism-comparison limitation is excluded by the narrowed dependency closure. Missing balanced-transfer brief/author manifest likewise does not affect this interface. Historical human attestations are provenance, not a new current outside-family audit. No source bytes are changed. Any substantive defect in this inherited premise requires retraction and dependent-version review; no new proof receives a status beyond its own completed cadence.

## Exact complementary-component dependency

# CD001 v1 — promoted dependency statement

Status: promoted. Exact underlying contract SHA2569ec5c8ac74d63f025ff332083ca1d717d9cb6e42a2a8b5dfd520a1d94a339217; full cadence in AUDITS/COMPLEMENT_COMPONENTS_v1/PROMOTION_v1.md. No promoted dependencies; no computation or outside-family audit.

Let R be any nonempty finite set, q>=1 an integer, and T={1,...,q}x{0,1} labelled tokens. Fix binary columns L_(i,b):R->{0,1} with L_(i,0)(r)+L_(i,1)(r)=1 for everyi,r; no balance assumption. For any complete partition pi ofT into actual nonempty classes with independent fair class bits, define A(pi)=E max_(r inR) sum_(i,b) L_(i,b)(r)e_(class(i,b)). The class graph has actual classes asvertices and one labelled edgei joining the two classes of(i,0),(i,1); loops/parallel edges allowed. All-separated means those two classes differ for everyi.

For everypi there exist finitely many complete partitions rho_j of the sameT and nonnegative weightslambda_j summingto1 such that A(pi)=sum_j lambda_j A(rho_j), each class graph G(rho_j) is connected, and each rho_j has at mostq+1 actualclasses. Each value uses the original columns, all original rows and independent fair bits on its own actualclasses. Ifpi is all-separated, everyrho_j may be chosen all-separated. The claim includes every classcount, nonuniformclasssizes and loop-only components.

Only this theorem statement is supplied as a dependency. Provenance references are not permission to read its proof or audits in an isolated reconstruction role.

## Complementary-component proof (unchanged)

# Complement components: standalone proof v1

Date: 2026-10-07 UTC.
Status: new auxiliary candidate; no audit, independent-reconstruction, search, or promotion credit is claimed.

## 1. Definitions and exact theorem

Let R be a nonempty finite row set, q >= 1 an integer, and T = {1,...,q} x {0,1} the labelled token set. Fix binary columns L_(i,b): R -> {0,1} satisfying

L_(i,0)(r) + L_(i,1)(r) = 1                         (1)

for every i and r. Columns need not be balanced over R, rows need not be distinct as binary patterns, and no rows are omitted.

Let pi be a complete partition of T into actual nonempty classes. Write v(i,b) for the class containing (i,b). Give its classes independent fair bits e_B in {0,1}, and define

S_pi(e,r) = sum_i sum_b L_(i,b)(r) e_[v(i,b)],
A(pi) = E max_(r in R) S_pi(e,r).

The class graph G(pi) has one vertex for each actual class and one edge labelled i with endpoints v(i,0), v(i,1). A loop counts as one edge; parallel edges remain distinct labelled edges. Every vertex contains at least one token and hence is incident to an edge. Connected components have their usual graph meaning, with a single vertex carrying only loops counted as a connected component. The partition is all-separated if the two tokens of every pair are in different classes, equivalently if the graph has no loops.

We prove that A(pi) is a finite convex combination of A-values of complete partitions of these same labelled tokens having connected class graphs and at most q+1 classes. All values use the fixed original columns and every row in R, with independent fair bits on the resulting actual classes. If pi is all-separated, every partition in the combination can be chosen all-separated.

More explicitly, if pi has n classes and c connected components, we construct a list of 2^(c-1) connected partitions, allowing repetitions, all with n-c+1 classes, whose equally weighted average value is A(pi). For c=1 this is the one-element list containing pi.

## 2. A row-independent term and a centered score

Put h_i(r) = L_(i,1)(r) - L_(i,0)(r). Equation (1) gives

L_(i,0)(r) = (1-h_i(r))/2,
L_(i,1)(r) = (1+h_i(r))/2.

For any bit assignment e, define

C_pi(e) = (1/2) sum_i [e_[v(i,0)] + e_[v(i,1)]],
D_i(e) = e_[v(i,1)] - e_[v(i,0)],
H_pi(e,r) = sum_i h_i(r) D_i(e).

Direct substitution proves, for every assignment and every row,

S_pi(e,r) = C_pi(e) + (1/2) H_pi(e,r).

Because C_pi(e) is independent of r and R is nonempty finite,

max_r S_pi(e,r) = C_pi(e) + (1/2) max_r H_pi(e,r).             (2)

Under any probability distribution in which each class bit is marginally fair, linearity of expectation gives E C_pi = q/2. Indeed, C_pi contains exactly 2q token occurrences, each with coefficient 1/2 and expected bit 1/2; class sizes do not need to coincide. Independence is not required for this calculation. In particular, with the independent fair class bits defining A,

A(pi) = q/2 + (1/2) E max_r H_pi(e,r).                        (3)

The same formula with conditional expectations holds whenever the conditioning preserves marginal fairness of every class bit. We will prove that fairness explicitly for the conditioning used below.

## 3. An exact two-branch component joining identity

Suppose c >= 2. Choose vertices u and v in distinct components of G(pi), and let K be the vertex set of the component containing v. Thus u is not in K. Every edge has either both endpoints in K or both outside K; there are no edges with just one endpoint in K.

Let

E_+ = {e_u = e_v},    E_- = {e_u != e_v}.

The independent fair pair (e_u,e_v) gives each event probability 1/2. Conditional on E_+, its two possible pairs are (0,0), (1,1), equally likely. Conditional on E_-, its two possible pairs are (0,1), (1,0), equally likely. All other class bits remain independent fair bits, independent of that conditional pair, since the event involves only u and v. In particular every class bit remains marginally fair on either event. Formula (2) therefore gives

E[max_r S_pi(e,r) | E_s]
 = q/2 + (1/2) E[max_r H_pi(e,r) | E_s]                     (4)

for s equal to + or -.

### Equality branch

Form pi_+ by replacing the classes u and v by their union, leaving every other class unchanged. This is a complete partition into n-1 nonempty classes. Conditional on E_+, use their common bit for the union class and the unchanged bits for the other classes. These n-1 bits are independent and fair: every assignment to them lifts uniquely to an assignment of the n original bits satisfying E_+, and each of the 2^(n-1) lifts has equal conditional probability.

For this coupling S_pi(e,r) = S_(pi_+)(e',r) at every row. Consequently,

E[max_r S_pi(e,r) | E_+] = A(pi_+).                         (5)

### Inequality branch: construction of its complete partition

Define a permutation sigma of the token set T. For each edge i having its endpoints in K, interchange its two tokens (i,0) and (i,1). For every other edge leave its two tokens fixed. This is a well-defined involutive permutation of T, including when an edge is a loop.

For each original class B, let B^sigma = {sigma(t): t in B}. The sets B^sigma form a complete partition into n nonempty classes because sigma is a bijection. Retain original class names as labels on these transformed classes; this is only bookkeeping. Now merge u^sigma and v^sigma into their union and leave all other transformed classes separate. Call the resulting partition pi_-. It is a complete partition of exactly T, with n-1 actual nonempty classes. The original column functions attached to the token labels are unchanged.

Conditional on E_-, define transformed bits indexed by the original class names by

z_B = 1-e_B if B belongs to K,
z_B = e_B otherwise.

This bit transformation is a bijection of all assignments. It takes E_- bijectively onto {z_u = z_v}, since z_u=e_u and z_v=1-e_v. Conditional assignments on E_- are uniform, so transformed assignments are uniform subject to z_u=z_v. After identifying these two equal bits, the n-1 bits, denoted w, on the actual classes of pi_- are independent and fair. Explicitly, any assignment of those n-1 bits lifts uniquely to a z-assignment with z_u=z_v, and then uniquely to an e-assignment in E_-; thus all 2^(n-1) assignments have equal probability.

### Inequality branch: all centered row scores are preserved

For an edge i outside K, sigma fixes its tokens and z fixes both endpoint bits. The difference of its bit at token (i,1) minus its bit at token (i,0), after the final merge, is therefore D_i(e).

For an edge i in K, write B_0=v(i,0) and B_1=v(i,1). After applying sigma to class memberships, token (i,1) belongs to B_0^sigma and token (i,0) belongs to B_1^sigma. Its new difference, before or after merging equal bits, is

z_(B_0) - z_(B_1)
 = (1-e_(B_0)) - (1-e_(B_1))
 = e_(B_1) - e_(B_0)
 = D_i(e).

The statement holds even when B_0=B_1, when both differences are zero. Merging the two classes with equal z-bits cannot change any token's bit value. Hence for every original assignment in E_- and every row r in the full set R,

H_(pi_-)(w,r) = H_pi(e,r).                                  (6)

The row-independent terms need not be equal pointwise. This is why (4) is used: their expectations both equal q/2. Applying (3) to pi_-, the independent fair distribution of w, (4), and (6), gives

E[max_r S_pi(e,r) | E_-] = A(pi_-).                         (7)

Equations (5), (7), and the probabilities 1/2 prove the exact identity

A(pi) = (A(pi_+) + A(pi_-))/2.                              (8)

### Graph properties of the two branches

Under the correspondence B -> B^sigma, the token permutation reverses endpoint roles on edges in K and changes no unordered pair of endpoints. Thus it preserves the entire undirected labelled multigraph, including loops, parallel edges, and components.

In either branch the only subsequent graph change is identification of u and v, which belonged to distinct components. The two components become one connected component: paths within either component remain paths, and their images meet at the identified vertex. All other components remain unchanged. Thus both new graphs have c-1 connected components and n-1 vertices.

If the original graph had no loops, identification creates none. An edge could become a loop only if its two previously distinct endpoints were exactly the two vertices being identified. But u and v lie in distinct components, so no edge has those endpoints. The token permutation also does not create loops. Therefore both branches preserve all-separatedness.

No step assumes that a component contains a non-loop edge. A component consisting of one vertex with one or more loops satisfies every construction and calculation above; its edge differences are zero and its marginal contribution to the row-independent term is handled by (4).

## 4. Iteration gives a convex combination, not merely domination

Induct on the positive integer c, the number of connected components. Positivity follows because T is nonempty and the partition is complete.

For c=1, use the one-element list consisting of pi with weight 1. It is connected and has n=n-c+1 classes.

For c>=2, apply (8). Each of pi_+ and pi_- has c-1 components and n-1 classes. Apply the induction assertion to each. Each branch value is an equal-weight average of 2^(c-2) connected-partition values, all with

(n-1)-(c-1)+1 = n-c+1

classes. Substitution in (8) expresses A(pi) as the equally weighted average of the combined list of 2^(c-1) connected-partition values. Every weight is 2^(-(c-1)), is positive, and the weights sum to 1. A repeated partition may remain as repeated entries in this finite list, or its weights may be summed.

If pi is all-separated, the two-branch construction preserves that property, so induction makes all leaves all-separated. Every leaf is a complete partition of the fixed labelled set T, uses the original columns without modification, and takes its maximum over the entire original R. Only class memberships have changed; the bit law at a leaf is exactly independent fair bits on its actual classes.

## 5. Connected graphs with q edges have at most q+1 vertices

For completeness, consider any connected finite multigraph with m>=1 vertices and q edges, allowing loops and parallel edges. If m=1, the bound m<=q+1 holds. If m>1, start with any one vertex in a set W. Until W contains every vertex, connectedness supplies an edge between W and its complement: take a path from a vertex of W to any vertex outside W and use its first edge leaving W. Choose such an edge and add its outside endpoint to W.

This process takes m-1 steps and selects m-1 distinct non-loop edges. An edge selected earlier has both endpoints in the subsequently enlarged W, so cannot be selected again as an edge leaving W. Thus q>=m-1, or m<=q+1. Parallel edges and loops do not invalidate this argument.

Each connected leaf from Section 4 still has exactly q labelled edges, one per original token pair. It therefore has at most q+1 classes. This establishes all assertions of the contract.

## 6. Scope and dependencies

The argument is entirely finite and standalone. It imports no nontrivial theorem, numerical estimate, promoted dependency, column-balance assertion, game-value bound, or assertion from the source argument. The finite uniform counting, algebra, induction, and graph edge count used above are proved explicitly. There is no restriction on class sizes or class count beyond being a complete partition of the 2q tokens, and no restriction on row patterns beyond (1).

The authorized unpromoted reconstruction supplied the component-joining idea as an author input. Its claims were not used as premises; the generic equality decomposition, distribution statements, pointwise centered-score preservation, separation preservation, and graph-size bound have all been established internally here. No mathematical program was executed.

## Upper-bound promotion record

# UB001 v1 — promoted strict universal upper bound

Date2026-10-07 18:50UTC. Status: promoted. This is not completion of S0001.

Exact result: every complete rank5partition of62labelled affine tokens, all32rows andactualindependentclassbits has A5<=1767/80−1/(5·2^31). Every deterministic measurable infinite strategy pair consequently has winningprobability atmost57/160−1/(310·2^31), and so does V2. The positive decrement is1/665719930880, about1.5e−12; the upper bound remains above7/20.

Exact mathematical dependencies: E4-SOURCEv1 inherited all-separatedrank4upper theorem, and promotedCD001v1 genericcomplementary-column decomposition. Their exact statementcopies below controlscope. No other importedbound, computation, gameattainment orfinite-prefixassumption.

Root read the entire proof via complete draft and exhaustive finaldiff, exactcontract/brief/dependencies/authormanifest, fullleakage/hostile/reconstruction/comparison andtheirmanifests. Allhashesbelow recheckedunchanged. Currentchecklist isr6 exactlymatchinghostile, withnoaddeditems requiring supplement. FreshleakagePASS; freshhostilePASS; completeproofblind reconstruction; freshstrictcomparisonPASS with explicitplayerexchange/finiteaverage correspondence andsame structuraldependency invocation. No substantive step wasrepairedorbypassed.

- StatementS0001 f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5
- Checklistr6 4210b558e7c438a1414db321ad4ef7f1e0359836bff6a74e99cfa9a2d50b42dd
- Contract 244d98015003e853f575b1cc25626a8774fae157b679d082d3eff3df9a2ce1c7
- Proof ca3e25b30d2004e27cc47431763f45ae367013d253d5904b319a137166c3e5d2
- Brief 3314b7f6477f89ee0da22edb7a6149b60fe1dcd000601207af21f3855331f723
- Author manifest cf886e84c101b34d6cc5402c3d26e6151ec10a9bf6a19aef9ea681e0f57d5fcc
- E4copy 7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc
- CD001copy 600169595ded3e338c551c85fa7579307272e3ec96ff1e730b2a74a717e1ddb6
- Leakage 0287091c47bd038e6524fc27f3b5173c26ffa59105ae6f9d848106efca15743b
- Hostile e50aa781fdf28685f4cb54f55e05461e21c01395ff9203958dd5d29e47d74299
- Reconstruction 6dff3cc76e074db4ae70cc35b4e37a0a07122503bfe79fbc273d0210c90d23e1
- Reconstruction inputmanifest 23805301cf9dfa92acee677c4a9e8fe79464e3e48d45a9320b120575e4786fa3
- Comparison cd4fb14d7a7d2fd7cecf11fda1c1c91e4587882063620525ec791ee550d9b7b0
- Comparison inputmanifest 7742f3de44563cc18280b5177d04f5c4a50df6911a33c3ca2084be419c458ee9

Allrequiredgatespassed for these exactbytes, establishing verifier-backedstatus; thisrecord andPROVEDP0016 promote UB001v1. Priorstrictv1comparisonfailure andstrongerv2incompletereconstruction remain unchanged andarenotvalidatedretroactively.

No different-model-family/human audit has run or isavailable. E4’s historical computational andarchivallimits remaininherited; thisnewanalyticproof didnotreplaythem. An outside referee shouldcheckfirst: (1) the inheritedE4finitecertificatechain andfullscope; (2) CD001opposite-bit componentcoupling includingloops andexpectedconstant; (3) nonseparatedrank4extension andactualhyperplanebit/rowlaws; (4) leaf-onlydyadicrounding andunrestrictedmeasurabletransfer. A substantive failure retractsthisexactversion andeverydeclareddependentversion. No suchfailureisidentified.

The exactgoal V2=7/20 remainsunresolved. RUN_STATE mustremainrunning; theintermediateimprovementdoesnotfulfilthecompletioncondition.

## Component-theorem promotion record

# CD001 v1 — promotion record

Date2026-10-07 18:20UTC. Status: promoted, after all required exact-version checks passed. This is an auxiliary theorem, not S0001 completion. No mathematical dependency or computation.

Exact claim is CANDIDATES/COMPLEMENT_COMPONENTS_v1/CONTRACT_v1.md: every complete partition of arbitrary q>=1 labelled complementary binary-column pairs over a nonempty finite row set has its independent-fair-class-bit expected maximum represented exactly as a finite convex combination of values of complete connected partitions on the same tokens, each with at mostq+1actualclasses; all-separated inputs admit all-separated leaves. Loops, parallel edges, unequal classes, unbalanced columns and all original rows are included.

Root read the full contract, zero-hint brief, proof, author manifest, leakage report, hostile report, complete proof-blind reconstruction and manifest, complete strict comparison and manifest. All hashes below were rechecked unchanged. The current checklist is exactly r6, matching the hostile audit; no later item requires a supplement.

- S0001: f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5
- Checklist r6: 4210b558e7c438a1414db321ad4ef7f1e0359836bff6a74e99cfa9a2d50b42dd
- Proof: 0ed130c89a77f47019e41702e0e3fff3d96005d3a9448cc1d4318a56d88ce68c
- Contract: 9ec5c8ac74d63f025ff332083ca1d717d9cb6e42a2a8b5dfd520a1d94a339217
- Brief: 9a61cb69810c64c7ff114530d59c640cb2f48abe76e25ddb4bc5b6d4d8233a42
- Author manifest: fcaf11abb6facb294b72bf473e12de1314ab64f87783543fe3731a098a0da302
- Leakage PASS: acb8a910281579c7094315688bb789a1c540d77ff389c0ef644d1f386d3e181d
- Hostile PASS: 91ea91e8a2c55587b8e840ff3fecc178024cdd63b6ac5861aa6ea00922925566
- Reconstruction: 9aea8733ae8e92fd0e2fbe07ebc96443b1b33313c58e8dd86776e6e76bac89d7
- Reconstruction input manifest: e9372e2dcf48f836f17dc20ca6e95489fb3f9f88f885802513522c6e5086ea86
- Comparison PASS: 718318910a5ed66d5d53c64f49b42956ca5c16da149884ffee9a85d80dbce030
- Comparison input manifest: 4164bfb9cc650be43c406e1165b16473a23a28f64e6b8574d9e4518aa05103a5

The strict comparator proves the reconstruction's row-independent offset equals exactly the author's difference of centered-score constants, and matches actual component permutation/bit complementation/merge, finite convex recursion and graph-size bound. No changed mechanism or bypassed substantive step remains. The theorem is therefore verifier-backed and is recorded in PROVED.md P0015 as promoted.

No outside-model-family or human audit has run or is available. Final source/candidate audit failures elsewhere are not repaired retroactively. In particular this promotion does not validate RANK_FIVE_STRICT_BOUND_v1 orv2. It removes their component-reduction dependency for a genuinely new modular proof, whose own cadence is still required. A substantive later failure retracts this exactversion and every declared dependentversion.
