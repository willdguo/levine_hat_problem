# Rank-four source combination: theorem contract v1

Status: candidate only. This contract makes no verification or promotion claim.

Let V = F_2^4, with addition and the standard dot product over F_2. Let G = (B,E) be any finite loopless multigraph with exactly fifteen edge objects. The vertex set B may contain isolated vertices, G need not be connected, and distinct edge objects may have the same unordered endpoint pair. Let ell: E -> V \ {0} be any bijection. Each edge may also be given either orientation, without restriction.

Assign independent uniform bits epsilon_b in F_2 to all original vertices b in B. For each edge object e with distinct endpoints u_e,v_e, call e active when epsilon_{u_e} + epsilon_{v_e} = 1. Define

D(epsilon) = {ell(e): e in E is active}.

An odd zero-sum subset means a subset S of D(epsilon) with odd cardinality and sum_{a in S} a = 0 in V. Then

Pr_epsilon[there exists an odd zero-sum subset of D(epsilon)] >= 3/8.

In addition, for every bit assignment epsilon, the existence of such a subset is equivalent to D(epsilon) being contained in none of the sets

Q_z = {a in V: a dot z = 1}, for z in V \ {0}.

Consequently,

Pr_epsilon[for every nonzero z in V, D(epsilon) is not a subset of Q_z] >= 3/8.

Both probabilities are under the independent fair bits on all original vertices, with no conditioning or replacement probability model. Empty D(epsilon) does not satisfy either event. All assertions hold for every graph and bijection specified above, including every choice of orientations and every number of unused vertices.

Authorized mathematical premises are exactly the six unchanged contracts copied into DEPENDENCIES: INC_SINGLE_DOUBLE_v1, INC_DENSE_SUPPORT_v1, INC_SPARSE_SHORT_CYCLES_v1, INC_RANK_NINE_TREE_v1, INC_CLIQUE_BOUND_v1, and INC_CLIQUE_PROBABILITY_v1. Their use is authorized by EVIDENCE/GRAPH_SOURCE_ADMISSION/ADMISSION_v1.md and the parent's P0026 premise authorization. Their historical candidate headers are preserved and do not replace that explicit admission. No other inherited mathematical statement is a premise.
