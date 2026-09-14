# INCIDENCE-W1R2: proper-subset packing and circuit-cut events

Immutable output version: `SEARCH_DELIVERABLE_W1R2_v1.md`.

All new mathematical claims below have status **self-audited only**. They are not verifier-backed, promoted, or independently audited. This is a bounded substantive deliverable from the same interrupted W1 assignment, not a new wave or a resolution of S-0001. Cross-family review has not run.

## Input and output manifest

Actual mathematical/assignment inputs read in full:

1. `STATEMENT.md` — S-0001.
2. `ROUTES/INCIDENCE/BASELINE_AUDIT_AC0001.md` — AC-0001.
3. `ROUTES/INCIDENCE/BASELINE_FAILED_F0001.md` — F-0001.
4. `ROUTES/INCIDENCE/BASELINE_PROVED_P0001.md` — P-0001.
5. `ROUTES/INCIDENCE/KILL_BRIEF_v1.md` — KB-0001.
6. `ROUTES/INCIDENCE/KILL_DELIVERABLE_v1.md` — KD-INCIDENCE-0001.
7. `ROUTES/INCIDENCE/SEARCH_BRIEF_W1_v1.md` — IW1-INCIDENCE-0001.
8. `ROUTES/INCIDENCE/RESTART_W1_v2.md` — replacement operational amendment.
9. Own `ROUTES/INCIDENCE/INPUT_MANIFEST_W1R2_v1.md`.
10. Own `ROUTES/INCIDENCE/WORKING_W1R2_v1.md`.

Items 9 and 10 were re-read after the environment interruption. The root's resumption message supplied no mathematical premise. No source cited inside the inputs was opened; no sibling route, current root mathematical record, CANDIDATES, AUDITS, public source, or prior worker's mathematical conversation was read. No subagent was used. No executable mathematical computation was run; all calculations below are paper proofs. There is therefore no computational evidence or unregistered computation.

Exact outputs are `INPUT_MANIFEST_W1R2_v1.md`, `WORKING_W1R2_v1.md` (candidate working record, with pieces saved as derived), and this immutable deliverable. The restart amendment's W1R2 filename supersedes the original brief's W1 filename.

## Notation and admitted dependency

Write H for one of the fifteen frequency hyperplanes. For shared global class bits e, use f_H(x)=S_(H,e)(x), m_H=max_x f_H(x), and Delta(e)=sum_H m_H-7 max_x S_e(x), as defined in KD-INCIDENCE-0001. Local functions can be evaluated on all sixteen rows; their maxima are the rank-three maxima because every functional on H extends globally. Define D=sum_H(161/32-A_3(pi|H)).

For the final sufficient conditions only, the admitted **external rank-three gap theorem** recorded in P-0001 is used: nonsharp restrictions have A_3<=161/32. Its code was not supplied or rerun. KD-INCIDENCE-0001's identity is reconstructed directly when used: every nonzero frequency lies in seven H, so E Delta=sum_H A_3-7 A_4 and consequently E Delta+D=2415/32-7 A_4. Thus E Delta+D>=21/32 suffices for S-0001. The new content here gives independently specified lower bounds on E Delta, rather than asserting that last inequality.

## Claim IP-1: fractional packing of compatibility losses

For any nonempty subset B of the fifteen hyperplanes define

    lambda_B(e) = sum_(H in B) m_H - max_x sum_(H in B) f_H(x).

This is a nonnegative integer. Let w_B(e)>=0 satisfy, for every H and every e,

    sum_(B containing H) w_B(e) <= 1.

Then

    Delta(e) >= sum_B w_B(e) lambda_B(e).                  (IP-1)

Proof. Fix e and choose a global maximizing row x*. Set d_H=m_H-f_H(x*)>=0. Sevenfold incidence gives Delta=sum_H d_H. For each B the joint maximum in the definition of lambda_B is at least sum_(H in B)f_H(x*); hence lambda_B<=sum_(H in B)d_H. Multiplying by w_B and summing gives

    sum_B w_B lambda_B
      <= sum_H d_H sum_(B containing H)w_B
      <= sum_H d_H = Delta.

This proves the assertion even for weights chosen after observing e. For any fixed feasible weights it gives

    E Delta >= sum_B w_B E lambda_B.

No independence between restrictions is used. Restricting B to proper subsets makes the right side a certificate computed without the original global objective. In particular, assigning weight 1/14 to each of the 105 pairs is feasible, yielding E Delta>=(1/14)sum_(H<K)E lambda_{H,K}. Disjoint triples can each receive weight one.

For pairs the data can be reduced further to four overlap profiles. Let J=H intersect K, a rank-two space. For t in J*, define F_H(t) as the maximum of f_H over functionals on H extending t, and similarly F_K(t). Any such two functionals agreeing on J extend to one functional on H+K=F_2^4: define the value on h+k by their sum, whose well-definedness follows from agreement on J. Therefore

    lambda_{H,K}
      = min_(t in J*) [(m_H-F_H(t))+(m_K-F_K(t))].

