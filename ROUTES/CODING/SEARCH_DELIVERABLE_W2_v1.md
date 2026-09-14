# CODING W2: exact state-dependent packing on the K6 witness

Frozen output: **SEARCH_DELIVERABLE_W2_v1.md**, designation **CD-W2-001**.
Assignment: **CODING-W2-0001**. Fixed statement: **S-0001**.

**Status of every new mathematical claim: candidate.** This is an exact paper derivation, not a verifier-backed, promoted, or independently audited result. No computation, solver, public search, or subagent was used. This deliverable neither proves nor refutes S-0001.

## 1. Exact results and remaining target

For the six-class K6 partition specified below, at **every one of the 64 class-bit states**, the maximum number of edge-disjoint bad frequency circuits, the maximum fractional packing of bad frequency circuits under unit frequency capacities, and the exact decoder defect are equal. Their common value has distribution

| Common value | Number of states |
|---|---:|
| 0 | 17 |
| 1 | 24 |
| 2 | 19 |
| 3 | 4 |

Consequently the exact average of the state-dependent fractional packing and of the decoder is

    (24+2*19+3*4)/64 = 74/64 = 37/32,

and the exact score of this partition is

    A_4 = 45/4 - 37/32 = 323/32.

The average packing exceeds the target defect 9/16 by 19/32. This resolves the specific W1 witness test: permitting state-dependent weights completely removes its static-packing obstruction. It does not prove a universal packing inequality.

The concrete universal auxiliary claim that remains to be established or refuted is:

> **U-SDP.** For every all-separated dimension-four partition having no sharp rank-three restriction, the expected maximum fractional packing of its statewise bad frequency circuits is at least 9/16.

U-SDP implies S-0001 by the packing inequality proved below. It is a sufficient fractional-packing assertion, not the equivalent minimum hitting-set average prohibited by the brief. It remains an unproved candidate statement. Section 8 supplies an exact obstruction to extending the K6 statewise integrality theorem to all admissible partitions: an admissible two-class partition has average fractional packing 5/4 and average decoder 7/4. That obstruction does not refute U-SDP, since 5/4 is above 9/16.

## 2. Definitions and the packing bound

For an all-separated partition, let u_a and v_a be the distinct classes of (a,0) and (a,1). At a class-bit state e define

    D(e) = {a: e_(u_a) != e_(v_a)},
    r_a = e_(u_a), for a in D(e),
    delta(e) = min_(x in F_2^4) #{a in D(e): a dot x != r_a}.

A frequency circuit is a minimal nonempty set Q of distinct nonzero frequencies having vector sum zero. It is bad at e if Q is contained in D(e) and sum_(a in Q) r_a=1 in F_2. Define kappa(e) to be the maximum number of pairwise disjoint bad circuits, and define

    nu(e) = max sum_Q w_Q,
       w_Q >= 0 for bad circuits Q,
       sum_(Q containing a) w_Q <= 1 for every a in D(e).

Empty circuit families have kappa=nu=0. The family is finite, and the feasible weights are bounded because every circuit is nonempty, so the maximum exists.

For any row x, its error set E_x meets every bad circuit: the parity of the number of its errors on Q is

    sum_(a in Q) (a dot x+r_a) = 1.

Thus kappa<=nu<=delta. For the second inequality, sum the facts |E_x intersect Q|>=1 with weights w_Q, and use the capacity at each error coordinate to obtain sum_Q w_Q<=|E_x|; then minimize over all sixteen rows. This argument permits all shared class-bit dependencies.

If B(e) counts frequencies with both endpoint bits one, the best score at e is B(e)+|D(e)|-delta(e). Distinct endpoints have independent fair bits individually, giving E B=15/4 and E|D|=15/2. Hence

    A_4(pi)=45/4-E delta.

No independence between different frequencies or different hyperplane restrictions is used. The exact target is E delta>=9/16. In particular U-SDP would suffice.

## 3. The labelled K6 partition and its target hypotheses

The six classes are 0,...,5. Put

    p_0=0, p_1=e_1, p_2=e_2, p_3=e_3, p_4=e_4,
    p_5=e_1+e_2+e_3+e_4.

