# Independent reconstruction — `FINAL-ASSEMBLY-001`, version 1

Status: **candidate**.

This is a complete argument reconstructed from the exact contracted definitions and the eight supplied theorem statements. Every derived mathematical assertion in this document has status **candidate**. The cited premises retain their supplied statuses. The reconstructing agent has not seen the candidate proof, any audit, or any search artifact, and this document gives no verdict on an unseen argument.

The exact input identities are recorded in `RECONSTRUCTION_INPUT_MANIFEST_v1.md`. The reconstruction is bound to `CLAIM_CONTRACT_v1.md` with SHA256 `a92b32f97f1c24fdbf37b7312387a216572647f782e93d76a4be300eca200aaf`, and to `PREAUDIT_RECONSTRUCTION_BRIEF_v1.md` with SHA256 `1fcf0fad55d5ba6ca0945b186bbb26c6658173f34d5ca4d0eeaa28372197c697`. The brief supplies no strategy hints.

## 1. The exact premises used

The only theorem premises are the eight exact statements in the supplied `PROMOTED_DEPENDENCIES_v1.md`, SHA256 `a24ba0b58c1ce539b3149f635d07289ad87c3ab11237d4884de722adae1d582d`:

| Identifier | Exact source version | Supplied status |
|---|---|---|
| `D-CATALOG` | `LOCAL_HIGH_CATALOGUE_v2`, `LHC-1` | promoted |
| `D-SEEDS` | `NINE_SEED_EXTENSION_v1`, `NINE-SEED-EXTENSION-001` | promoted |
| `D-COMP` | `COMPONENT_AVERAGING_v1`, `COMPONENT-AVERAGING-001` | independently audited |
| `D-ATTAIN` | `ATTAINMENT_v1`, `ATTAINMENT-001` | independently audited |
| `D-SHARP` | `P-SELECTED-ONE-001`, version 2 | independently audited |
| `D-NONSEP` | `P-SLE14-001`, version 1 | independently audited |
| `D-MATRIX` | `BALANCED_MATRIX_BOUND_v1` | promoted |
| `D-LOW` | `ALL_LOW_CONNECTED_v4`, `ALL-LOW-CONNECTED-001` | promoted |

No source proof or additional claim is used. The coordinate and symmetry implications needed to connect these premises are proved below.

## 2. Score-preserving changes of the full partition

Use exactly the contract's space \(V=\mathbb F_2^4\), token set \(\Omega_4\), score \(A_4\), and set \(\mathcal P_4\) of all partitions. For any \(\pi\in\mathcal P_4\), use its actual class labels as a set \(J\), with independent fair bits \(e=(e_c)_{c\in J}\), and write
\[
f_e(x)=\sum_{a\ne0}\sum_{b\in\mathbb F_2}e_{c_\pi(a,b)}L_{a,b}(x),
\qquad
T(e)=\sum_{a\ne0}\sum_{b\in\mathbb F_2}e_{c_\pi(a,b)}.
\]
These sums count tokens separately even when their classes agree. For every row,
\[
\sum_{a\ne0}\sum_{b\in\mathbb F_2}L_{a,b}(x)=15,
\qquad
\mathbb E T(e)=30\cdot\frac12=15.
\]
The first identity follows because the two complementary tokens at each of the fifteen nonzero frequencies contribute a sum of one. The second follows by linearity of expectation, requiring no independence between different tokens.

