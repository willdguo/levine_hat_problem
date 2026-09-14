# PREFIX_EXTENSION independent W2 deliverable v1

Status: **self-audited**, 2026-09-11. Immutable substantive proof-only deliverable. This is not a target proof, promotion, independent audit, or route closure. The exact input list is `SEARCH_INPUT_MANIFEST_W2_v1.md`; the early proof is `SEARCH_EARLY_PROOF_W2_v1.md`. No child agent, other-route material, source archive, web search, or executable mathematics was used. Cross-family review has not run.

## 1. New results and exact scope

This wave proves the following statements directly, without using an inherited mathematical assertion as a premise.

1. Against **any nonempty set of rank-four rows**, an incompatible collection of equations at outside frequencies has an incompatible subsystem of size at most **four**. Four is best possible even against the lifted minimizing set of a legal nonsharp seed of loss 1/2: every three equations can be compatible while all four are incompatible.
2. For every original seed excess layer, the exact least number of outside violations equals the transversal number of a hypergraph of incompatible subsystems of size at most four. This gives an exact quantitative extension certificate using four cumulative excess layers, with simultaneous compatibility proved rather than presumed.
3. For a concrete family of nonsharp three-class seeds, four outside frequencies forming an affine basis and carrying **any common ordered pair of distinct class identities** have exact minimum prefix loss `(11+n_w)/16` over every old/fresh choice of that common pair. Here `n_w` is explicitly 0, 1, or 2. In particular the entire family and all its descendants satisfy `A_4 <= 169/16 < 171/16`, with no descendant enumeration. Endpoint choices at the remaining four frequencies are unrestricted.
4. Selecting the next frequency adaptively using a maximum of complete child minima preserves both the bound and bijective canonical partition coverage, including every fresh class. The frequency choice must be a deterministic function of the partition state and complete expected-value calculations, not of a sampled class-bit assignment.

The construction in item 3 uses the same seed pattern as the allowed W1 input, but a different geometric family and certificate: four affinely independent outside labels, rather than its affine-plane plateau and fifth-pair argument. The fresh-endpoint minimum and exact dependence on the xor of the four labels are new here. The seed calculation is re-proved below. These statements do not cover arbitrary endpoint patterns or all nonsharp seeds. The global target remains unresolved.

## 2. Definitions, score, and monotonicity

Let `V=F_2^4`, let H be a three-dimensional frequency subspace, and choose `a` outside H. Every outside frequency is uniquely `a+h`, with h in H. Write a row as `(y,t)`, where y is its restriction to H and `t=x(a)`. Thus `x(a+h)=t+y(h)`, and all sixteen rows, including zero, occur.

At an assigned complementary pair f, let its distinct endpoint class identities be `u_f,v_f`. Retain their actual independent class coordinates and define

    I_f(e) = 1[e_(u_f) != e_(v_f)],
    r_f(e) = e_(u_f).

The pair is active when `I_f=1`; its desired equation is `x(f)=r_f`. Let the mismatch cost on assigned frequencies S be

    F_S(e,x) = sum_(f in S) I_f(e) 1[x(f) != r_f(e)],
    delta_S(e) = min_(x in V*) F_S(e,x),
    L(S) = E_e delta_S(e).

For one pair its score contribution is

    (e_u+e_v)/2 + (e_v-e_u)(-1)^x(f)/2.

The maximum of the signed sum is the number of active pairs minus twice the minimum number of mismatches. Each separated pair is active with probability 1/2. Linearity of expectation, without independence of pair activities, therefore gives

    A_S = 3|S|/4 - L(S),
    A_4 = 45/4 - L(full).

Consequently the target threshold is `L(full)>=9/16`.

For a legal extension, existing classes never split or merge. Adjoin independent bits only for classes genuinely born in that extension. At every enlarged bit assignment each row's mismatch cost can only increase; its minimum over the same sixteen rows can only increase. Averaging the old cost over additional irrelevant independent bits leaves its old expectation unchanged. Hence each prefix loss bounds every descendant loss below. This is why a verified prefix can discard its entire extension family.

## 3. A sharp four-equation inconsistency bound

