# Proof-blind independent reconstruction v1

Date: 2026-10-07 UTC.

## Scope and result

This is an independent derivation from the frozen statement, exact candidate contract and zero-hint brief, and exactly the six authorized adjacent premise statements. No candidate proof, source proof, other audit, registry, directory listing, author material, web source, or mathematical execution was used. The input manifest records the complete file exposure and hashes. All arithmetic and mathematical reasoning below were performed directly, not by running a mathematical program.

Conditional on the six admitted conclusions with their inherited scope, every finite and infinite output of CONTRACT_v1.md follows. There is no remaining mathematical gap in this reconstruction. This is not a verdict on an unseen proof, a fresh verification of any premise, a promotion, or a resolution of the frozen conjecture.

The historical status wording within copied premises does not enlarge or reduce the explicit admission supplied for this task. In particular, E4 is used only for its all-separated upper conclusion. Its archival, inherited-computation, and outside-family-audit limitations remain unchanged. None of its linked provenance files has been opened.

## 1. Definitions and quantified goal

For every integer d >= 1, write V_d = F_2^d, V_d* = V_d minus {0}, q_d = 2^d - 1, and J_d = V_d* times F_2. A complete partition pi partitions every token of J_d into nonempty actual classes. Distinct actual classes carry independent uniform bits E_C, and all occurrences of a class use the same bit. Define

T_pi(x,E) = sum_{a in V_d*} E_[a,a dot x]_pi,
A_d(pi) = E max_{x in V_d} T_pi(x,E),
B_d = sup_pi A_d(pi)/(2q_d).

Every maximum includes zero and every other evaluation row. There are no restrictions on token identifications. A separated partition has different classes at (a,0) and (a,1) for every a.

For independent fair product sign sequences X,Y on S = {-1,1}^N with its product sigma-algebra, and arbitrary deterministic measurable f,g:S -> N with discrete target, write v(f,g) = P[X_{f(Y)} = Y_{g(X)} = 1] and V_2 = sup_{f,g} v(f,g). Dependence on all coordinates and unbounded output ranges are allowed; no attainment is assumed.

We prove the four requested bounds on B_4 through B_7 and the requested bound on V_2. In fact, an auxiliary rational dimension-eight estimate will be a little stronger than the final decrement requested. No extra theorem is admitted for that estimate.

## 2. The dimension-four base and convention alignment

PMT gives, for every complete partition pi, a separated partition rho of the same J_d with A_d(pi) <= A_d(rho). It also gives equality of the all-partition supremum and the separated supremum. We use these conclusions exactly as admitted.

Fix an arbitrary separated partition rho of J_4. The E4 interface writes its summands as L_(a,b)(x) e_[a,b], where L_(a,b)(x) is the integer bit a dot x + b modulo 2. To align that interface with T_rho, define a partition sigma by assigning (a,b) to the rho-class of (a,1-b). This relabeling of tokens is a bijection on partitions and preserves separation, actual-class identifications, and independent class-bit laws.

For each a and x, L_(a,b)(x) equals 1 at exactly b = 1 + a dot x. At that token, the sigma-class is the rho-class of (a,a dot x). Consequently E4's sum for sigma equals T_rho(x,E) for every x and bit assignment under the corresponding class-bit identification. E4 therefore gives A_4(rho) <= 171/16. Since 2q_4 = 30, PMT yields

B_4 <= (171/16)/30 = 57/160.

This step uses no nonseparated assertion from E4.

## 3. A range-defect transfer identity

Fix an integer d >= 4 and an arbitrary separated partition pi of J_d. Put q = 2^d - 1 and k = 2^(d-1) - 1. Construct a finite graph whose vertices are the actual classes of pi. The edge labelled a has endpoints [a,0]_pi and [a,1]_pi, oriented in that order. Separation makes it loopless. Parallel edges, disconnected components, and any identifications across labels cause no difficulty and are explicitly in the domain of QJD, R3S, and HRP.

For a bit assignment E, define

c_a = (E_[a,0] - E_[a,1])/2,
F_E(x) = sum_{a in V_d*} c_a (-1)^(a dot x),
C(E) = (1/2) sum_{a in V_d*}(E_[a,0] + E_[a,1]).

The elementary identity T_pi(x,E) = C(E) + F_E(x) holds pointwise. Each class bit is fair even when reused, so E C = q/2. Complementing every class bit preserves the joint law and changes F_E to -F_E. Thus E max F_E = - E min F_E, and

