# PREFIX_EXTENSION preparatory kill deliverable v1

Status: **self-audited**. Saved 2026-09-11 as an immutable substantive deliverable. This is a preparatory proof-only result, not a target proof, route closure, independent-wave credit, promotion, or cross-family audit. Inputs are exactly those recorded in `KILL_INPUT_MANIFEST_v1.md`; `KILL_EARLY_DERIVATION_v1.md` records the early derivation. No mathematical executable computation, web, other live-route material, source code, or child agent was used.

## 1. Exact contract and conclusions

Fix any labelled all-separated partition rho of the fourteen tokens of one rank-three hyperplane H, with r surviving classes. The extension universe consists of every all-separated partition of all thirty labelled rank-four tokens whose restriction to H is exactly rho. Classes meeting H may grow but may neither split nor merge. New classes are unrestricted.

The following claims are proved here directly from S-0001:

1. A prefix's expected minimum decoding loss, computed only on fully assigned complementary pairs and with the original independent class bits, is a monotone lower bound for every extension's expected decoding loss.
2. For every full all-separated partition, `A_4 = 45/4 - E(delta)`. Consequently the desired upper bound is equivalent to `E(delta) >= 9/16`.
3. Restricted-growth token assignment, allowing one new class at every scanned token and forbidding the already assigned mate's class, covers every extension exactly once. Pairwise branching has an explicit exact recurrence.
4. These facts yield a universally valid finite branch-and-bound certificate format. They do not imply that the certificate is small or that every none-sharp leaf passes its loss test.

A concrete hand calculation gives T0 loss one on exactly three of its sixteen original class-bit assignments. Counterexamples below kill later merging of existing classes, independent-pair-bit substitution, global bit-complement quotienting, and exact componentwise loss additivity. The obstruction is quantitative and mathematical: even one simple subtree has hundreds of millions of leaves for every seed class count, while the initial loss bound falls short of the required threshold. A decisive next test is specified in Section 8.

## 2. Score normalization and prefix loss theorem

Let S be any set of fully assigned nonzero frequencies. For a in S write u_a=c(a,0), v_a=c(a,1), with u_a != v_a. All class variables e_c are independent fair bits, one variable per existing class, including classes whose currently assigned tokens do not complete any pair. Put

    chi_a(x) = (-1)^(a dot x),
    d_a(e) = e_(v_a) - e_(u_a),
    M_S(e) = sum_(a in S) 1[e_(u_a) != e_(v_a)],
    delta_S(e) = min_(x in F_2^4)
                   sum_(a in S) 1[e_(u_a) != e_(v_a)]
                                 1[a dot x != e_(u_a)].

All sixteen x, including zero, are retained. When S lies in H, this minimum equals the rank-three minimum because restriction of x to H ranges over every linear functional on H; each appears twice.

For each pair, the definition of L gives

    e_u L_(a,0)(x) + e_v L_(a,1)(x)
      = (e_u+e_v)/2 + (e_v-e_u) chi_a(x)/2.

For each active pair, chi_a(x) has its desired sign exactly when a dot x=e_u. Thus

    max_x sum_(a in S) d_a chi_a(x) = M_S(e) - 2 delta_S(e).

Let A_S be the expected maximum using only the tokens of S. Since u_a != v_a, each pair is active with probability 1/2, even when different pairs share endpoints. Linearity of expectation, requiring no independence between pairs, gives

    A_S = |S|/2 + E(M_S)/2 - E(delta_S)
        = 3|S|/4 - E(delta_S).

In particular,

    A_4 = 45/4 - E(delta_full),
    A_4 <= 171/16  iff  E(delta_full) >= 9/16.

The constant for a partial score is 3|S|/4, whereas the full upper bound certified from that prefix is `45/4 - E(delta_S)`. Confusing these constants is invalid.

**Monotone prefix lemma.** Let P be a prefix partition of assigned tokens and Q any legal extension of P, with no merges or splits of existing classes. If S(P) and S(Q) are their fully assigned frequency sets, then

    L(P) := E(delta_(S(P))) <= E(delta_(S(Q))) =: L(Q).

Proof. Embed the old class-bit space in the larger product space by retaining exactly the old coordinates and adjoining one independent bit for each new class. For every fixed enlarged assignment e and every row x, the mismatch cost on S(Q) is at least the cost on S(P). Taking the minimum over the same sixteen rows preserves the inequality. Averaging preserves it. The old delta does not depend on any new bit, so its average on the enlarged space equals its original average. This proves the assertion without conditioning old bits, inventing independent plane bits, or assuming independent edges.

If P has C classes, an exact integer certificate is

    D(P) = sum_(e in {0,1}^C) delta_(S(P))(e),
    L(P) = D(P)/2^C.