It is positive precisely when the sets of maximizing overlap profiles are disjoint. This formula uses the actual class bits on the union of the restrictions. Unobserved classes can be marginalized; the surviving original classes retain independent fair bits, with no splitting or merging.

## Claim IP-2: pair certificates have an exact three-frequency hole

Consider the partition with three classes A,B,C and endpoint classes

    (c(a,0),c(a,1)) = (A,B),   a in {1,2,3},
    (c(a,0),c(a,1)) = (B,C),   a outside {1,2,3}.

Labels are low-bit-first, so frequency 3=1+2. This is all separated. Every local restriction has at most three classes, whereas every sharp template in S-0001 has at least four. Endpoint swaps and the catalog actions preserve class count. Thus every local restriction is nonsharp under the literal fixed catalog.

Take e_A=1 and e_B=e_C=0, an event of probability 1/8. The only nonconstant terms are L_(1,0), L_(2,0), L_(3,0). Their sum is x_1+x_2+(x_1+x_2 mod 2), with maximum two. There are three hyperplanes containing the two-dimensional span of {1,2}; each contains the whole triangle and has maximum two. Every other hyperplane contains exactly one triangle frequency. For each of the three frequencies there are four such hyperplanes, each with maximum one. Hence

    Delta(e)=3*2+12*1-7*2=4.

Nevertheless lambda_{H,K}(e)=0 for every pair. For two singleton-frequency local functions, the two demands can be simultaneously satisfied, since distinct triangle frequencies are independent; if they are the same demand this is immediate. For one whole-triangle function and one singleton demand, the whole-triangle maximum two can be attained satisfying that chosen demand (satisfy it and either one of the other two). Two whole-triangle functions are identical. These cases exhaust the pairs.

Four disjoint triples recover the entire loss. For t in {0,4,8,12}, let

    B_t={H_(1+t), H_(2+t), H_(3+t)}.

The four B_t are disjoint and contain exactly the twelve singleton-frequency planes. Their local functions ask respectively for the three conditions a dot x=1 at a=1,2,3. Each triple has lambda=1. IP-1 with all four weights one therefore gives Delta>=4, with equality here.

This refutes any universal pointwise comparison Delta(e)<=K sum_(H<K)lambda_{H,K}(e) with finite K, including on the target family. It does not refute an expectation bound on that family, and it does not show that pair packing fails on the near-maximum regime. No local score of this example is being used as evidence for that regime.

The obstruction is smallest in the number of nonconstant frequencies: if there are at most two, their distinct nonzero frequencies are linearly independent, so all maximizing demands can be jointly satisfied. That row simultaneously maximizes every restriction, giving Delta=0. The smallest class count permitting any pair-certificate hole is not established here; the displayed construction uses three.

## Claim IP-3: an explicit expected loss from graph cuts that are frequency circuits

Construct the class multigraph G: vertices are the C classes, and edge a joins c(a,0) and c(a,1). Parallel edges and disconnected components are retained. In the target subcase there are no loops. Let kappa be the number of connected components and put q=C-kappa.

A subset T of its labelled edges is called a feasible cut support if there is a bit assignment s on the vertices with

    s_(c(a,0)) + s_(c(a,1)) = 1_(a in T)  (mod 2)          (5)

for every frequency a. This property is verifiable using a spanning forest and all remaining edges. Equivalently every multigraph cycle has even intersection with T, with a parallel pair treated as a cycle of length two. To prove the equivalence, propagate one bit from a root in each component along tree edges using (5). Each non-tree edge is satisfied exactly when the sum around its tree cycle is even. Necessity follows by summing (5) around a cycle, where each vertex bit occurs twice.

Let CIRC be the set of minimal linearly dependent subsets T of the fifteen distinct nonzero frequency vectors. Every T in CIRC has size k in {3,4,5}, rank k-1, and its only nonzero linear relation is sum_(a in T)a=0. Indeed removing any element leaves an independent set, and any dependence of T must use every element. This also proves k-1<=4 and k>=3.

For each T that is both a frequency circuit and a feasible cut support, choose any s satisfying (5). Let

    ell_T(s)=sum_(a in T) s_(c(a,0))  (mod 2).

Define rho_T as follows:

* If some connected component of G contains an odd number of edges of T, set rho_T=1/2.
* Otherwise set rho_T=1 if ell_T(s)=1, and rho_T=0 if ell_T(s)=0.

This definition does not depend on which solution s is chosen. All solutions to (5) arise by independently flipping the whole of each connected component. Such a flip changes ell_T by the parity of the number of T edges in that component. Thus in the second case ell_T is invariant, while in the first case exactly half of the solutions have ell_T=1. In particular rho_T=1/2 whenever k is odd.

Define the explicit partition feature

    B_circ(pi) = 2^(-q) sum_(T in CIRC, T feasible)
                          (8-2^(5-|T|)) rho_T.             (6)