**Lemma W2.1.** Let R be any nonempty subset of `V*`. Let T be any subset of the eight outside frequencies, with arbitrary fixed right sides `r_f`. If no row in R satisfies every equation `x(f)=r_f`, some subset of at most four of these equations already has no solution in R.

**Proof.** First suppose the complete equation system has a solution in the entire row space `V*`. Choose a basis B of its coefficient vectors. It has at most four members. For every other coefficient f, write f as a sum of basis coefficients. Evaluating at one solution of the complete system proves that its right side is the same sum of basis right sides. Therefore every solution of the basis equations solves the whole system. B has the same solution set as T and so avoids R.

Now suppose the complete system is inconsistent even in `V*`. Choose an inclusion-minimal inconsistent subsystem J. Every proper subset of its equations is consistent. Its coefficient vectors have no proper dependent subset: otherwise the right sides of that proper subset obey its dependence, because that subset is consistent, and one of its equations is implied by the others. Removing that redundant equation would leave an inconsistent system, contradicting minimality. The coefficient vectors of J are dependent, since a system on independent coefficients is solvable. They therefore form a minimal linear dependence and `|J|<=5` in a four-dimensional space. Every coefficient lies in `a+H`; projecting their dependence to `V/H` shows that `|J|` is even. Hence `|J|<=4`. J avoids the entire row space and therefore R. This proves the lemma in both cases. No claim of simultaneous compatibility is inferred from separate tests. ∎

The same proof also covers repeated equations if needed, but the intended frequency set has distinct labels. R need not be affine, convex, or a minimizing set. In particular it may be the lift `M x F_2` of any nonempty subset M of H*.

**Sharpness using a legal low-loss nonsharp seed.** Let p,q,r be a basis of H and let A,B,C be distinct class identities. Give p,q ordered endpoints `(A,B)`, and the other five seed frequencies ordered endpoints `(A,C)`. Section 6 proves that this seed has loss 1/2 and is nonsharp. At its actual old-bit assignment `(e_A,e_B,e_C)=(1,0,0)`, all seven seed equations demand one. Its minimizing set consists of all seven nonzero y, each of cost three; zero has cost seven.

At outside frequencies `a,a+p,a+q,a+r`, use the common ordered pair `(C,A)`. At this same old-bit assignment all four outside equations demand zero. Their unique common solution is `(y,t)=(0,0)`, which is outside the lifted minimizing set. Every three are compatible with that set, as witnessed by the following rows after deleting the indicated equation:

| Deleted equation | t | `(y(p),y(q),y(r))` |
|---|---:|---|
| a | 1 | (1,1,1) |
| a+p | 0 | (1,0,0) |
| a+q | 0 | (0,1,0) |
| a+r | 0 | (0,0,1) |

Every smaller subset is contained in a compatible three-element subset. Thus no universal exact compatibility summary based solely on subsets of size at most three can replace the four-equation test. This is a precise failure of that proposed bounded-subset compression, not a target refutation. All bits here are shared original class bits, not independently assigned equation signs.

## 4. Exact quantitative loss from bounded witnesses

Fix an arbitrary seed partition, with r original classes, and any legal assignment of k outside pairs, `0<=k<=8`. Fix all C current class bits e. Let

    F_e(y) = seed mismatch cost,
    m_e = min_y F_e(y),
    g_e(y) = F_e(y)-m_e,
    M_s(e) = {y : g_e(y)<=s},
    R_s(e) = M_s(e) x F_2.

Every `M_s` for `s>=0` is nonempty. Let `T_e` be the set of active assigned outside frequencies, with their actual demands `r_f(e)`.

For any nonempty row set R define a hypergraph `W(R,e)` on vertex set `T_e`. Its edges are exactly the subsets W with `1<=|W|<=4` for which **no common row in R** satisfies all equations of W. Let `tau(W(R,e))` be its transversal number: the least size of a set D of active frequencies meeting every edge. If there are no edges, define tau to be zero.

**Lemma W2.2, exact deletion identity.** For every such R,

    min_(x in R) sum_(f in T_e) 1[x(f)!=r_f(e)]
       = tau(W(R,e)).                                      (1)

