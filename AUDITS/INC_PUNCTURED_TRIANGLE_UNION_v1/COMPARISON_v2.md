# Exact comparison — INC-PUNCTURED-TRIANGLE-UNION-001 comparison version 2

Mathematical status: **candidate**. This record does not advance any claim's status.

This immutable version corrects mathematical delimiter and command serialization in `COMPARISON_v1.md`; it makes no mathematical or verdict change. The original version remains preserved.

## Version-bound verdict

**PASS for this exact comparison pair.** The reconstruction proves both implications of the exact claim contract, its mathematics is complete, it uses the original objects and probability space, and it implements the accepted brief's binary-linear-algebra and affine-event mechanism. The two arguments differ in their local proofs of rank and affine-union statements. These differences do not change the claim, the operative mechanism, or the dependency set: both establish the same normal-span obstruction to a small union, as mapped explicitly below. This verdict is not based merely on equality of their final conclusions.

The verdict applies only to these exact versions:

- Candidate: `CANDIDATES/INC_PUNCTURED_TRIANGLE_UNION_v1/CANDIDATE_PROOF.md`, SHA256 `926560b4be9d36482de3ce6d68110d3d0595eb89d6a6eaaca07e7af40c8c3890`.
- Contract: `CANDIDATES/INC_PUNCTURED_TRIANGLE_UNION_v1/CLAIM_CONTRACT.md`, SHA256 `41211e7a078b7f827a5ca69d0187c2642c38ed577dab2ea5b183c022d62908f9`.
- Accepted brief supplied for this comparison: `CANDIDATES/INC_PUNCTURED_TRIANGLE_UNION_v1/RECONSTRUCTION_BRIEF.md`, SHA256 `24c6c4795ff3ac8ff1e89589b585cad1afaa22f8c7750a92e9cb37b792985b3f`.
- Reconstruction: `AUDITS/INC_PUNCTURED_TRIANGLE_UNION_v1/RECONSTRUCTION_v1.md`, SHA256 `760b5272fa595026533047cd30a2ea0508161a0359b960e36d1b8fde0322fd76`.

The complete actual-input inventory was frozen first in `COMPARISON_INPUT_MANIFEST_v2.md` in this directory. All seven allowed input hashes matched the supplied hashes. Author and reconstruction manifests were read only as inventories; no reference in either was followed. No hostile audit, leakage record, other comparison, route, registry, source proof, state file, web source, or computation was consulted. No promoted dependencies exist in this contract. This comparator does not confer a cross-family audit label or make a promotion decision.

## Complete claim and object mapping

| Obligation | Candidate | Reconstruction | Finding |
| --- | --- | --- | --- |
| Ambient domain | \(V=\mathbb F_2^4\) | Identical \(V\) | Same field, dimension, and all domain vectors. |
| Deleted points | Arbitrary distinct \(a,b\in V\setminus\{0\}\) | Identical hypothesis | Distinctness and nonzero values imply independence over \(\mathbb F_2\); neither proof imposes a special orbit representative. |
| Surviving domain | \(X=V\setminus\{0,a,b\}\) | Identical \(X\) | Exactly thirteen domain points; \(a+b\) survives. |
| Target vector space | Arbitrary finite-dimensional binary \(W\) | Identical \(W\) | No unstated dimension restriction. |
| Map | \(f:X\to W\setminus\{0\}\), with spanning image | Identical map hypothesis | Both permit repeated image values and use spanning when converting image bounds to bounds on \(r=\dim W\). |
| Triangle index set | All unordered \(\{x,y,x+y\}\subseteq X\), \(x\ne y\) | The same index set | Each triangle has exactly three distinct nonzero domain vectors. Multiple ordered descriptions do not change the union. |
| Triangle event | \(E_T\) | \(F_T\) | Both require the three original functional evaluations to equal one. |
| Normal space | \(N_T=\operatorname{span} f(T)\) | \(D_T=\operatorname{span} f(T)\) | Reconstruction notation \(D_T\) is the candidate's normal space \(N_T\), not the candidate's annihilator direction. |
| Event direction | \(N_T^\perp\le W^*\) | The direction of the fiber of restriction to \(D_T\) | Identical annihilator subspace. |
| Nonempty index set | Those \(T\) with \(E_T\ne\varnothing\) | Defective triangles, with \(\delta_T\ne0\) | Both prove these descriptions equivalent. |
| Probability space | Uniform \(\lambda\in W^*\) | Uniform \(\lambda\in W^*\) throughout | Conditioning in the reconstruction is evaluated inside this probability space and is justified by a basis argument. |
| First output | For every permitted object, \(r\ge5\implies\Pr(E_f)\ge1/8\) | Identical implication | Fully proved. |
| Second output | For every permitted object, \(r\ge6\implies\Pr(E_f)\ge7/32\) | Identical implication | Fully proved, including equality in the lower bound. |
| Dependencies | None promoted; all used lemmas proved in the candidate | None promoted; all used lemmas proved in the reconstruction | No new premise or external theorem is introduced. |
| Scope exclusions | No injectivity or graph-realizability assumption; no full hat-problem conclusion | Identical scope | Neither silently adds the none-sharp hypothesis or claims the fixed target follows from this auxiliary statement alone. |

