# MANY_CLASSES adversarial deliverable v1

Status of all newly asserted mathematical results: **self-audited**. Proof-only; no mathematical execution, child agents, public web, or other live route contents. No independent credit or route closure is claimed.

## Input contract

Inputs are the five files and hashes recorded in `KILL_INPUT_MANIFEST_v1.md`, the personally created preliminary kill artifacts, and `ADVERSARIAL_CONTINUATION_v1.md` with SHA-256 `2b896353474ef199d068071d3010f8391f730a81f04bab65322fe33fe23f34b5`. The early continuation reasoning is recorded in the personally created `ADVERSARIAL_EARLY_ARGUMENT_v1.md`. A procedural root message authorized this continuation and stated that a constructive worker was active; no mathematical content from that worker was supplied or read.

## Exact verdict

The C>=10 sufficient theorem and S-0001 remain unresolved. No counterexample to either theorem has been found here.

There is, however, an explicit all-separated none-sharp partition with C=10 and exact score 5341/512. Splitting one of its classes gives an all-separated none-sharp C=11 partition with score 5301/512. The score decreases by exactly 5/64. Thus universal score increase under splitting, or universal score decrease under permissible merging, is false even with both objects in the proposed high-class regime.

This complements the preliminary kill's all-separated none-sharp C=2 to C=3 score increase under splitting. Neither blanket direction is available over the full target class. The high-class split here does not refute an existential score-increasing merge theorem: its reverse is itself a helpful merge.

The C=10 value lies 131/512 below 171/16. It is a verified high-class construction, not a near-threshold violation and not evidence against S-0001.

## Explicit C=10 and C=11 partitions

Choose coordinates a=(v,t) in F_2^3 x F_2 and set q=(0,1). The fourteen frequencies other than 0,q occur in pairs (v,0),(v,1), indexed by the seven nonzero v. The ten classes of pi10 are

    U = {((v,t),0): v!=0, t in F_2};
    B_v = {((v,0),1), ((v,1),1)} for each v!=0;
    Q_0 = {(q,0)};
    Q_1 = {(q,1)}.

Fix a nonzero v*=a in F_2^3. The eleven classes of pi11 replace U by

    P = {((a,0),0), ((a,1),0)};
    R = {((v,t),0): v!=0,a, t in F_2},

and retain every B_v,Q_0,Q_1. Both are literal partitions of all thirty tokens; each displayed class is nonempty. At every frequency the two endpoints belong to distinct classes, so both are all-separated.

## Every induced hyperplane is nonsharp

The largest sharp catalog template has six classes. Only T4 has six; T4 has no repeated unordered endpoint pair. The other four templates have four or five classes. Every allowed frequency permutation, endpoint swap, and class-name change preserves class count and unordered endpoint-pair multiplicities.

Let H be any rank-three hyperplane in F_2^4.

* If q is not in H, projection onto F_2^4/<q> is an isomorphism on H. Exactly one frequency from each pair (v,0),(v,1) lies in H, and q does not. Thus pi10|H has eight nonempty classes, and pi11|H has nine. Both exceed six.
* If q is in H, H/<q> is a two-dimensional subspace with three nonzero quotient frequencies. For pi10|H, the classes are U, the three corresponding B_v, and Q_0,Q_1: six classes, with each of the three U--B_v edges repeated twice. Hence the restriction cannot be T4 and cannot match a template with fewer classes.
* In the preceding case, pi11|H has seven classes if a is in H/<q>, since both P and R survive. If a is not in H/<q>, it has the same six-class repeated-edge pattern as pi10|H. Both are nonsharp.

These cases cover all fifteen hyperplanes. They use the literal catalog invariant, not an assumption that local scores are independent.

## Doubling lemma used for the exact scores

Let rho be any all-separated rank-three partition. Replace each token (v,b) by the two tokens ((v,0),b),((v,1),b) in the same inherited class, and adjoin the singleton classes Q_0,Q_1. Denote the resulting rank-four partition by D(rho).

For fixed inherited class bits let M be the rank-three maximum, and let N be the number of selected rank-three tokens. At rows (y,0) the inherited rank-four score is twice the rank-three row score. At rows (y,1), each doubled token contributes exactly its class bit, so the inherited score is N, independently of y. The q endpoint contributions are e_Q1 on rows (y,0) and e_Q0 on rows (y,1). Thus the maximum equals

    max(2M+e_Q1, N+e_Q0).