For every i<j let a_(ij)=p_i+p_j, assign (a_(ij),0) to class i, and assign (a_(ij),1) to class j. The four edges 0i with 1<=i<=4 give the weight-one frequencies; the six edges among 1,...,4 give weight two; the four edges i5 with 1<=i<=4 give weight three; and 05 gives weight four. Thus every nonzero frequency occurs once, all thirty labelled tokens are assigned, and every complementary pair is separated. Every class has five tokens.

For nonzero z of coordinate weight w, exactly w+(w modulo two) of the six values p_i dot z are one. This is two for w=1,2 and four for w=3,4. An edge belongs to H_z exactly when its endpoint values agree. Its induced class graph is therefore K2 disjoint union K4, with all six classes surviving, for every one of the fifteen hyperplanes.

The only six-class template in the literal sharp catalog of S-0001 is T4, whose class graph is connected. The other templates have four or five classes. Allowed frequency permutations, endpoint swaps, and class renamings preserve class count and the connectivity of the class graph. Thus no induced K2 disjoint union K4 belongs to the sharp catalog. By the admitted catalog identity, every restriction is nonsharp. This checks the exact target domain without an unproved orbit reduction.

The partition was supplied in candidate CD-W1R2-001. Its specification and hypothesis proof have been repeated here so that its candidate calculations are not needed as independent premises.

## 4. Graph and parity reduction, with transformation checks

### 4.1 Exactly which edge sets have zero frequency sum

If U is an even-cardinality subset of the six vertices, then sum_(i in U) p_i=0 exactly when U is empty or is all six vertices. To prove this, let u_i be its indicators. The four coordinate equations are u_i+u_5=0 for 1<=i<=4, so u_1=...=u_5. The even-cardinality condition then gives u_0=u_5. These conditions force all six indicators equal, and both resulting subsets do have zero sum.

For any edge set F, the sum of its frequency labels is sum_(i in Odd(F)) p_i, where Odd(F) is its odd-degree vertex set. Odd(F) has even cardinality because the degree sum is twice the number of edges. Thus F has zero frequency sum exactly when Odd(F) is empty or is all six vertices.

The following are therefore frequency circuits:

* Any simple 4-cycle: it has empty odd-degree set, and its proper nonempty subsets are forests on at most four vertices, with nonempty odd-degree set different from all six.
* Any perfect matching on all six vertices.
* Any forest whose odd-degree set is all six vertices, in particular a 5-star and a disjoint union of a 3-star and an edge.

For the last assertion, a nonempty forest always has a degree-one vertex: take an endpoint of a longest path in a component with an edge. Thus it cannot have empty odd-degree set. If a proper subset of the stated forest also had odd-degree set all six, its nonempty complement in the forest would have empty odd-degree set, a contradiction. This proves minimality, including for perfect matchings. We will construct only circuits from this proved list; completeness of the list of all circuits is not needed.

### 4.2 The complete decoder image

For a row x put t_i=p_i dot x. Then t_0=0 and sum_i t_i=0. Conversely, every six-bit vector with these two properties occurs: x=(t_1,t_2,t_3,t_4) has t_5=t_1+...+t_4 by the parity constraint. The prediction on edge ij is t_i+t_j.

Adding one to all six t_i does not change any edge prediction or the total parity. It changes t_0. Therefore allowing all even-parity six-bit t gives exactly the same edge predictions as the sixteen original rows, with each prediction represented twice. This step retains, in particular, the zero row.

At state e the active graph is the complete bipartite graph between the zero-bit and one-bit vertices. The desired label on an active edge ij with i<j is r_ij=e_i. Hence delta(e) is exactly the minimum number of edge disagreements with r among vertex-potential assignments t of even total parity.

### 4.3 Switching, parity sectors, and vertex order

It is useful to allow a parity constraint sum_i t_i=h, with h either zero or one. Replace the desired edge labels by

    R_ij = r_ij+g_i+g_j

and replace t by t+g. This is a bijection preserving every error, and the new parity constraint is h+sum_i g_i. For a frequency circuit Q let epsilon_Q be zero if its odd-degree set is empty and one if that set is all six. In the parity-h problem its badness is exactly

    sum_(ij in Q) R_ij + h epsilon_Q = 1.