The cases \(r<5\) impose no conclusion under either implication. An image with thirteen values automatically restricts possible spanning dimensions, but neither proof uses an unsupported larger-rank case reduction. The entire quantifier range in the contract is respected.

## Reconstruction: detailed mathematical check

### Nonempty events and their exact sizes

For nonzero \(u,v,w\in W\), assigning value one to each defines a functional on their span exactly when every relation among them has even coefficient sum. The only possible odd-weight relations among three positions have weight one or three. Weight one is excluded by nonzero image values; weight three is precisely \(u+v+w=0\). This remains true when two or all three values coincide. With no odd relation, the prescribed value of a linear combination is independent of its expression, so the proposed functional is well-defined and linear. It extends to \(W\) by extending a basis.

Thus the reconstruction correctly proves

\[
F_T\ne\varnothing\quad\Longleftrightarrow\quad\delta_T\ne0,
\qquad
\Pr(F_T)=2^{-\dim D_T}.
\]

The restriction map \(W^*\to D_T^*\) is surjective, and its kernel has dimension \(r-\dim D_T\). This supplies the stated fiber size without replacing the ambient probability measure. The asserted bound \(\Pr(F_T)\ge1/8\) follows because at most three vectors span \(D_T\).

### No defective triangle forces image rank at most four

Because \(a,b\) are independent, assigning one to each extends to a functional \(\ell\in V^*\). This functional is nonzero, so its kernel \(H\) has dimension three. Neither deleted point belongs to \(H\), and therefore every nonzero point of \(H\) survives.

If all triangle defects vanish, the map on \(H\setminus\{0\}\), with zero assigned at the origin, is additive. For distinct nonzero arguments, their sum is a nonzero surviving point of \(H\) and the required triangle is allowed. Equal arguments give zero in characteristic two, and arguments containing zero are immediate. Hence this extended map \(g:H\to W\) is linear.

The complement of \(H\) has eight points and contains both deleted points, leaving six surviving points there. Choosing any surviving \(t\notin H\) is therefore legitimate. For any other surviving \(s\notin H\), \(s+t\in H\setminus\{0\}\), and the three points \(s,t,s+t\) form an allowed triangle. The formula \(f(s)=f(t)+g(s+t)\) follows. The same containment for \(s=t\) holds directly. All image values thus lie in a space of dimension at most four. Spanning now gives \(r\le4\). This proves the first required implication when combined with the event-size result.

### Defective-triangle normal span loses at most one dimension

Let \(M\) be the span of the image values on all defective triangles, and fix one defective triangle \(T_0\). Its frequency span \(U\) is two-dimensional and \(U\setminus\{0\}=T_0\). Both deleted points are outside \(U\), because \(T_0\subseteq X\).

Each of the three nonzero cosets of \(U\) originally has four points and loses at most two, so its surviving set \(Y\) has at least two points. Suppose one survivor \(d\) has \(f(d)\notin M\). For every other survivor \(e\), the vector \(d+e\) lies in \(U\setminus\{0\}\subseteq X\). The triangle \(\{d,e,d+e\}\) cannot be defective: by the definition of \(M\), that would put \(f(d)\) in \(M\). Therefore

\[
f(e)=f(d)+f(d+e),\qquad f(d+e)\in M,
\]

and all image values on \(Y\) are outside \(M\). Applying the same reasoning to any pair of distinct survivors shows that every such pair triangle has zero defect.

If three distinct survivors \(d,e,h\) existed in that coset, adding their three pair relations would give

\[
f(d+e)+f(e+h)+f(h+d)=0.
\]

The arguments here are distinct nonzero elements of the two-dimensional space \(U\): equality of any two would force equality of two of \(d,e,h\). They consequently exhaust \(U\setminus\{0\}\). The displayed equality contradicts the choice of defective \(T_0\). Thus every coset with at least three survivors has all image values in \(M\).

At most one coset has only two survivors, because this requires both deleted points in that coset. If there is such a coset, its two image values are either both in \(M\), or the displayed pair relation shows that they lie in one common coset of \(M\) and contribute at most one dimension. The values on \(U\setminus\{0\}\) lie in \(M\) by definition. This covers the entire domain, so spanning yields

\[
r\le\dim M+1.
\]

The argument covers both placements of the holes: different cosets, and a common coset. It makes no injectivity or nonzero-quotient assumption.