**Proof.** For any row x in R, its violated-equation set D must meet every incompatible subsystem: otherwise x would solve that whole subsystem. Thus its violation count is at least tau. Conversely let D meet all witness edges. If the equations in `T_e\D` had no common solution in R, Lemma W2.1 would give an incompatible subsystem of at most four equations wholly outside D, contradicting the transversal condition. Hence some x in R solves all equations outside D and violates at most `|D|` equations. Minimizing D proves equality. ∎

This proves simultaneous compatibility after deletions. It does not replace that requirement by pairwise compatibility or by independent witnesses at different rows. In particular a matching/packing number cannot be substituted for the transversal number without a further theorem.

Write `tau_s(e)=tau(W(R_s(e),e))`. Let `f_e` be the increase of the exact seed minimum after adding the outside pairs. For any fixed y, one of the two t values violates at most half of the active outside equations. Choosing a seed minimizer gives `0<=f_e<=floor(k/2)<=4`. Equation (1) yields

    f_e = min_(0<=s<=4) [s + tau_s(e)].                    (2)

For one direction, the row attaining `tau_s` has seed excess at most s, so its total excess is at most `s+tau_s`, and `f_e<=s+tau_s`. For the reverse direction, choose a row attaining `f_e`, whose seed excess s cannot exceed `f_e<=4`. The definition of `tau_s` gives `s+tau_s<=f_e`. Both directions prove (2).

The term with s=4 can be replaced by the constant four: all such terms are at least four, while the actual minimum is at most four. Thus only cumulative layers `M_0,M_1,M_2,M_3` are needed for the value. Equivalently, for `j=1,2,3,4`,

    E_j(e): tau_s(e)>=j-s for every s=0,...,j-1,            (3)
    f_e = sum_(j=1,...,4) 1[E_j(e)].                       (4)

An entirely explicit bounded-witness test for one inequality `tau_s>=q` is:

    for every D subset of T_e with |D|<=q-1,
    there exists W subset of T_e\D, 1<=|W|<=4,
    having no common solution in R_s(e).                   (5)

Indeed (5) states precisely that no set of at most q-1 vertices meets all witness edges. For (3), q is at most four, so deletion sets of size at most three suffice. The individual witness always uses at most four equations, even though proving a higher loss can require many such witnesses after different deletions.

There are at most `binom(8,1)+binom(8,2)+binom(8,3)+binom(8,4)=162` possible witness subsets per layer and at most four relevant cumulative layers. This is a paper count, not an executed enumeration or a claim that this representation is faster than direct sixteen-row evaluation. The gain is a proved bounded-support certificate and the ability to certify a structured family symbolically; the number of original-bit assignments may remain large.

Let `D_seed=sum_(e_old in {0,1}^r) m_e`. The exact current-prefix numerator is

    D(P) = 2^(C-r) D_seed
           + sum_(e in {0,1}^C) sum_(j=1,...,4) 1[E_j(e)],
    L(P) = D(P)/2^C.                                      (6)

The lift factor preserves the unchanged old seed expectation after fresh class births. An exact whole-descendant certificate is therefore

    16 D(P) >= 9 * 2^C.                                   (7)

Every hypergraph, cumulative layer, event, and denominator is defined on the **same actual class-bit assignment**. The formula provides no license to multiply activity probabilities, separate old events from their endpoint bits, or assign independent local copies to a class.

## 5. A general affine-basis four-pair formula

Let `h_0,h_1,h_2,h_3` be four H labels whose differences `h_1+h_0,h_2+h_0,h_3+h_0` form a basis of H. Let

    w = h_0+h_1+h_2+h_3.

Then w is nonzero, being the sum of three independent differences. At each of the four frequencies `a+h_i`, assign the same ordered pair `(U,V)` of distinct class identities. U,V may be old, one old and one fresh, or two fresh identities. Their subsequent use is reuse of those same coordinates.

Fix all bits. If `e_U=e_V`, all four equations are inactive and the increment is zero. Otherwise all four demand the same r. After minimizing over t, their loss at y is

    p(y) = 0                       if y=0,
           1                       if y(w)=1,
           2                       if y!=0 and y(w)=0.     (8)

