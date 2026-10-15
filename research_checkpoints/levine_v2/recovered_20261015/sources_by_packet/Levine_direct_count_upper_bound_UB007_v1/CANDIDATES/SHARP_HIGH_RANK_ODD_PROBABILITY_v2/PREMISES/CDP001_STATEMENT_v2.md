# Modular conditional doubled-pair theorem: contract v1

## Sole mathematical premise

Assume MAC001, the marked affine-core structure statement in PREMISES/MAC001_STATEMENT_v1.md, copied unchanged from CANDIDATES/MARKED_AFFINE_CORE_STRUCTURE_v1/CONTRACT_v2.md. Its SHA-256 is 44147ca4a80ebb83730d070f77c3ca617b2906478a3af745a6ab0d8f41a22c33. No other mathematical premise is admitted.

## Domain, definitions, and required conclusions

Let G be a finite loopless multigraph with vertex set B and exactly 31 edge objects E. Assume that at most two edge objects have any given unordered endpoint pair. Let ell:E -> F_2^5 minus {0} be a bijection. Fix distinct vertices u,v joined by exactly two edge objects, whose labels are a and b, and put c=a+b.

Assign independent uniform bits epsilon_w in F_2 to every original vertex w in B. An edge with endpoints x,y is active if epsilon_x+epsilon_y=1 and inactive otherwise. Write D(epsilon) for the set of labels of active edges. Let

Q = {epsilon_u+epsilon_v=1 and the unique c-labelled edge is inactive},

O = {there exists S contained in D(epsilon) such that |S| is odd and sum_{s in S}s=0 in F_2^5}.

The required conclusions are

Pr(Q)=1/4,

Pr(O | Q)>=3/8.

These assertions hold with arbitrary disconnected components, unused vertices, and orientations of the edge objects. All probabilities are taken under the independent fair bits on the original vertices. The empty active label set does not satisfy O.