The target pruning test is `16 D(P) >= 9 * 2^C`. A fresh class birth with no newly completed pair doubles D and doubles its denominator; L is unchanged. Dropping unused class coordinates is valid only because every surviving assignment has exactly the same number of lifts. This handles singleton prefix classes and any difference between local and global surviving class counts.

## 3. Smallest and complete prefixes; literal T0 hand check

The empty completed-pair set has loss zero. One completed pair also has loss zero for every bit assignment, because its one parity equation can always be satisfied. More generally, any linearly independent set of completed frequencies has zero loss for every assignment. Singly assigned endpoints contribute no loss term: their partners' class identities are not yet fixed.

For the required fourteen-token seed prefix,

    L(seed) = 21/4 - A_3(rho).

Thus a sharp seed has loss 3/16. A nonsharp seed has loss at least 7/32 **using the admitted external rank-three gap theorem**, which states A_3<=161/32 for nonsharp separated partitions. This gap theorem is not newly proved here. The latter lower bound still lacks 11/32 to reach 9/16. At a complete prefix the formula is exact, so there is no relaxation gap in the leaf loss test.

For a fully explicit sanity test, use only the supplied literal T0:

    a:             1   2   3   4   5   6   7
    (u_a,v_a):    01  01  23  02  12  13  03.

Let m=e_0+2e_1+4e_2+8e_3. In the table, x is the integer x_1+2x_2+4x_3, using the same low-bit-first frequency convention. Each listed x attains the displayed loss by direct substitution:

| m | delta | attaining x |
|---|---:|---:|
| 0 | 0 | 0 |
| 1 | 0 | 7 |
| 2 | 0 | 4 |
| 3 | 0 | 4 |
| 4 | 0 | 2 |
| 5 | 1 | 7 |
| 6 | 1 | 2 |
| 7 | 0 | 2 |
| 8 | 0 | 0 |
| 9 | 0 | 7 |
| 10 | 1 | 0 |
| 11 | 0 | 4 |
| 12 | 0 | 0 |
| 13 | 0 | 7 |
| 14 | 0 | 0 |
| 15 | 0 | 0 |

For m=5 the active frequency triangle {1,2,3} has demands (1,1,1); for m=6 it has demands (0,0,1). In both cases the demands have odd xor while 1+2+3=0, so at least one violation is unavoidable. For m=10 use the active triangle {2,5,7}, with demands (0,1,0), again odd xor. These certify the three lower bounds; nonnegativity certifies all the zero lower bounds. Hence `E(delta)=3/16` and `A_3=81/16`, independently checking the score normalization against the supplied literal seed.

This same table refutes a tempting bit symmetry: masks 6 and 9 are global bit complements, but their losses are respectively 1 and 0. Therefore one cannot halve the bit table by assuming delta(e)=delta(1-e). A genuine row-translation symmetry needs its own proof; complementing all demands is not generally a linear row action.

T0 is a sharp seed. All its full extensions are already covered by admitted SRC-SELECTED. Its large raw extension count below is an algorithm sanity check, not a claim that those extensions require a new target proof.

## 4. Complete canonical extension coverage

Choose once and for all a token scan: first the fourteen seed tokens, then the sixteen other tokens, with each new frequency's (a,0) immediately followed by (a,1). Canonicalize seed classes in order of first appearance, using labels 0,...,r-1. After this initial scan, at a token with k classes already born, allow exactly:

- each existing label 0,...,k-1, except the mate's label if that mate is already assigned;
- the single fresh label k.

The fresh label denotes a new block with a new independent bit. It is never a special placeholder eligible for later merging. Future tokens may join it exactly as they may join any other existing block.

**Coverage proof.** Given a full extension pi, its classes meeting the seed intersect it in exactly the r original seed blocks. Give them the seed labels. Label every class not meeting the seed when its first token occurs in the fixed scan. At every token the resulting label is either a previously born class or exactly the next fresh label. Complementary separation excludes only the already assigned mate's label. Thus pi follows a legal path. Conversely every legal path defines one partition, preserves every seed equivalence and inequivalence, and separates every complementary pair. Finally two legal paths that differ at their first different token impose different equivalence relations on scanned tokens, so their resulting partitions differ. Hence coverage is bijective.

No future merge is needed for completeness: if two already scanned tokens lie in the same final class, the later token must join the earlier token's class when scanned. A branch with them separate can never represent that final partition. Allowing later merges would violate the prefix lemma and duplicate the representation.

This construction includes arbitrary endpoint sharing, parallel edges, disconnected class graphs, singleton classes and every possible global class count from r through r+16. It uses no row or frequency symmetry reduction.