To prove (8), a nonzero y cannot be constant on an affine basis, since it would annihilate the three spanning differences. Its four evaluations consequently have weight one, two, or three. Their parity is `y(w)`, so odd weight gives a 1-versus-3 split, and even weight gives a 2-versus-2 split. Complementing all four requested t values does not change the smaller count. The zero y gives four equal requests, all met by one t.

For the arbitrary seed of Section 4 let `M=M_0`, and define old-bit events

    Z = {0 not in M},
    R_w = {g_e(0)>=2 and M intersects {y:y(w)=1} in the empty set}.

The exact increment, pointwise on the enlarged bit space, is

    f_e = 1[e_U!=e_V] (1[Z] + 1[R_w]).                    (9)

If active, `f_e=min_y(g_e(y)+p(y))` lies between zero and two. It is at least one precisely when zero is not a seed minimizer: every other row has positive outside cost. It is at least two precisely when the zero row's excess is at least two and every row with `p=1` has positive seed excess; rows with `p=2` need no additional restriction. These are exactly Z and `R_w`. This proves (9), including the near-minimum condition at zero needed for the second unit.

In particular

    L(P) = L(seed) + Pr(e_U!=e_V, Z) + Pr(e_U!=e_V, R_w). (10)

This is a symbolic, exact, arbitrary-seed four-pair certificate. It has only two event probabilities, but retains their full dependence on all original seed bits and on the chosen endpoint identities. A sufficient family-pruning condition is already `L(seed)+Pr(e_U!=e_V,Z)>=9/16`.

## 6. Exact nonsharp family and every old/fresh common pair

Choose independent p,q in H, put `K=span(p,q)`, and let z be the unique nonzero functional annihilating K. Use three distinct seed identities A,B,C, with `(A,B)` at p,q and `(A,C)` at each of the other five seed frequencies.

When `e_A=0`, every active seed equation demands zero, and y=0 attains minimum zero. When `e_A=1`, the possibilities are:

| `(e_B,e_C)` | Active seed set | Seed minimum | Minimizing y | `g_e(0)` |
|---|---|---:|---|---:|
| (0,0) | all seven | 3 | all nonzero y | 4 |
| (0,1) | p,q | 0 | `y(p)=y(q)=1` | 2 |
| (1,0) | the other five | 1 | z alone | 4 |
| (1,1) | empty | 0 | all y | 0 |

A nonzero rank-three functional takes value one at four of the seven frequencies. This proves the first row. The independent equations at p,q prove the second. For the five-frequency case, its number of ones is `4-y(p)-y(q)` for a nonzero y, and hence the mismatch cost is `1+y(p)+y(q)`; only z has both evaluations zero. The zero y has cost five. This proves the third and all the excess entries. The final row is immediate.

Consequently

    L(seed)=(3+1)/8=1/2,
    A_3(seed)=21/4-1/2=19/4 != 81/16.

It is therefore nonsharp by the fixed score criterion. No rank-three gap theorem or catalog computation is used.

Now add the four affine-basis outside frequencies from Section 5. The event Z is the union of three exact old-bit atoms:

    E_0 = {(e_A,e_B,e_C)=(1,0,0)},
    E_B = {(e_A,e_B,e_C)=(1,0,1)},
    E_C = {(e_A,e_B,e_C)=(1,1,0)}.

Each atom has probability 1/8. The correction event `R_w` is

    (E_B if w=p+q, otherwise empty)
       union (E_C if w in K\{0}, otherwise empty).        (11)

For `E_0`, the minimizing set contains all nonzero y and thus some y with `y(w)=1`, so this atom gives no correction. For `E_B`, the two minimizing y have `y(p)=y(q)=1`; both annihilate a nonzero w exactly when `w=p+q`. To see this directly, any w outside K distinguishes those two y, and w=p or q evaluates to one at both. For `E_C`, the sole minimizer z annihilates w exactly when w lies in K. The required condition `g_e(0)>=2` holds at each of the three atoms. This proves (11).

Define

    n_w = 0 if w not in K,
          1 if w=p or w=q,
          2 if w=p+q.

The following table gives the exact prefix loss for **all** legal choices of the common endpoint pair. Both orientations have the same value because only common-pair activity enters (9).