Every nonzero frequency has four ones among the eight rank-three rows, so the average rank-three row score is N/2. Therefore 2M>=N. The inequality is equality exactly when every rank-three row score is equal. If it is strict, the integer gap is at least one and the second branch cannot strictly exceed the first. Averaging the two new bits gives

    A4(D(rho)) = 2 A3(rho) + 1/2 + Pr(rho's row score is constant)/4.       (1)

Fourier character independence shows that the row score is constant exactly when, at every frequency v, the two endpoint class bits agree. Indeed the coefficient of the nonconstant character (-1)^(v dot y) is (e_c(v,1)-e_c(v,0))/2. No symmetry reduction or optimization over endpoint orientations is made.

The partitions pi10,pi11 are D(rho8),D(rho9), where rho8 consists of one U class containing every (v,0) and seven singleton B_v classes containing (v,1), and rho9 splits (a,0) off U. For rho8, constancy requires all eight class bits equal, giving probability 2/2^8=1/128. For rho9 it requires equality within the two connected components {P,B_a} and {R,B_v:v!=a}, giving probability 4/2^9=1/128. This uses the original independent fair class bits exactly.

## Exact rank-three score for rho8

Let S be the uniformly random subset of nonzero v whose B_v bits are one; write m=|S|. For nonzero rows x define

    w_S(x)=|{v in S: v dot x=1}|,
    t(S)=min_{x!=0} w_S(x).

When U=0 the score maximum is m, attained at zero. When U=1 the score maximum is 4+m-t(S). It is at least m since t(S)<=4. Hence

    A3(rho8) = 11/2 - E[t(S)]/2.                                  (2)

Here are all 128 subsets, counted by elementary Fano-plane incidence:

| Subsets S | Number | t(S) |
| --- | ---: | ---: |
| size 0,1,2 | 1+7+21 | 0 |
| size 3 forming a line (the nonzero points of a plane) | 7 | 0 |
| size 3 forming a basis | 28 | 1 |
| size 4, complement a line | 7 | 2 |
| size 4, complement a basis | 28 | 1 |
| size 5 | 21 | 2 |
| size 6 | 7 | 3 |
| size 7 | 1 | 4 |

For completeness, t(S) equals |S| minus the largest intersection of S with the three nonzero points of a two-dimensional kernel. A basis has at most two points in a kernel and attains two. A complement of a line is a four-point affine plane: its intersection with any other kernel has size two, while its intersection with the omitted kernel is zero. If S is the complement of a basis, the unique nonzero row evaluating to one on that basis has w_S=1, which is minimal because S spans rank three. Any five-point subset contains a line (of the seven lines, at most six meet either of the two omitted points), giving t=2. The size-six and size-seven cases follow similarly. This proves every table entry without execution.

Thus

    sum_S t(S) = 28 + 14 + 28 + 42 + 21 + 4 = 137,
    E[t(S)] = 137/128,
    A3(rho8) = 1271/256.

Equation (1) gives

    A4(pi10) = 2(1271/256)+1/2+1/512 = 5341/512.

## Exact score change after splitting U

Continue with the same uniformly random S, now in rho9. Put

    T_a(S)=min_{x!=0}(w_S(x)+a dot x),
    I_a(S)=1 if a is not in span(S), and 0 otherwise.

The four states (P,R) have maxima

    (0,0): m;
    (1,0): m+I_a(S);
    (0,1): m+4-T_a(S);
    (1,1): m+4-t(S).

For (1,0), the only possible improvement over row zero is one; it occurs exactly if a row annihilates S and evaluates to one on a, equivalent to a not in span(S). For (0,1), nonzero rows have contribution m+4-w_S(x)-a dot x. The displayed maximum is at least m: choose a nonzero x annihilating a, for which w_S(x)<=4. Thus row zero was not discarded incorrectly.

Subtracting (2) gives the exact identity

    A3(rho9)-A3(rho8) = [E I_a(S) - E(T_a(S)-t(S))]/4.              (3)

The number of subsets whose span does not contain a is 23: the empty set; the six singleton sets other than {a}; and, in each of the four planes not containing a, the three pairs and one triple spanning that plane. Hence E I_a=23/128.

The increment T_a(S)-t(S) is zero or one. It is one exactly if every nonzero row minimizing w_S evaluates to one on a. The complete count is:

| Subsets S | Number for which increment is one | Reason |
| --- | ---: | --- |
| size 0 or 1 | 0 | Their minimizing rows cannot all lie in a's four-row affine halfspace. |
| size 2 | 12 | The unique minimizing row annihilates their span; four planes exclude a, with three spanning pairs each. |
| size 3, a line | 4 | The line's plane must exclude a. |
| size 3, a basis | 4 | The three dual basis rows must all evaluate a to one; equivalently a is the basis sum. The 28 unordered bases have their nonzero sums equally distributed among seven points under GL(3,2). |
| size 4, complement a line | 0 | There are six minimizing rows, too many for a's four-row affine halfspace. |
| size 4, complement a basis | 16 | There is one minimizing row, evaluating the complementary basis to all ones. For each of four rows with a dot x=1, four three-subsets of its four-point affine halfspace are bases. |
| size 5 | 6 | If omitted points are b,c, the two minimizing rows evaluate both to one. Both evaluate a to one exactly if a=b or a=c. |
| size 6 | 1 | If the omitted point is b, the four minimizing rows are b dot x=1; all evaluate a to one exactly if a=b. |
| size 7 | 0 | All seven nonzero rows minimize. |

The count is 12+4+4+16+6+1=43. All subset sizes and shapes occur in exactly one row of the table. The GL argument only counts unordered bases: there are (7*6*4)/6=28; GL(3,2) acts transitively on nonzero sums, and the sum of any basis is nonzero. No catalog orbit reduction is invoked.

Equation (3) now yields

    A3(rho9)-A3(rho8) = (23-43)/(128*4) = -5/128,
    A3(rho9) = 1261/256.

Their equal constancy probabilities in (1) imply

    A4(pi11) = 5301/512,
    A4(pi11)-A4(pi10) = -5/64.

## Separate small-class reverse-monotonicity witness

An additional exact witness is useful because it relies only on sixteen core bit states. In a fixed rank-two frequency subspace with nonzero frequencies 1,2,3=1+2, use the three classes

    A={(1,0),(2,0)}, B={(1,1),(3,0)}, C={(2,1),(3,1)}.

Outside that subspace, put all twelve b=0 tokens into O0 and all twelve b=1 tokens into O1. This gives C=5. Splitting A into its two singleton tokens gives C=6. Every hyperplane has at least four outside frequencies, whose O0--O1 edges are parallel, while no sharp template has any endpoint pair repeated more than twice. Both objects are therefore all-separated none-sharp.

The rank-two core has score 9/4: bit subsets of sizes 0,1,2,3 have total maxima 0,6,9,3. After the split the corresponding totals for four core classes are 0,6,14,12,3, giving 35/16. The six two-class subset maxima are respectively 2,3,2,2,3,2 for {p,r},{B,C},{p,B},{p,C},{r,B},{r,C}, where p=(1,0),r=(2,0).

For fixed core bits let h be the restriction of the row to the rank-two subspace. Outside sums are 6,6 at h!=0; at h=0 one can choose outside coordinates to obtain either 0,12 or 8,4. Thus (O0,O1)=(0,0) yields the core optimum, and (1,1) yields 12 plus that optimum. State (0,1) always chooses h=0 because its advantage is six, exceeding the core's possible range three; its expected score is 12+3/2. State (1,0) also chooses h=0: beating its two-point advantage would require core score three at a nonzero row with core score zero at zero. Core score zero at zero forces B=C=0, leaving at most the two A tokens, before or after splitting. Its expected score is 8+3/2. Averaging gives 79/8 before splitting and 315/32 after, a decrease of 1/32.

## Other exact mechanism limits and decisive next tests

For an arbitrary two-class all-separated partition, write its complementary contributions u and 15-u. Splitting u=u1+u2 changes A4 by

    [range(u1)+range(u2)-range(u1+u2)]/8 >=0.

Thus the first split from two classes is always weakly increasing; the reverse-monotonicity failures require more initial classes. This explains why testing only two-class examples would misleadingly favor an increasing-refinement theorem.

The high-class example has a degree-fourteen class and seven pairs of parallel frequency edges. It demonstrates concretely that C>=10 does not force bounded maximum degree or eliminate substantial cycle structure. Pi10 has ten graph vertices, two components, fifteen edges, and cycle-space dimension seven.

What remains decisive for an existential compression mechanism is a complete exact high-class example in which every permitted merge loses score, or a proof that at least one permitted merge does not. Neither is supplied here. A permitted merge must avoid identifying the two endpoints of any frequency; newly created sharp restrictions can be handled only by an explicitly invoked admitted source case. The fixed examples above are suitable algebraic tests for any proposed class-count bound, but do not by themselves obstruct a score-increasing merge strategy.

No score-preserving inflation of a 171/16 partition to ten classes has been established. Singleton deletion, independent row maxima, or replacing original class bits by independent local bits has not been justified. The route remains open for constructive work and full subsequent audit cadence.