For one remaining complementary pair at k existing classes, the complete branch list is:

- k(k-1) ordered choices using two distinct old classes;
- k choices old then fresh, and k choices fresh then old;
- one choice fresh then another fresh, with consecutive new labels.

The forbidden fresh-then-the-same-fresh choice would merge complementary tokens. Excluding a second fresh class, or forcing a fresh endpoint to remain a singleton, would lose legal partitions.

## 5. Raw count obstruction, with no enumeration run

Let F_m(k) count all canonical extensions through m further complementary pairs. The bijection above proves

    F_0(k)=1,
    F_m(k)=k(k-1)F_(m-1)(k)
             +2kF_(m-1)(k+1)
             +F_(m-1)(k+2).

There are eight new pairs, so the exact unpruned leaf count is F_8(r). This count depends on r, not the detailed seed pattern. A simple universal upper bound is

    F_8(r) <= product_(j=0,...,7) [(r+2j)^2+(r+2j)+1].

The following lower bounds count explicit subtrees, not samples or conjectured estimates:

- For every r>=2, force all four endpoints of the first two new pairs to be fresh, then use only the resulting r+4 existing classes for the last six pairs. This gives `[(r+4)(r+3)]^6 >= 30^6 = 729,000,000` leaves.
- For the literal T0, r=4, the same subtree has `56^6 = 30,840,979,456` leaves.
- At r=14, even the subtree that births no classes has `182^8 > 10^18` leaves.

These figures are elementary hand-derived bounds; no recurrence or enumeration was executed. Exact bit-table evaluation at a full leaf may use as many as 2^(r+16), hence 2^30, assignments, with sixteen row costs each. The raw scheme is therefore not itself a reasonable proposed universal computation.

For completeness across all seeds of a fixed H, the separated seed count is exactly

    sum_(j=0,...,7) (-1)^j binom(7,j) B_(14-j),

by inclusion-exclusion on the seven forbidden complementary identifications; B_n is the number of set partitions of n labelled objects. A fixed-seed certificate alone covers only its stated extension universe. No unsupplied outside-template seed has been asserted sharp, nonsharp, or representative here.

## 6. Hostile tests of invalid alternatives

**Existing-class merging can decrease the normalized loss.** Use three distinct frequencies a,b,c=a+b and endpoint classes

    a:(A,B),  b:(B,C),  c:(D,A).

They are all separated. A three-equation inconsistency requires every edge active. This forces C=A and D=B at the bit level. Of the sixteen original class-bit assignments, exactly `(e_A,e_B,e_C,e_D)=(1,0,1,0)` has inconsistent odd-xor demands. All other assignments have zero loss because either the three demands are consistent or at most two independent equations remain. Thus E(delta)=1/16. Now merge the two existing classes C and D. The class graph becomes a triangle, and three binary class bits cannot make every edge of a triangle active. Every assignment consequently has loss zero. Complementary tokens remain separated as classes. This is an explicit decrease from 1/16 to 0. The fixed-seed extension rule correctly prohibits this merger.

**Pair activities are not independent.** With classes `(A,B),(B,C),(C,A)` on that frequency triangle, simultaneous activity has probability zero, whereas three unrelated endpoint pairs would have simultaneous activity probability 1/8. Shared class identities therefore cannot be replaced by fresh pair bits.

**Disconnected class graphs do not make exact loss additive.** Put each of a,b,a+b in a disjoint two-class component. For the assignment making all three active with demand 1, every individual component has minimum loss zero, while the union has minimum loss one. A single row x must serve all components. The inequality `delta_union >= sum(delta_component)` is valid for disjoint frequency sets; equality is not. Averaging it remains valid without inventing separate maximizing rows as if they were globally compatible.

**Local surviving class counts require renormalization.** If only h of C current classes meet a chosen completed restriction, its exact local average is its h-bit sum divided by 2^h. The C-bit sum is larger by the factor 2^(C-h), so the same normalized value results. Additional classes appearing elsewhere neither split surviving classes nor create independent copies of their bits. Summing unnormalized local numerators, or dividing by a class count from a previous prefix, is invalid.

**Averaging branches is not a universal extension bound.** A final partition chooses one branch, not a random branch. A bound to hold for every child must use a minimum over child lower bounds, or verify all children, unless an independent theorem justifies some different operation.

## 7. Valid additional pruning and a verifiable certificate format

The following are proved safe; no speedup or success rate is claimed.