| Common endpoint identities | Exact L(P) |
|---|---:|
| A and B | `3/4 + 1[w=p+q]/8` |
| A and C | `3/4 + 1[w in K]/8` |
| B and C | `3/4 + n_w/8` |
| Any one old identity and one fresh identity | `(11+n_w)/16` |
| Two distinct fresh identities | `(11+n_w)/16` |

For old A,B, activity holds at `E_0,E_B` and fails at `E_C`. For A,C, it holds at `E_0,E_C`. For B,C, it holds at `E_B,E_C`. These observations give the first three rows directly from (9). With exactly one fresh bit, its chance of differing from any fixed old endpoint bit is exactly 1/2 **conditional on every old-bit assignment**. With two fresh bits, their probability of differing is likewise 1/2 independently of the seed bits. Thus the last two rows have increment `(3+n_w)/16`. Only the fresh coordinates were marginalized; no old-bit event was factored incorrectly.

At this seed there are six ordered distinct old-old choices, six one-fresh choices, and one two-fresh choice. These are exactly all thirteen canonical choices for a separated common pair. The table proves

    min_(all legal common-pair choices) L(P)
        = (11+n_w)/16 >= 11/16.                          (12)

For `n_w=0`, the old-old losses are at least 12/16, while a fresh choice gives 11/16. For `n_w=1`, every value is at least 12/16 and a fresh choice attains it. For `n_w=2`, every old-old value is at least 14/16 while a fresh choice attains 13/16. This also checks the exact minimum in each case.

**Whole-family consequence.** Every full partition containing this seed and these four affine-basis outside pairs with a common ordered endpoint pair satisfies

    L(full)>=11/16,
    A_4<=45/4-11/16=169/16<171/16.                       (13)

All class identifications at the other four outside frequencies are unrestricted, including births, sharing, parallel edges, disconnected components, and singleton classes. Nothing is enumerated below the four-pair prefix. The family restriction is precisely the repeated ordered pair at the stated four frequencies; (13) is not a claim about arbitrary four-pair endpoint patterns.

The family intersects the genuine none-sharp target domain. For example choose the common pair `(A,C)` and complete all remaining outside frequencies with `(A,C)`. In every rank-three restriction, the number s of special frequencies p,q is 0, 1, or 2. For s=0 its only positive-loss local bit case is A=1,C=0, giving loss three and expectation 3/4. For s=1 the positive-loss cases on A,B,C have losses three (all seven active) and two (the six-frequency complement active); a nonzero functional annihilating the special frequency attains four ones in the complement, proving the latter minimum. Its expectation is 5/8. For s=2 the seed calculation gives 1/2. None is the sharp loss `21/4-81/16=3/16`. If B is absent it is deleted locally, or equivalently its two global lifts cancel in the normalized average. Thus all fifteen restrictions of this explicit completion are nonsharp, with no false independence between them.

## 7. Adaptive complete lookahead and canonical coverage

The following result concerns pair-complete partition states. It requires neither a fixed outside-frequency scan nor a symmetry quotient.

At a state P with C born classes, a legal assignment at any unassigned frequency b has exactly the following possibilities:

- `C(C-1)` ordered distinct old-old endpoint choices;
- C old-then-fresh choices and C fresh-then-old choices;
- one fresh-then-another-fresh choice.

New classes receive consecutive labels at their first token, scanning `(b,0)` before `(b,1)`. They remain distinct forever and may receive any future token. This list omits only the forbidden equal endpoint identities.

Set `B_0(P)=L(P)`. At a full state use its exact loss for every remaining lookahead depth. For a nonfull state define

    B_(h+1)(P)
       = max_(unassigned b) min_(Q in all legal children at b) B_h(Q). (14)

Every minimum is taken **after** computing the child's expectation on its actual old/new class-bit space. No average over children or minimization independently at each old-bit atom replaces it.

**Validity.** Inductively suppose `B_h(Q)` is a lower bound for the full loss of every descendant of Q. Fix any full extension Pi of P. For every proposed next frequency b, Pi induces one legal child `Q_b`. Therefore

    min_(Q at b) B_h(Q) <= B_h(Q_b) <= L(Pi).