### Affine-union lemma

The lemma's family is finite. Its application has one member per defective frequency triangle, so this is exactly the needed setting. The restriction event for each three-dimensional \(D_i\) is nonempty and has measure \(1/8\), including the case of a zero prescribed functional on \(D_i\).

Assume the union has measure less than \(7/32\). Incompatible prescriptions on \(D_i\cap D_j\) give disjoint events and union measure \(1/4\), a contradiction. For compatible prescriptions, a well-defined functional on \(D_i+D_j\) is given by adding their values on a decomposition; compatibility is exactly what makes that value independent of decomposition. Its extension to \(W\) proves

\[
\Pr(F_i\cap F_j)=2^{-\dim(D_i+D_j)}.
\]

Consequently every pair is compatible and has normal-space sum of dimension at most four. As both dimensions are three, every pair of normal spaces intersects in dimension at least two.

The subsequent common-plane argument is complete. Choose distinct \(D_1,D_2\); if no such pair existed, the total normal span would have dimension three, contrary to the lemma's hypothesis. Then \(H=D_1+D_2\) has dimension four and \(K=D_1\cap D_2\) has dimension two. Total normal span at least five guarantees some \(D_3\not\subseteq H\). The intersections \(D_3\cap D_1\) and \(D_3\cap D_2\) each have dimension at least two, while \(D_3\cap H\) has dimension at most two. Therefore both intersections equal \(D_3\cap H=K\). For a general \(D_j\subseteq H\), the at-least-two-dimensional intersection \(D_j\cap D_3\subseteq K\) forces \(K\subseteq D_j\). For \(D_j\not\subseteq H\), repeating the same dimension argument with \(D_1,D_2\) forces \(K\subseteq D_j\). No third configuration is omitted.

All prescriptions agree on \(K\), since every pair is compatible. The lines \(D_i/K\) span \(M/K\), whose dimension is at least three. Three independent such lines therefore exist. Choosing one representative vector on each and adjoining a basis of \(K\) gives five independent vectors of \(W\). Uniformity on \(W^*\) makes their five evaluations independent fair bits. Conditioning on the two evaluations on \(K\) leaves three independent fair bits. The selected three events each specify one of those three bits, so precisely one of the eight conditional patterns misses all of them. Their union has probability

\[
\frac14\left(1-\frac18\right)=\frac7{32},
\]

contradicting the assumed strict upper bound. This proves the weak lower bound claimed by the lemma. The strict-contradiction formulation loses no equality case.

### Final assembly

For \(r\ge6\), the no-defect result first guarantees a defective triangle. The normal-span result then gives \(\dim M\ge5\). If a defective triangle has normal-space dimension at most two, its measure is at least \(1/4\ge7/32\). Otherwise all nonempty events have normal dimension exactly three and meet the affine-union lemma's hypotheses. This gives precisely the second required implication, while the earlier argument gave the first. There is no circular appeal to either threshold in proving a needed lemma.

## Candidate mathematics and correspondence of the critical steps

I also checked the candidate's reasoning needed for comparison, rather than treating it as a black box.

1. **Punctured extension.** In the candidate's first section, different nonzero cosets of \(P=\operatorname{span}\{a,b\}\) have nonzero sum outside \(P\). Thus both uses of a triangle relation in proving \(A_x=A_y\) are on allowed triangles. A different nonzero coset exists to compare two points in the same coset, because \(V/P\) has three nonzero elements. The shifts by \(a,c=a+b,b\) stay outside \(P\). The final cases cover pairs in \(P\), one point in \(P\), and two points in equal or different outside cosets. The extension genuinely applies to zero-valued maps as stated.
2. **Empty events.** Its linear-functional separation argument gives the same odd-relation criterion as reconstruction Section 1. Nonzero original values exclude the weight-one obstruction. Quotient values are never subjected to that nonzero requirement.
3. **Quotient rank.** A subspace containing every nonempty event's normal space makes the quotient map additive on both types of triangles: empty-event triangles retain their zero defect, and all values of a nonempty-event triangle become zero. The extension is surjective onto the quotient because the original image spans \(W\). Frequency spans of nonempty triangles lie in its kernel. These facts establish the candidate's displayed rank inequality with its stated quantifiers.
4. **Two events.** At the second threshold, a nonempty event of codimension at most two already suffices. With all codimensions three, a sole affine event would give a three-dimensional total normal space and at least a two-dimensional frequency kernel, forcing \(r\le5\). Distinct nonempty events with nonempty intersection have normal sum dimension at least four; dimensions at least five or disjointness already give the required union bound.
5. **Containment in a pair.** In the remaining normal-sum-dimension-four case, an affine space \(F\) of the same dimension as the two selected events can be contained in one of them only by equality. Otherwise its two covering intersections must be disjoint hyperplanes. Disjoint affine hyperplanes over the binary field have the same direction, since different directions give two independent solvable equations. The common direction has dimension \(r-4\) and equals the intersection of the two event directions. Annihilator reversal therefore gives the asserted containment of \(N(F)\) in the four-dimensional normal sum.
6. **A third event.** If it is not covered by the first pair, its two proper affine intersections cover at most three quarters. The candidate checks the two-half case, including coincident hyperplanes and intersecting distinct hyperplanes; disjoint halves are excluded exactly by noncoverage. The increment is consequently at least \(1/32\). Distinct frequency triangles have distinct two-dimensional frequency spans, so the rank contradiction used to require an uncovered third event is also valid.

