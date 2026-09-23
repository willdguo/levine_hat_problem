# Component averaging — root derivation v1

Status: candidate. Root search contribution, no independent-wave credit. This file is not in the live W1R2 agent's explicit input list and must not be sent to that agent during this batch.

Claim: Every all-separated partition pi of Omega_4 has A_4(pi) equal to a finite convex combination of scores of all-separated partitions whose class graphs are connected. Every partition in the combination has at most sixteen classes. None-sharpness is not asserted to be preserved.

The class graph has one vertex per nonempty class and, for each a!=0, the edge with endpoints c(a,0),c(a,1). It is loopless and has fifteen edges; parallel edges are allowed. Every vertex is incident with an edge.

Put chi_a(x)=(-1)^(a dot x), n_c=|c| and q_c(x)=sum_(a!=0) [1_(c(a,0)=c)-1_(c(a,1)=c)] chi_a(x). With independent uniform signs epsilon_c=2e_c-1, F(x)=sum_c epsilon_c q_c(x). Directly from L_(a,b)=(1-(-1)^b chi_a)/2, the score at x is

    15/2 + (1/4) sum_c n_c epsilon_c - (1/4) F(x).

The expectation of the scalar sign sum is zero. Global sign reversal preserves the law and interchanges F with -F. Hence

    A_4(pi)=15/2+(1/4) E max_x F(x).                 (1)

Suppose the class graph has two distinct components U and W. Choose u in U and w in W. Construct pi_plus by merging the classes u,w and changing nothing else. No edge has endpoints u,w because they lie in different components, so separation is preserved. Construct pi_minus by first exchanging the two endpoint tokens (a,0),(a,1) on EVERY edge in component W, then merging u,w. The exchange is a permutation of the thirty tokens; it negates q_c for c in W, preserves q_c for other classes, and changes no unordered graph endpoint pair. It also preserves separation before and after the merge.

Conditional on epsilon_u=epsilon_w, each assignment of signs to the merged class and all other classes has exactly one preimage and conditional probability 2^(-(C-1)). Thus the conditional process F has the independent-sign law for pi_plus.

Conditional on epsilon_u=-epsilon_w, change variables epsilon'_c=-epsilon_c for c in W and epsilon'_c=epsilon_c otherwise. This is a bijection from that conditioned sign cube to epsilon'_u=epsilon'_w. The common sign and all other signs are independent and uniform there. Original epsilon_c q_c equals epsilon'_c (-q_c) on W, and equals epsilon'_c q_c elsewhere, exactly the process for the endpoint-exchanged partition with u,w merged. Thus the other conditional process has the law for pi_minus. Each conditioning event has probability 1/2, and (1) gives

    A_4(pi)=(A_4(pi_plus)+A_4(pi_minus))/2.          (2)

Both new class graphs have one fewer vertex and one fewer component; no component is split. Induct on the original number k of components. The resulting binary mixture has at most 2^(k-1) leaves (multiplicity allowed), each connected and all separated, and preserves A_4 by repeated (2). A connected loopless multigraph with C' vertices contains a spanning tree of C'-1 distinct edge occurrences; since only fifteen edge occurrences exist, C'<=16. This completes the claim with all class bits, endpoint identities, and rows retained.

Exact remaining gap: this is only a reduction. One must still prove the target for connected none-sharp partitions. A mixture leaf can have a sharp restriction, so no argument may claim all leaves remain in the remaining subcase; those leaves would require the admitted SRC-SELECTED bound in a later assembly. The existence of a connected counterexample follows conditionally if an all-separated partition violated the full bound, because at least one mixture member has at least its score. Neither the connected upper bound nor a violating partition is established here.

Mathematical premises: only S-0001 definitions and elementary finite probability/graph facts proved or explained above. Root had broader campaign context (source intake, all four kill deliverables and root state records) but this derivation uses no other live family's lemma. Not an independent search assignment and not a verification record.