This holds for every b, so their maximum also bounds `L(Pi)` below. Base case h=0 is prefix monotonicity. The same induction shows `B_h(P)>=L(P)`, since each child loss is at least its parent's loss. This proves the whole-child lookahead rule.

Select the next frequency to maximize (14), breaking ties by a fixed total order on the original frequency labels. More generally any deterministic frequency policy depending only on the current labelled partition state and its complete calculated tables is allowed.

**Bijective coverage.** Given a final partition Pi extending the seed, simulate the policy from the seed. Classes meeting the seed receive its canonical class labels. When the policy selects b, each endpoint either belongs to a class already encountered, in which case its existing label is forced, or belongs to a class never encountered, in which case it receives the next fresh label. If both endpoints are new, separation makes them two different new classes. This determines one legal child. Repeating produces a path to Pi, proving existence even though the token visitation order depends on previous endpoint choices.

For uniqueness, two paths representing the same Pi have the same seed state. At their first purported divergence, their states agree, so the deterministic policy chooses the same b. The equivalence relation of Pi forces the same old/fresh endpoint choice at that b, contradicting divergence. Conversely every completed path defines a separated partition retaining all seed equivalences and inequivalences; two paths cannot become equal through later mergers, since mergers of born classes are prohibited. Thus the coverage is bijective.

This policy is chosen using the entire exact expected-value table, before and independently of any random realization of class bits. A purported policy choosing a different endpoint branch for different bit atoms is not this canonical extension tree.

On a tree restricted to none-sharp full descendants, a state with a permanently completed sharp hyperplane may be removed. Its emptiness for that domain is permanent because existing classes never merge or split. A minimum over no feasible child is interpreted as +infinity only as an empty-domain convention. Any retained terminal uses its exact prefix loss or the maximum of it and another proved descendant bound if lookahead monotonicity is claimed. No source theorem is needed to exclude a sharp state from the none-sharp domain.

The adaptive result does not by itself certify the target. It is useful here because Lemmas W2.1–W2.2 and the affine-basis construction supply substantive exact child or family certificates to insert into such a tree.

## 8. Remaining global gap and self-audit

The bounded-witness theorem closes a local logical gap: four equations suffice to witness incompatibility against any row set, and three do not. The deletion/transversal identity closes the associated quantitative compatibility gap on every specified original-bit slice. The affine-basis construction gives an actual whole-descendant pruning family with threshold margin 1/8. Adaptive canonical coverage is complete as a procedure.

What is **not** proved is that every none-sharp separated partition is forced into this affine-basis repeated-endpoint family, or that all remaining prefixes have enough expected witness/deletion events to reach 9/16. General prefixes can have different endpoint pairs at every outside frequency, and their witness events share arbitrary old class coordinates. The formulas give no uniform positive lower bound for those event probabilities. Nor is any bounded lookahead depth proved to suffice for all nonsharp seeds. Supplying one of these missing global assertions, with complete seed and endpoint coverage, remains necessary to resolve the target.

Self-audit record:

- All sixteen rows, including zero, occur in every general minimization; the seed lift retains both t values.
- The four-equation proof covers both globally consistent systems avoiding the row set and globally inconsistent systems; the latter's even-circuit argument is essential.
- Sharpness is exhibited inside a legal nonsharp seed with loss below the target threshold, not an arbitrary invented row set.
- The transversal identity proves joint compatibility after each allowed deletion and never infers it from pairwise compatibility.
- Cumulative excess layers and the four-unit cap are derived directly from the original seed and the two t values; no discarded layer is later reconstructed by assumption.
- Every expectation uses actual shared class bits. Fresh bits are marginalized only conditional on all old coordinates, with exact factors and denominators.
- The four-pair family quantifies over all thirteen common-endpoint patterns, but is explicitly not all arbitrary four-pair patterns.
- An explicit all-none-sharp completion establishes that this family has genuine target-domain members.
- The adaptive proof includes two new classes in a pair and permits their future reuse; it relies on no frequency orbit or class-merging quotient.
- The claimed new prefix margin is `11/16-9/16=1/8`, giving the stated `169/16` upper bound after subtracting from `45/4`.
- No mathematical executable run, source gap theorem, target resolution, independent audit, route closure, or promotion is claimed. Cross-family review has not run.