Indeed this is the parity of its errors. Under the stated switch the displayed expression is unchanged, because the added sum of endpoint g-values on Q is epsilon_Q sum_i g_i. Therefore switching preserves the bad-circuit family, its packing values, and the decoder, with the explicitly updated parity constraint. All later normal forms use this formula. They do not silently discard odd switches.

Permuting the six vertices preserves the even-parity potential space, the edge-error problem, and the zero-sum edge-set characterization in Section 4.1. Thus it preserves the circuit family after the corresponding edge permutation. For a cyclic rotation of the bit word, send old vertex 0 to the end and shift the others down by one. The desired label changes only on active edges incident to old vertex 0: the smaller endpoint changes, and its bit changes to the complementary bit across that edge. This is precisely a switch at that one vertex, so it exchanges the two parity sectors. This is a direct check of labels and constants, not an assumption that arbitrary orientation changes are harmless.

Complementing the state leaves its active graph unchanged and adds one to every active desired label. This is a switch at all vertices on either one side of the active bipartition. For a 2+4 cut it is an even switch by choosing the side of size two. For a 3+3 cut it is an odd switch. Thus the two complementary 3+3 states have the two parity-sector values of any fixed representative. Their sums are invariant under cyclic rotation. Statewise equality kappa=nu=delta also transports whenever it has been proved for both sectors of a representative.

## 5. The 0+6, 1+5, and 2+4 cuts

Every equality below is certified by a row with N errors and N disjoint bad circuits, giving

    N <= kappa <= nu <= delta <= N.

When N=0, the row alone suffices. These exact combinatorial certificates replace any need for a rational numerical LP certificate.

### 5.1 Constant states

The two constant states have no active edges, so all three quantities are zero.

### 5.2 A minority vertex k with bit b

The active graph is a 5-star. Its only frequency circuit is its full edge set: proper edge subsets are forests with odd-degree set neither empty nor all six. The desired syndrome of the full star is

    k(1-b)+(5-k)b = k+b modulo two.

If this is zero, the five equations are consistent. One direct justification is to match any four star edges: their frequencies are independent, since no nonempty subset has zero sum. They determine a row, and the fifth equation follows from the zero syndrome. If the syndrome is one, that same row matching four edges has exactly one error, while the full star is one bad circuit. Thus all values are k+b modulo two.

For each of the six choices of k, exactly one of b=0,1 gives value one. These twelve states contribute six to the sum and have six values zero and six values one.

### 5.3 Minority vertices a<b

It suffices to take their bit to be one; their complementary state has the same value by the even switch in Section 4.3. Put

    m=b-a-1, r=5-b.

The four majority vertices split into those below a, between a and b, and above b. Switch each majority vertex above b. In the resulting two-row, four-column matrix, the row for a is one exactly in the m between-columns, and the row for b is zero everywhere. The parity constraint becomes h=r modulo two.

Suppose 1<=m<=3. If the two row potentials are equal, exactly the m between-columns have incompatible desired labels and require one error each; other columns can have zero errors. If the two row potentials differ, exactly the 4-m outside-columns require one error each. In an incompatible column either column potential gives exactly one error, so one such column can always be chosen to meet the required total parity. These assignments give an upper bound min(m,4-m).

A 4-cycle using one between-column and one outside-column has odd desired syndrome, regardless of h, because it has all even degrees. Pair distinct columns across these two column sets. The resulting min(m,4-m) cycles are edge-disjoint. This proves equality of all three quantities with min(m,4-m).

For m=0 the desired matrix is zero. At h=0 the zero potential gives value zero. At h=1 a potential equal to one at a single column and zero elsewhere gives exactly two errors. Choose any three of the four columns. The edge set joining these three to row a and the remaining column to row b is a 3-star disjoint from an edge. Its complementary edge set is another such forest. They are disjoint frequency circuits, each with all six vertices odd. Their desired syndromes are zero and h=1, so both are bad. This gives value two.

For m=4 necessarily a=0,b=5,r=0. Switch the first row. The desired matrix becomes zero and the parity becomes one, so the same certificate gives value two.

The complete pair count is

