# Modular sharp high-rank odd-relation theorem: contract v1

Status: new candidate only; no inherited verification or promotion.

## Exact admitted premises

R4C001: PREMISES/R4C001_STATEMENT_v1.md, copied unchanged from CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/PROMOTED_STATEMENT_v1.md; SHA-256 6dbf17fc9f2b87f2deda8f5df2c456c0523b98513fc7fca928b336c468900334.

CDP001: PREMISES/CDP001_STATEMENT_v2.md, copied unchanged from CANDIDATES/CONDITIONAL_DOUBLE_PAIR_v2/CONTRACT_v1.md; SHA-256 79f5dd3ae943bab9054028d27d912c70bad24a23d4ee2dca303b6e2e3e9d0f58.

These are the only assumed mathematical statements. Their premise authorization is the modular production brief; historical wording in the copied statements is preserved.

## Domain and definitions

For every integer d>=5, let B be a finite vertex set and E exactly 2^d-1 edge objects, each having two distinct endpoints in B. Distinct objects may share an unordered endpoint pair. Disconnected components, isolated vertices, and arbitrary orientations are permitted. Let ell:E -> F_2^d minus {0} be a bijection. Nondistinguished edges, if present, have no role.

Assign independent uniform F_2 bits epsilon_b to all original vertices. An edge xy is active when epsilon_x+epsilon_y=1. Let D(epsilon) be the set of labels of active edges, and O the event that some S subset of D(epsilon) has odd cardinality and sum_{a in S} a=0. The empty active label set does not satisfy O.

## Final outputs

For every graph and bijection specified above, Pr(O)>=1/2 under the original independent fair vertex-bit law.

For each integer d>=5, there exists an actual graph and bijection satisfying these hypotheses with Pr(O)=1/2. Consequently the constant is sharp in every such dimension.

No equality classification or game-value conclusion is part of this contract.