A_d(pi) = q/2 + (1/2) E range(F_E).                                      (1)

No independence of the c_a is asserted or used.

Let H vary over all codimension-one linear subspaces of V_d. For each H, restrict pi to the tokens (H minus {0}) times F_2, deleting empty classes. This is a complete separated partition on these tokens with the same independent bits on its remaining distinct actual classes. Choose a linear isomorphism i:F_2^(d-1) -> H. As x varies over V_d, the functionals a -> a dot x restricted to H exhaust its whole dual: extension of a basis of H to a basis of V_d shows surjectivity of restriction. Consequently the evaluation rows on V_d give exactly all the usual evaluation rows on F_2^(d-1) under i, possibly with repetition. Maxima and ranges are unchanged by those repetitions.

Write A_H for the resulting dimension-(d-1) partition expectation and F_{E,H} for the Fourier sum restricted to H minus {0}. Applying the same argument as in (1), now with k labels, gives

A_H = k/2 + (1/2) E range(F_{E,H}) <= 2k B_(d-1),

and hence

E range(F_{E,H}) <= 4k B_(d-1) - k.                                    (2)

There are q hyperplanes: each is the kernel of a unique nonzero linear functional because the scalar field is F_2. Define exactly QJD's defect

R(E) = sum_H range(F_{E,H}) - k range(F_E).

Summing (2), substituting this definition, and dividing by k > 0 gives

E range(F_E) <= q(4 B_(d-1) - 1) - E R/k.

Combining with (1) yields

A_d(pi)/(2q) <= B_(d-1) - E R/(4qk).                                   (3)

In particular, any lower bound E R >= D_d that is uniform over every separated partition implies, by the PMT separated-supremum conclusion,

B_d <= B_(d-1) - D_d/(4qk).                                           (4)

All steps concern actual classes, with their original joint fair-bit law. There is no replacement by independent edge bits, and no supremum needs to be attained.

## 4. Joint probability and mean estimates

For the same graph put A(E) = {a : the endpoints of edge a have different bits} and

tau(E) = min_{t in V_d*} |A(E) intersect t-perp|.

First fix any three-dimensional linear subspace U of V_d. Keep exactly those seven edge objects whose labels lie in U minus {0}; keep the original vertices, allowing isolated ones. Under a linear isomorphism F_2^3 -> U this is precisely an R3S graph. The original vertex bits restricted to this graph still have their independent fair law; no conditioning is performed. Odd cardinality and vector sum zero are preserved by the label isomorphism. R3S therefore gives probability at least 3/16 for an odd zero-sum subset of A(E) intersect U.

This holds for every such U, so SDA with r = 3 and p = 3/16 applies to the random subset A(E), for every d >= 3. All required membership events are measurable (indeed the probability space here is finite). It gives

E tau >= (3/16)(2^d-1)/7 = 3q/112.                                    (5)

Next let d >= 5. HRP applies directly to the graph with all q labelled edges and gives probability at least 1/2 of an odd zero-sum subset S of A(E). On this event, every nonzero t has some a in S with a dot t = 0: otherwise

0 = t dot (sum_{a in S} a) = sum_{a in S} 1 = 1 in F_2,

a contradiction. Thus tau > 0 on that event, and

P(tau > 0) >= 1/2.                                                     (6)

Only this implication is needed; no equality characterization is assumed.

QJD's pointwise conclusion applies for all these graphs and orientations:

R >= alpha_k tau + (1-alpha_k) 1_{tau>0}.

For k >= 2 its defining ratios are nonnegative and at most 1, so 0 <= alpha_k <= 1. Using (5) and (6), for every d >= 5 we obtain the uniform bound

E R >= alpha_k (3q/112) + (1-alpha_k)/2
     = 1/2 + alpha_k (3q/112 - 1/2).                                 (7)

This combines bounds on the same original law and requires no independence or common witness between the two estimates. QJD's own weaker expected-defect conclusion is not being silently strengthened as an admission; (7) is derived here using R3S, SDA, and HRP.

## 5. Dimensions five, six, and seven

For d = 5, q = 31 and k = 15. QJD supplies alpha_15 = 3/14, so (7) gives

D_5 = (3/14)(93/112) + (11/14)/2
    = 279/1568 + 616/1568 = 895/1568.

Since 4qk = 1860,

D_5/(4qk) = 895/(1568*1860) = 179/583296.

Combining (4) with the dimension-four base proves

B_5 <= 57/160 - 179/583296.