| m | Minority pairs or count | Values | Sum |
|---|---|---|---:|
| 0 | (0,1),(1,2),(2,3),(3,4),(4,5) | 0,2,0,2,0 | 4 |
| 1 | 4 pairs | all 1 | 4 |
| 2 | 3 pairs | all 2 | 6 |
| 3 | 2 pairs | all 1 | 2 |
| 4 | (0,5) | 2 | 2 |

There are fifteen pairs in total, with sum eighteen. Including their complements gives thirty states, with six values zero, twelve values one, twelve values two, and sum thirty-six.

## 6. The twenty 3+3 states

Write a state as a six-bit word in the fixed order 0,...,5. Around the cyclic order it has two, four, or six transitions. There are six, twelve, and two states of these respective types. For completeness, two transitions mean a run of three ones and then a run of three zeros, with six possible starting positions. Six transitions mean one of the two alternating words. With four transitions, the one-runs have lengths two and one and so do the zero-runs. Rotating to place the length-two one-run first gives exactly one of 110100 or 110010. Each has six distinct rotations: a shorter period dividing six would be 1,2,or3; periods 1 and 2 contradict four transitions, and period 3 repeated twice would give an even number of ones. This proves the twelve-state coverage without relying on an unexplained symmetry count.

Complementation exchanges the parity sectors and preserves transition count. Cyclic rotation also exchanges parity sectors as checked in Section 4.3. It therefore suffices to give exact certificates for both sectors of the following three matrix forms. Rows are the three one-vertices and columns are the three zero-vertices, each in increasing order. All row and column indices in the matrix certificates below are 1,2,3.

### 6.1 Two transitions: the zero matrix

For representative 111000, every desired entry is one. Switching the three rows makes the matrix zero and exchanges parity sectors. At parity zero the zero potential has zero errors.

At parity one, setting a single row potential to one gives three errors. The three matchings

    (11,22,33), (12,23,31), (13,21,32)

are pairwise edge-disjoint and cover the nine edges. Each is a frequency circuit with all six vertices odd. Its desired syndrome is zero, so it is bad at parity one. Thus the sector values are exactly 0 and 3 for kappa, nu, and delta.

The six states form three complementary pairs. Their contribution is 3*(0+3)=9, comprising three values zero and three values three.

### 6.2 Four transitions: one nonzero matrix entry

For 110100 the desired matrix is

    [1 1 1]
    [1 1 1]
    [0 1 1].

Switching all three rows gives a matrix with only entry (3,1) equal to one. The switch has odd parity. For 110010 the desired matrix is

    [1 1 1]
    [1 1 1]
    [0 0 1].

Switching the first two rows gives a matrix with only entry (3,3) equal to one. This switch has even parity. Row and column permutations can move the distinguished entry to any desired position; the following certificates do not depend on that position. Both sectors must be treated, so the different switch parities cause no omitted state.

For a desired matrix consisting of one entry equal to one, parity zero has a zero-potential assignment with one error. A 4-cycle containing the distinguished edge and any different row and column has odd syndrome, so it is a bad frequency circuit. This proves value one.

At parity one, set the potential at either endpoint of the distinguished edge to one. The three incident predictions become one; the distinguished edge now matches and the other two fail, giving two errors. Take a factorization into the three disjoint perfect matchings displayed in Section 6.1, after any needed row and column permutation. Exactly one matching contains the distinguished edge. The other two avoid it and hence have desired syndrome zero; because h=1 and all six vertices are odd, both are bad. This proves value two.

The twelve states form six complementary pairs, each contributing 1+2=3. They contribute eighteen overall, comprising six values one and six values two.

### 6.3 Six transitions: upper triangular matrix

For 101010 the desired matrix is

    R = [1 1 1]
        [0 1 1]
        [0 0 1].

At parity zero, take row potentials (1,1,0) and column potentials (0,0,0). There are exactly two errors, at entries (2,1) and (3,3). The two matchings

    (11,22,33), (13,21,32)

are disjoint. Their desired syndromes are respectively 1+1+1=1 and 1+0+0=1 modulo two, so both are bad at parity zero. The common value is two.

At parity one, take row potentials (1,1,1) and column potentials (0,0,0). Exactly the three strictly lower-triangular entries are errors. The three transposition matchings

    (12,21,33), (13,22,31), (11,23,32)