These checks expose no mathematical failure in the candidate or reconstruction. They are not a replacement for the separate hostile audit or any checklist supplement.

## Mechanism comparison: explicit decision and evidence

The accepted brief gives two mechanism hints: use finite-dimensional binary linear algebra, and interpret simultaneous evaluation constraints as affine subspaces of the dual. Both arguments implement those hints with the same original triangle events, their normal spaces, and rank-versus-union analysis. The match is substantive, not just terminological. Their shared necessary components can be expressed on the exact same objects as follows:

- A triangle event is empty precisely when its image triple is additive; otherwise its measure is a reciprocal power of two controlled by its normal-space dimension.
- If all triangle events are empty, additivity on the punctured frequency domain bounds the image rank by four.
- In the second-threshold case where every nonempty event has normal dimension three, the total span of these normals must have dimension at least five.
- A family of affine events with three-dimensional normals and total normal span of dimension at least five has union measure at least \(7/32\).

The candidate does not package the last two components as the reconstruction's separately numbered lemmas. Nevertheless, its own proved steps establish precisely these components. To check this without importing the reconstruction as a premise, let \(M\) denote the candidate's sum of the nonempty-event normal spaces. If there were just one nonempty frequency triangle, its rank inequality with \(L=M\) would give \(r-3\le2\), contradicting \(r\ge6\). With two distinct such triangles, their frequency span has dimension at least three; the same proved inequality with \(L=M\) gives \(r-\dim M\le1\), hence \(\dim M\ge5\). This is exactly the quantitative normal-span bound needed by the reconstruction. The reconstruction gives its own direct punctured-coset proof of this bound, in fact proving a stronger internal rank statement, without assuming the candidate's extension.

Likewise, the candidate's affine geometry independently yields the last component. If all events coincide, their total normal span has dimension three. Otherwise choose two distinct events. Disjointness or a normal sum of dimension at least five already gives the desired union measure. The only remaining pair has normal sum of dimension four and union measure \(3/16\). Any uncovered third event adds at least \(1/32\). If there is no uncovered event, the candidate's normal-containment argument puts every normal in that four-dimensional sum. Thus a union smaller than \(7/32\) forces total normal span at most four. This is the contrapositive of the reconstruction's affine-union lemma. The reconstruction proves that same quantitative implication by the common-two-dimensional-normal-subspace argument and conditional independent evaluations.

Accordingly, the reconstruction changes local decompositions but does not replace the rank-versus-affine-union mechanism with another one. It does not merely skip a quantitative compatibility requirement: its Section 3 independently proves the rank requirement and its Section 4 proves the entire affine compatibility and union requirement. In particular, the common-plane argument and the conditioned independence are explicit mathematical arguments, not assumptions.

No disputed step or audit objection was supplied in the authorized bundle, and no unseen audit was read. Within the supplied candidate, contract, and brief, no disputed claim is used as an unproved premise or bypassed while being represented as reconstructed. The reconstruction does not purport to reconstruct the candidate's stronger general extension statement as a separately contracted output; that statement is an internal means to the shared rank implication. The only required outputs remain the two exact probability bounds.

**Mechanism verdict: agreement.** There is no changed claim, changed operative mechanism, additional dependency, or omitted required output requiring this reconstruction to be moved to a separate candidate cadence. The derivations of the two internal bottlenecks differ, and this record explicitly identifies and verifies both differences rather than treating equal conclusions as sufficient.

## Isolation and scope of this verdict

The reconstruction manifest declares exactly the fixed statement, theorem-only contract, and accepted brief as its mathematical inputs. Those identities match the versions supplied here. The author's additional provenance entries do not become premises: both submitted proofs are self-contained, and no provenance file was opened by this comparator. The comparator can check this recorded input boundary and all supplied mathematics; it makes no claim about unseen records or processes.

This is a same-family comparison record only. It neither marks the package verifier-backed nor records it as promoted. The root must still reconcile the independent leakage, hostile-audit, reconstruction, comparison, and checklist-supplement requirements against their exact immutable versions. No conclusion about resolution of the fixed hat-problem statement is certified by this auxiliary comparison.