For d = 6, q = 63, k = 31, and QJD supplies alpha_31 = 1/6. Equation (7) gives

D_6 = (1/6)(189/112) + (5/6)/2
    = 189/672 + 280/672 = 469/672 = 67/96.

As 4qk = 7812, the decrement is

D_6/(4qk) = 67/(96*7812) = 67/749952.

Thus

B_6 <= 57/160 - 179/583296 - 67/749952.

For d = 7 we compute the required alpha_63 directly from its definition, rather than admit a new value. On each block (h-1)^2 < j <= h^2, ceil(sqrt(j)) = h, and the ratio (h-1)/(j-1) decreases as j increases. For complete blocks ending in a square h^2 this minimum is 1/(h+1). The complete blocks within 2 <= j <= 63 have 2 <= h <= 7, and their smallest minimum is 1/8 at j = 49. The final incomplete block 50 <= j <= 63 has h = 8 and minimum 7/62. Since 7/62 < 1/8 (56 < 62),

alpha_63 = 7/62.

Now q = 127, k = 63, and (7) gives

D_7 = (7/62)(381/112) + (55/62)/2
    = 2667/6944 + 3080/6944 = 5747/6944 = 821/992.

Since 4qk = 32004 and 992*32004 = 31747968, (4) gives

B_7 <= 57/160 - 179/583296 - 67/749952 - 821/31747968.

These are the exact finite outputs requested.

## 6. An auxiliary dimension-eight estimate and the full infinite game

A simple rational lower bound on alpha_127 suffices; its exact value is unnecessary. For every integer 2 <= j <= 127,

(ceil(sqrt(j))-1)/(j-1)
 >= (sqrt(j)-1)/(j-1)
 = 1/(sqrt(j)+1)
 > 1/16,

because j <= 127 < 225 implies sqrt(j)+1 < 16. Consequently alpha_127 >= 1/16. For d = 8 we have q = 255, k = 127, and 3q/112 - 1/2 = 709/112 > 0. Equation (7) therefore gives

E R >= 1/2 + (1/16)(709/112) = 1605/1792.

Equation (4) now proves

B_8 <= B_7 - 1605/(1792*4*255*127)
    = B_7 - 107/(1024*7*17*127).

This decrement is strictly larger than the one requested for the infinite conclusion. Indeed 1605632 = 32768*49, and positive-denominator cross multiplication reduces

107/(1024*7*17*127) > 9/1605632

to

107*32*7 > 9*17*127,

which is 23968 > 19431. Thus

B_8 <= B_7 - 9/1605632.                                                (8)

Finally PMT explicitly states, for every d >= 1 and every deterministic measurable f,g in the entire infinite-product setting, v(f,g) <= V_2 <= B_d. Apply that admitted conclusion at d = 8, then (8) and the bound for B_7. For every such f,g,

v(f,g) <= V_2
 <= 57/160 - 179/583296 - 67/749952 - 821/31747968 - 9/1605632.

This is the exact requested infinite output. The full measurable scope comes from PMT's admitted transfer, not from an unproved finite-prefix approximation or bounded-range restriction. Null-set modifications have no effect as in the stipulated setting. No interchange of an infinite series, no limiting attainment, and no strategy maximizer is used.

## 7. Dependency accounting and limitations

- E4: only its all-separated expectation bound 171/16, with a proved token-convention alignment. All its inherited scope and archival/audit limitations remain in force.
- PMT: only complete-to-separated domination/supremum equality and the universal full-measurable-game inequality V_2 <= B_d. Its decrement and infinite-series conclusions are not needed.
- QJD: its pointwise affine lower bound for R and its exact alpha_15 and alpha_31 values. The alpha_63 value and the alpha_127 lower estimate are derived here.
- R3S: only the universal probability lower bound 3/16, on each restricted three-dimensional labelled graph.
- SDA: only the stated arbitrary-law expectation inequality with r = 3 and p = 3/16.
- HRP: only its universal probability lower bound 1/2 for d >= 5; sharpness witnesses are unused.

The graph construction, row/symmetry identities, hyperplane counting and restriction, transfer inequality (3), event implication, rational arithmetic, and dimension-eight comparison are proved in this document. No other mathematical result is imported. Inherited premise dependency closures are admitted, not re-opened or re-audited.

The conclusions assert no equality classification, lower-bound strategy witness, optimality, or proof or refutation of V_2 = 7/20. The frozen statement's user-supplied background bounds played no role as premises. No conclusion is made about correspondence with, or correctness of, the unseen candidate proof.