are pairwise disjoint. Each has desired syndrome zero: the displayed sums are respectively 1+0+1, 1+1+0, and 1+1+0. All six vertices are odd in each matching, so each is bad at parity one. The common value is three.

The two alternating states are complementary, so they contribute 2+3=5, comprising one value two and one value three.

### 6.4 Total for 3+3 cuts

The twenty states contribute 9+18+5=32. Their distribution is three values zero, six values one, seven values two, and four values three. All twenty states, both parity sectors of every needed matrix form, and the label changes under the reductions have been covered explicitly.

## 7. Exact aggregation and comparison with W1

Combining the preceding disjoint groups gives

| State group | Number of states | Counts at values 0,1,2,3 | Sum |
|---|---:|---|---:|
| 0+6 | 2 | 2,0,0,0 | 0 |
| 1+5 | 12 | 6,6,0,0 | 6 |
| 2+4 | 30 | 6,12,12,0 | 36 |
| 3+3 | 20 | 3,6,7,4 | 32 |
| Total | 64 | 17,24,19,4 | 74 |

Every entry represents equality kappa=nu=delta, proved by disjoint bad circuits and a matching-error upper certificate. Thus E nu=E delta=37/32 exactly and A_4=323/32. In comparison, 9/16=18/32, whereas W1's proved-on-paper candidate upper bound for every static certificate on this witness was 15/32. The W1 static bound is cited for comparison only; it is not used to derive this W2 result.

The state-dependent weights can be chosen integral on this witness. The statewise circuit choices differ between states and therefore do not contradict the upper bound for weights fixed before observing the bits. No expectation is interchanged with a maximum as an equality without the preceding statewise proof.

## 8. A new exact obstruction to universal pointwise integrality

The K6 identity nu(e)=delta(e) cannot be extended to every all-separated, none-sharp partition. Consider the two classes

    U = {(a,0): a != 0},
    V = {(a,1): a != 0}.

This is the W0 partition present in candidate KD-0001; the fractional calculation below is new to this wave and is proved here. It is all separated. Every hyperplane restriction has exactly two classes, whereas every sharp catalog template has at least four, so every restriction is nonsharp by the admitted catalog identity.

In the two equal-bit states D is empty. In one unequal-bit state all fifteen frequencies are active with desired label zero, giving delta=nu=0. In the other unequal-bit state all are active with desired label one. Its decoder defect is seven: the zero row has fifteen errors; every nonzero row has eight one-predictions and seven zero-predictions, because a nonzero linear functional on F_2^4 takes the value one on exactly eight vectors and never at zero.

For the all-one desired state, every three-frequency circuit {a,b,a+b} is bad. Through any fixed nonzero a there are exactly seven such circuits: the fourteen choices b != 0,a occur in pairs b and a+b. Assign weight 1/7 to every such circuit. Every frequency then has load one. Counting incidences gives 15*7/3=35 circuits, so this feasible packing has total weight 35/7=5.

Conversely, every frequency circuit has at least three elements. Summing the fifteen unit-capacity constraints for any feasible packing gives

    3 sum_Q w_Q <= sum_Q |Q| w_Q <= 15.

Thus nu<=5, proving the exact value five. It follows that

    E nu = 5/4, E delta = 7/4,

with a strict pointwise gap 5<7 in the all-one desired state. This fully refutes the auxiliary universal integrality claim even inside the exact none-sharp target domain. It does not refute U-SDP or S-0001. A proof of U-SDP must control a genuinely fractional statistic; replacing it with the exact decoder would silently remove a real gap.

This integrality obstruction uses two classes, the minimum possible under all separation. Thus its class count is minimal. No claim is made that it is the smallest possible dimensional obstruction, nor that it obstructs the threshold 9/16.

## 9. Exact gap, smallest known obstructions, and decisive next test

**Remaining gap.** U-SDP is still unproved and unrefuted. The K6 test supplies one exact affirmative instance, with considerable slack. The two-class example disproves universal statewise equality, but its expected fractional value also exceeds 9/16. Neither result supplies a universal consequence of the fifteen nonsharp exclusions strong enough to establish E nu>=9/16.