Let \(F\in GL(V)\), \(u\in V\), and \(\varepsilon\in\mathbb F_2\). Define a new partition \(\pi'\), using the same actual class labels, by
\[
c_{\pi'}(Fa,b)=c_\pi(a,b+a\cdot u+\varepsilon)
\qquad(a\ne0,\ b\in\mathbb F_2).
\]
The underlying map of tokens is a bijection, so each original class remains a nonempty class, with exactly the same independent fair-bit law. At every frequency it only transports the frequency and possibly swaps its endpoints. Consequently it preserves all separation inequalities.

For \(y=F^{\mathsf T}x+u\), substitution of the old constant token label \(d=b+a\cdot u+\varepsilon\) gives
\[
f'_e(x)=
\begin{cases}
f_e(y),&\varepsilon=0,\\
T(e)-f_e(y),&\varepsilon=1.
\end{cases}
\]
Indeed, the new affine expression is
\[
(Fa)\cdot x+b=a\cdot(F^{\mathsf T}x+u)+d+\varepsilon
\quad\text{in }\mathbb F_2,
\]
and adding one complements its integer binary value. The map \(x\mapsto y\) is a bijection of all sixteen rows. Thus, for \(\varepsilon=0\), the maxima agree separately for every class-bit assignment.

For \(\varepsilon=1\), put \(\bar e_c=1-e_c\) for every original class. Then
\[
f_{\bar e}(y)=15-f_e(y),
\qquad
\min_y f_e(y)=15-\max_y f_{\bar e}(y).
\]
The map \(e\mapsto\bar e\) is a measure-preserving bijection of the actual class-bit cube, including when a class contains many tokens or complementary tokens. Hence
\[
\mathbb E\min_y f_e(y)=15-A_4(\pi),
\]
and therefore
\[
A_4(\pi')=\mathbb E\bigl(T(e)-\min_y f_e(y)\bigr)
=15-(15-A_4(\pi))=A_4(\pi).
\]
We have proved the score identity for both values of \(\varepsilon\) on the full partition domain. Bijective renaming of classes also preserves the score, because it bijects their fair-bit cubes and leaves every token's assigned bit unchanged after this bijection.

## 3. Every permitted local catalogue mask has such a global lift

Write \(W=\mathbb F_2^3\) with the prescribed low-bit-first labels. Identify a seven-bit mask \(q\) with the function \(a\mapsto q_a\) on \(W\setminus\{0\}\). The mask space in `D-CATALOG` is
\[
\mathcal H=\ker K,
\qquad
K:\mathbb F_2^{W\setminus\{0\}}\longrightarrow W,
\qquad K(q)=\sum_{a\ne0}q_a a.
\]
The map \(K\) is surjective: a mask supported only at any one of the three coordinate basis vectors maps to that vector. Its kernel therefore has dimension \(7-3=4\).

For each \(t\in W\) and \(\varepsilon\in\mathbb F_2\), consider the mask
\[
q_a=a\cdot t+\varepsilon.
\]
It belongs to \(\ker K\). To see this coordinate by coordinate, \(\sum_{a\ne0}a_j=0\) in \(\mathbb F_2\), because four vectors have coordinate \(j\) equal to one. Also,
\[
\sum_{a\ne0}a_j a_k=0
\]
for every pair of coordinates: when \(j=k\) there are four contributing vectors, and when \(j\ne k\) there are two. Expanding \(q_a\) proves that every coordinate of \(K(q)\) vanishes.

The map \((t,\varepsilon)\mapsto(a\mapsto a\cdot t+\varepsilon)\) is injective. If its output is zero and \(t\ne0\), the kernel of the nonzero linear functional \(a\mapsto a\cdot t\) has dimension two and contains a nonzero vector; evaluation there forces \(\varepsilon=0\). The existence of a vector where that functional is one then contradicts the output being zero. If \(t=0\), evaluation at any nonzero vector forces \(\varepsilon=0\). Thus these affine masks form a four-dimensional subspace of \(\ker K\). Equality of dimensions gives the exact identity
\[
\mathcal H=\{(a\cdot t+\varepsilon)_{a\ne0}:t\in W,\ \varepsilon\in\mathbb F_2\}.
\]
In particular this identity concerns the actual constant-token swaps, not merely permutations of class names or frequencies.

Now fix any three-dimensional subspace \(P\le V\) and a linear isomorphism \(i:W\to P\). The induced local partition is
\[
c_\rho(a,b)=c_\pi(i(a),b),
\]
with absent classes removed and surviving classes unchanged. Its score is exactly the actual score on \(P\): every linear functional on \(P\) has the unique form
\[
i(a)\longmapsto a\cdot x\qquad(x\in W),
\]
and its surviving original classes receive exactly the same independent fair-bit distribution in both definitions.

Suppose a local catalogue equivalence takes this \(\rho\) to a literal seed \(\sigma\), up to bijective class renaming \(R\). It may be written
\[
c_\sigma(Ma,b)=R\bigl(c_\rho(a,b+q_a)\bigr)
\qquad(M\in GL(3,2),\ q\in\mathcal H).
\]
This direction of the equivalence is available even if its first presentation is reversed. Indeed, transformations of this form are invertible, their inverse swaps use the mask transported by \(M^{-1}\), and \(\mathcal H\) is preserved under any linear frequency transport, as follows by applying that invertible map to the defining sum \(\sum q_a a=0\). Compositions again have this form because masks add and \(\mathcal H\) is a linear subspace preserved by transport.

By the mask identity, choose \(t\) and \(\varepsilon\) with \(q_a=a\cdot t+\varepsilon\). Let \(j:W\to H_0\) be the prescribed embedding \(j(a)=(a,0)\), where \(H_0=\{v:v_4=0\}\). Extend the linear isomorphism \(i(a)\mapsto j(Ma)\) between the two hyperplanes to an invertible linear map \(F:V\to V\): extend a basis of each hyperplane by one vector outside it and map the resulting bases correspondingly.

The functional \(i(a)\mapsto a\cdot t\) on \(P\) extends to a linear functional on \(V\), by choosing its value on one complementary basis vector. The coordinate dot product on \(V\) represents every such functional, so there exists \(u\in V\) such that
\[
i(a)\cdot u=a\cdot t\qquad(a\in W).
\]
Apply Section 2 with these \(F,u,\varepsilon\). Its partition \(\pi'\) satisfies
\[
c_{\pi'}(j(Ma),b)=c_\pi(i(a),b+a\cdot t+\varepsilon)
=c_\rho(a,b+q_a).
\]
After extending \(R\) to a bijective renaming of all global classes, the induced partition on \(H_0\) is exactly the literal seed \(\sigma\). Such an extension exists: assign its prescribed distinct names to the surviving seed classes and fresh distinct names to all other classes. It does not impose new equalities on outside tokens or change any old equality. The constructed partition is all-separated whenever \(\pi\) is, and its original rank-four score equals \(A_4(\pi)\).

If the seed has \(r\) classes, the full transformed partition has between \(r\) and \(r+16\) classes, because sixteen tokens lie outside \(H_0\), and each additional nonempty class contains at least one of them. Thus this construction lies in the entire literal extension domain of `D-SEEDS`, with every required seed inequality retained. No compatibility of scores on different hyperplanes is assumed or needed.

## 4. Universal upper bound for connected all-separated partitions

Fix an arbitrary all-separated \(\pi\) whose undirected class graph is connected. Each hyperplane restriction is all-separated, since deleting absent classes neither merges distinct classes nor splits a surviving class. Consider all three-dimensional linear subspaces \(P\le V\).

If every actual restricted score is at most five, all hypotheses of `D-LOW` hold, with precisely the original global classes and precisely the induced local restrictions just described. In fact its spaces \(H_z=\{a:a\cdot z=0\}\) are exactly these hyperplanes: every nonzero \(z\) defines a nonzero linear functional, and every codimension-one subspace is the kernel of a nonzero functional, which is represented by the dot product with a unique nonzero \(z\). The score convention agrees with Section 3. Consequently `D-LOW` yields
\[
A_4(\pi)\le\frac{171}{16}.
\]

Otherwise choose one hyperplane \(P\) whose actual score is greater than five, and transport its restriction to \(W\) through any \(i:W\to P\), retaining constant labels. Apply `D-CATALOG` to this separated local partition. That theorem states that every separated partition with score greater than five belongs either to the sharp set or to the union of the nine displayed seed orbits. It also excludes all scores greater than \(81/16\), so no further high-score case is omitted.

If the local partition is sharp, its literal membership in \(\mathcal S_W\) follows from the exact sharp-catalogue identity in `D-CATALOG`. By the definition of transported catalogue, the actual restriction on \(P\) belongs to \(\mathcal S_P\). The full global equivalence relation given by \(\pi\) is all-separated and has this existential catalogue witness. `D-SHARP` therefore applies, whether this is its only such witness or one of several, and gives the same upper bound.

If the local partition belongs to one of the nine seed orbits, Section 3 constructs a full all-separated partition of equal original score whose restriction on \(H_0\) is exactly that literal seed. `D-SEEDS` covers every such extension, including arbitrary outside identifications and any sharpness pattern on other planes. It gives the same upper bound on the transformed partition and therefore on \(\pi\).

These cases exhaust all connected all-separated partitions. We have established their universal bound with no assumption concerning independence between local restrictions.

## 5. Every partition and exact attainment

Let \(\pi\) now be any all-separated partition, without a connectedness assumption or class-count restriction. By `D-COMP` there are finitely many all-separated connected partitions \(\pi_i\) of the same thirty tokens and nonnegative rational weights \(\lambda_i\), with
\[
\sum_i\lambda_i=1,
\qquad
A_4(\pi)=\sum_i\lambda_i A_4(\pi_i).
\]
Section 4 applies separately to each \(\pi_i\), irrespective of what their local restrictions are. Hence
\[
A_4(\pi)\le\sum_i\lambda_i\frac{171}{16}=\frac{171}{16}.
\]
This argument does not require `D-COMP` to preserve the absence of sharp restrictions, or to preserve any local score inequality. It uses its stated exact convex score identity only after the full connected separated domain has been bounded.

For any partition \(\pi\in\mathcal P_4\) which is not all-separated, at least one of the fifteen complementary pairs shares a class. Therefore the number \(s_\pi\) of separated complementary pairs satisfies \(s_\pi\le14\), and `D-NONSEP` yields the same bound. This includes every arrangement of loops, parallel edges and cross-frequency identifications, and in particular every class count not possible under all separation. The separated and nonseparated alternatives exhaust \(\mathcal P_4\). We conclude
\[
\forall\pi\in\mathcal P_4,\qquad A_4(\pi)\le\frac{171}{16}.
\]

For exact equality, take the partition \(\pi_*\) on classes \(0,\ldots,5\) whose ordered endpoint pairs, at the prescribed frequencies \(1,\ldots,15\), are
\[
\begin{aligned}
&(2,0),(2,1),(1,0),(3,5),(5,3),(3,5),(5,3),\\
&(3,4),(4,3),(3,4),(4,3),(5,4),(4,5),(5,4),(4,5).
\end{aligned}
\]
This is exactly the witness in `D-ATTAIN`, with its same frequency labels, pair orientations, thirty distinct tokens, and actual class-bit convention. That premise establishes both its membership in \(\mathcal P_4\) as a partition into six nonempty classes and the exact score
\[
A_4(\pi_*)=\frac{171}{16}.
\]
The set \(\mathcal P_4\) is finite and nonempty because it is the set of partitions of a fixed finite nonempty token set. Combining the universal upper bound with this member's exact score proves the contracted equality
\[
\max_{\pi\in\mathcal P_4}A_4(\pi)=\frac{171}{16}.
\]

## 6. The infinite-game conclusion on its full measurable domain

Construct a binary matrix \(M\) whose sixteen rows are labelled by all \(x\in V\), including zero, whose thirty columns are the distinct tokens \((a,b)\in\Omega_4\), and whose entries are
\[
M_{x,(a,b)}=L_{a,b}(x).
\]
Use arbitrary bijections from these row and column labels to the integer index sets required by `D-MATRIX`. Thus \(m=16\) is positive and even, and \(n=30\) is positive.

For every fixed nonzero \(a\), there exists \(v\in V\) with \(a\cdot v=1\), by taking a coordinate basis vector at a nonzero coordinate of \(a\). The involution \(x\mapsto x+v\) partitions the sixteen rows into eight pairs and swaps the binary values of \(L_{a,b}\) within each pair. Each column therefore sums to eight, which is \(m/2\).

The labelled columns are pairwise distinct as required. If \(L_{a,b}(x)=L_{a',b'}(x)\) for all rows, evaluation at \(x=0\) gives \(b=b'\). Equality at each coordinate basis row then gives every coordinate of \(a\) equal to the corresponding coordinate of \(a'\). Thus the two token labels are identical.

The column bijection gives a bijection between partitions \(\tau\) in `D-MATRIX` and \(\pi\in\mathcal P_4\). For each corresponding pair it bijects their actual classes and fair-bit assignments, and the row bijection includes all rows. Their defining sums, maxima, and expectations coincide term for term:
\[
A_M(\tau)=A_4(\pi).
\]
All hypotheses of `D-MATRIX` have now been checked, including the use of distinct balanced columns and arbitrary column partitions. Its \(V_2\) is the contract's same supremum over arbitrary measurable \(f,g:S\to\mathbb N\) on independent fair infinite sign sequences, with the same coordinate-choice order and success event. It explicitly includes completed-measure strategies and almost-everywhere versions. No restriction on chosen coordinates or finite-input approximation is introduced here. Applying that theorem and the exact maximum already obtained yields
\[
V_2\le\frac1{30}\max_{\pi\in\mathcal P_4}A_4(\pi)
=\frac1{30}\cdot\frac{171}{16}
=\frac{57}{160}.
\]
This proves all three exact contracted conclusions from the eight named supplied premises.

## 7. Dependency and scope accounting

The upper bound on connected all-separated partitions uses `D-CATALOG`, `D-SEEDS`, `D-SHARP`, and `D-LOW`, together with the elementary changes of coordinates and masks proved in Sections 2–3. The extension to all-separated partitions uses `D-COMP`; the extension to all partitions uses `D-NONSEP`. Exact attainment uses `D-ATTAIN`. The infinite-game bound uses `D-MATRIX` after verifying its matrix hypotheses. These are precisely the eight contracted direct premises. No derived statement here assumes the contracted conclusion or any equivalent unresolved global compatibility assertion.

The original none-sharp all-separated target is contained in the universal bound established in Section 5. The argument covers all original class-bit assignments, every row, arbitrary class counts, disconnected class graphs, singleton classes, parallel edges, arbitrary class sharing across hyperplanes, and every allowed endpoint orientation. Loops are included through the nonseparated case. No assertion of a later audit status or of different-family review is made for this reconstruction.