Then

    E Delta_pi >= B_circ(pi).                             (IP-3)

Proof of the loss on each event. For any e, if the endpoint bits at a agree, their two contributions sum to the constant e_(c(a,0)). If they differ, exactly one affine term is active, and it is maximized precisely when a dot x=t_a, where t_a=e_(c(a,0)). On an assignment whose differing endpoints are exactly T, all nonconstant terms thus lie at T. When ell_T(e)=1, the k desired equations are inconsistent because their left sides sum to zero and their right sides sum to one. Any k-1 are consistent since the corresponding frequencies are independent. Therefore their global maximum is k-1.

Any proper subset of a circuit is independent. A hyperplane containing all of T has nonconstant maximum k-1. Every other H meets T in a proper independent subset and has maximum |H intersect T|. The number of H containing T equals the number of nonzero vectors orthogonal to span(T), namely 2^(4-(k-1))-1=2^(5-k)-1. Sevenfold incidence gives sum_H|H intersect T|=7k. Constant contributions cancel from Delta by the same incidence. Consequently on this event

    Delta = 7k-(2^(5-k)-1)-7(k-1) = 8-2^(5-k).

These exact values are 4, 6, and 7 for k=3,4,5. When ell_T(e)=0 all desired equations are consistent, and Delta=0 instead.

Proof of event probability and averaging. If (5) is feasible, it has exactly 2^kappa solutions: choose one root bit in each component and all other bits are forced. All C original class bits are independent and fair, so the probability of cut support exactly T is 2^(kappa-C)=2^(-q). The preceding parity argument shows that the probability of this support together with ell_T=1 is 2^(-q)rho_T. Events with different T are disjoint, since the set of differing endpoints is unique. Summing their exact nonnegative losses, while discarding every other assignment, proves (IP-3). This argument never makes local bits independent across restrictions.

For triangle circuits alone, if N_3(G) is the number of three-frequency circuits that are feasible cut supports, (IP-3) gives the especially simple bound

    E Delta >= 2^(1-q) N_3(G).                            (7)

In the three-class construction of IP-2, G is connected and q=2. Its feasible supports are the empty set, {1,2,3}, its twelve-edge complement, and all fifteen edges. The unique circuit support among them is {1,2,3}, so B_circ=4*(1/2)*2^(-2)=1/2, exactly the contribution of the probability-1/8 loss-four event. Other assignments may contribute additional loss; equality E Delta=B_circ is not asserted.

## Sufficient conditions and exact terminal gap

For every S-0001 admissible partition, any fixed feasible proper-subset packing and the circuit bound give the separately valid sufficient conditions

    D + sum_B w_B E lambda_B >= 21/32,                    (8)
    D + B_circ(pi) >= 21/32.                              (9)

Either proves A_4(pi)<=171/16 by the admitted rank-three gap and the displayed incidence identity. The two lower bounds may be maximized, but cannot be added without a proved non-overcounting argument. State-dependent optimal packing is also a valid lower bound by IP-1.

The unresolved regime remains D<21/32. In that regime this deliverable does **not** prove that (8) or (9) always holds. It proves no structural theorem forcing enough circuit cut supports or enough incompatible proper subsets when all local scores are near 161/32. The exact residual after using IP-3 is

    R_circ(pi)=max(0,21/32-D-B_circ(pi)).

When this is positive, a further justified contribution of at least R_circ is required. Writing down that residual is a gap statement, not a lower-bound lemma. The smallest admissible near-maximum partition violating (9), if one exists, is **unknown** here. No partition with D<21/32 has been established by this assignment, so the example above cannot validate the missing near-maximum step.

The next decisive test is the precise stronger auxiliary assertion: for every admissible pi with D<21/32, D+B_circ(pi)>=21/32. Compute the actual local scores and the cut-circuit feature for a fully specified partition in this regime, preserving shared class labels. One exact violation kills this particular sufficient criterion while leaving the target open; success on examples does not prove it. If it fails, the next candidate uses triple packing, since IP-2 proves that increasing only the coefficient on pair losses cannot repair the statewise hole. A structural proof relating small D to circuit cuts or triple compatibility would be a substantive next step; simply assuming (9) would not be one.

No enumeration is authorized by this deliverable. Any executable test must first have a named saved source, a runtime estimate, timeout, log/output paths, and root registration, as required by the assignment.

## Audit limitations and disposition

The proof covers arbitrary class counts, disconnected multigraphs, parallel edges, and locally absent classes; maxima include zero and all other rows. Constants are explicitly canceled by incidence. Catalog class counts are used only to verify the explicit three-class witness's nonsharpness. The circuit lower bound and packing theorem themselves do not require sharpness assumptions.

The claimed new outcomes are IP-1, IP-2, and IP-3, all self-audited. IP-2 is an obstruction to a specified auxiliary pointwise comparison, not a refutation of S-0001. The overall incidence route remains inconclusive and the target unresolved. No promotion, independent-wave credit, campaign success, or outside review is claimed.