**Smallest known obstructions and limits.** W1 supplied a six-class obstruction to the static-weight threshold; smaller static obstructions were not excluded, and W2 makes no new minimality claim for that problem. W2 supplies a two-class, hence class-count-minimal, obstruction to statewise integrality. There is no obstruction to U-SDP or counterexample to S-0001 in this deliverable.

**Decisive future test.** Search for a fully specified admissible equality partition with E delta=9/16 and any state e for which nu(e)<delta(e). Since nu<=delta at every state, one strict state in such a partition would immediately imply E nu<9/16 and completely refute U-SDP. This is a sufficient obstruction test, not a presumption that such an equality partition exists in the none-sharp subcase. It requires exact verification of separation, all fifteen nonsharp restrictions, the aggregate decoder, and a strict fractional upper certificate at the exceptional state. A rational feasible dual vector with value below its exact decoder would certify that strict state; floating-point solver status alone would not.

If that test does not yield an obstruction, a proof must establish U-SDP or a separately stated stronger valid fractional/transversal inequality for all allowed partitions. The integral hitting-set average alone would merely restate S-0001. No broad search was started: root asked this wave to freeze the complete paper calculation and postpone further computation until synthesis. Any future executable mathematical calculation must first have a named versioned source, complexity/runtime estimate, timeout, named log/output/witness/certificate paths, and root registration, and must not use inline stdin.

## 10. Dependencies, audit scope, and exact input manifest

S-0001 is the fixed normative statement. Its literal catalog and the admitted supplied-source catalog identity, recorded with inherited promoted status in baseline P-0001, establish nonsharpness of the two explicit partitions. This wave has not rerun that source audit. The external rank-three gap theorem is not needed for any new calculation here. Candidate KD-0001 and CD-W1R2-001 motivated the witnesses and notation; all identities required for W2 are proved again in this deliverable. Their statuses have not been upgraded.

The K6 computations are certified for every shared six-bit state by complete cut counts and explicitly checked switching/parity transformations. No independence between restrictions, empirical orbit coverage, solver tolerance, sampled state, or omitted zero row enters the proof. The auxiliary packing inequality is valid with arbitrary identifications, parallel edges, disconnected class graphs, singleton classes, and absent local classes, because its proof uses only labelled frequencies and their shared state. The exact K6 theorem is expressly a special-partition result and claims no coverage of those other graph types.

Actual external or assignment mathematical files opened, exactly:

1. `STATEMENT.md` — S-0001.
2. `ROUTES/CODING/SEARCH_BRIEF_W2_v1.md` — CODING-W2-0001.
3. `ROUTES/CODING/BASELINE_AUDIT_AC0001.md` — AC-0001.
4. `ROUTES/CODING/BASELINE_FAILED_F0001.md` — F-0001.
5. `ROUTES/CODING/BASELINE_PROVED_P0001.md` — P-0001.
6. `ROUTES/CODING/KILL_BRIEF_v1.md` — KB-0001.
7. `ROUTES/CODING/KILL_DELIVERABLE_v1.md` — KD-0001, candidate.
8. `ROUTES/CODING/SEARCH_DELIVERABLE_W1R2_v1.md` — CD-W1R2-001, candidate.

The initial batched tool output was truncated within KD-0001; the relevant W0 specification and the entire supplied W1 deliverable were visible. This deliverable depends only on the explicit information reproduced and rederived above. The agent's own manifest and mutable working notes were created during this assignment and supplied no independent premise. No other mathematical files, current root registry, synthesis, audit files, source archives, other route, web source, or earlier agent conversation were inspected. Root messages concerned assignment scope and registration discipline, not additional mathematical input.

Exact outputs:

* `ROUTES/CODING/INPUT_MANIFEST_W2_v1.md` — initial manifest.
* `ROUTES/CODING/WORKING_W2_v1.md` — mutable candidate notes with early proof pieces.
* `ROUTES/CODING/SEARCH_DELIVERABLE_W2_v1.md` — this immutable candidate deliverable, CD-W2-001.

No evidence executable or computation output was created. No stronger audit status or campaign completion is asserted. Any mathematical correction to this frozen deliverable must appear in v2 or later, leaving v1 unchanged. Root determines wave credit after synthesis.