1. **Loss threshold:** prune P if `16 D(P) >= 9*2^C`. Every descendant then obeys the target upper bound by Section 2.
2. **Completed sharp restriction:** once all fourteen tokens of some hyperplane are assigned, its induced partition is permanent. If it belongs to the exact sharp catalog, no descendant lies in the none-sharp target domain; equivalently SRC-SELECTED proves its bound under the admitted source dependency. A partial collection of fewer than seven frequencies is not a rank-three restriction and cannot be used for this test.
3. **Exact lookahead:** set B_0(P)=L(P), and B_(h+1)(P)=min_Q B_h(Q), with Q ranging over the complete legal child list. At terminal states retain their exact value or an already valid pruning bound. Induction gives a valid bound for every descendant and B_h(P)>=L(P). The minimum must be outside each child's original-bit expectation; an average over children is not valid. Exhaustive lookahead may itself be expensive.
4. **Parity witnesses for cheap loss lower bounds:** for a fixed e, any completed frequency set T with xor_(a in T) a=0, every member active, and xor_(a in T) e_(u_a)=1 forces at least one mismatch. More generally, assign nonnegative rational weights w_T to such violated sets with `sum_(T containing a) w_T <= 1` for every frequency a. Every row's mismatch count is at least sum_T w_T, so `delta_S(e) >= sum_T w_T`. This follows by summing the forced-mismatch inequalities and applying the frequency-capacity constraint. Use exact bit probabilities with original class bits. Disjoint violated sets are the integral special case. These witnesses can replace expensive exact minimization with a certified lower bound, but cannot exceed the exact prefix loss on the same prefix.

A finite certificate may be a tree (or a shared acyclic graph with exactly identified states). Every node records its fixed prefix, C, and completed-pair set. It is either a loss terminal with its exact table or proved rational lower-bound witnesses, a completed-sharp terminal with exact catalog membership data, or an internal node containing every legal child exactly once. For exact-table verification, each bit assignment's claimed minimum may be checked by all sixteen row costs, with an attaining row and lower-bound witnesses as alternatives where sufficient. The verifier must check the integer threshold with the correct denominator.

At a full leaf the score is exact. A leaf below 9/16 cannot be discarded: it must either be excluded by an actual sharp restriction or be retained for checking all fifteen nonsharp conditions. If it meets all target hypotheses, the fully specified partition and exact score would be a target counterexample. Conversely a certificate whose every leaf is validly pruned proves the bound for the stated seed extension universe. Every inference in this format has its correct inequality direction and retains the original global class identities.

## 8. Exact obstruction and decisive next test

The proved prefix lemma and complete branching remove logical ambiguity, but do not supply the required 9/16 lower bound on all none-sharp completions. The only generally available initial nonsharp guarantee is 7/32 from the admitted external gap theorem. Even the smallest seed class count has a rigorously counted 729-million-leaf raw subtree. The literal T0 is already eliminated wholesale by the admitted sharp-restriction case, so its hand check cannot be credited as new target coverage.

The decisive next test is a proof-level strengthening with an explicit immutable claim contract: for an arbitrary fixed nonsharp seed, derive a universally valid lower bound on the additional expected loss forced by the eight outside frequencies under the requirement that every eventually completed hyperplane is nonsharp. It must use the original bits and quantify over every legal canonical child. One particularly concrete bounded version is to derive and adversarially check the exact two-pair lookahead bound B_2(P), coupled with permanent completed-sharp exclusions, and determine whether it has a uniform positive increment over L(P) in a stated class of prefixes. If no such increment exists, give a fully specified legal prefix and hand-verifiable witnesses showing the obstruction; do not assume average-child growth.

Only after such proved pruning justifies the scale should a separate authorized exact search be designed, with the full canonical coverage and certificate checker specified in Section 7. A fixed-size sample, guessed seed, heuristic pruning rule, or computation lacking leaf coverage cannot resolve the target.

## 9. Self-audit record

- All sixteen rows and all thirty tokens are included in the completed score identity.
- The separation assumption is used exactly for activity probability 1/2; no cross-frequency inequality is imposed.
- Original class bits are retained, and birth marginalization is proved explicitly.
- Existing-class merges are prohibited and their danger is demonstrated by an exact counterexample.
- Singleton, disconnected, parallel-edge and endpoint-sharing cases are covered structurally and adversarially tested.
- Canonical coverage is bijective, with two fresh classes per new pair allowed and no unproved symmetry quotient.
- T0 arithmetic is supported by an explicit attaining-row table and odd-xor lower-bound witnesses; no numerical execution occurred.
- Raw counts are exact recurrence/formulas or counts of specified subtrees, not empirical evidence.
- The rank-three nonsharp gap and SRC-SELECTED are identified as admitted external/source dependencies wherever used.
- No target resolution, independent audit, route closure or independent-wave credit is claimed. Cross-family review has not run.
