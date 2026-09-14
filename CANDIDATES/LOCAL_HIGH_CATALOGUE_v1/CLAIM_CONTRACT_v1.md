# Local high catalogue — claim contract v1

Claim identifier: **LHC-1**. Mathematical status: **candidate**. This contract states the complete assertion submitted for checking. It does not claim verifier-backed, promoted or independently audited status, or any rank-four upper bound.

## Exact domain and objective

Let F=F_2^3, with vectors encoded as 0,...,7 in low-bit-first order. All additions of vectors or bits below are modulo two. The token set is (F\{0}) times F_2, containing fourteen distinct labelled tokens (a,b). A partition rho is an arbitrary partition of these tokens into C nonempty classes; class map c(a,b) records its classes. Separation is the condition c(a,0)!=c(a,1) for each a=1,...,7. Thus 2<=C<=14. Class-size, connectivity or simplicity assumptions beyond separation are forbidden.

Each class v has one independent fair bit e_v, shared by all its tokens. For every row x in F, including zero, let L_(a,b)(x) be the integer zero or one equal to a dot x+b modulo two. Define

    A3(rho)=2^(-C) sum_(e in {0,1}^C) max_(x in F)
                 sum_(a=1,...,7; b=0,1) e_(c(a,b)) L_(a,b)(x).

All class assignments, including zero, are required. A score comparison is exact rational arithmetic. The score 81/16 defines sharpness literally.

Canonical token order is (1,0),(1,1),...,(7,0),(7,1). Canonicalization means replacing actual class names by 0,1,... at their first appearance in this order. Equality of canonical fourteen-entry tuples is equality of the labelled partitions up to class names.

For q in {0,...,127}, q_a is bit a-1. Put H={q: XOR_(a:q_a=1) a=0}; equivalently

    H={0,7,25,30,42,45,51,52,75,76,82,85,97,102,120,127}.

For M in GL(3,2), the action with mask q is c'(Ma,b)=c(a,b+q_a). Linear transport leaves the constant b unchanged except for the explicitly stated mask. Equivalence means these actions for M in GL(3,2), q in H, and arbitrary bijective class renaming. There are 168 linear maps. The entire partition is transformed at once; shared classes or individual overlaps are never independently renamed or reoriented. The correctness of the mask list, score preservation and full action coverage are obligations of this claim, not assumptions supplied by the contract.

An ordered pair uv denotes exactly (c(a,0),c(a,1))=(u,v). These pairs must not be sorted.

## Universally quantified assertion

For **every** separated partition rho in the domain, 5<A3(rho)<81/16 if and only if rho is equivalent to exactly one seed in the following table. All nine displayed seeds attain their stated exact original scores, and their equivalence orbits are pairwise disjoint with the stated numbers of distinct canonical tuples at fixed frequency labels and constants.

| Seed | Ordered endpoint pairs at frequencies 1,...,7 | Exact score | Orbit size |
|---|---|---|---:|
| M1 | (01,01,02,03,04,31,41) | 161/32 | 1344 |
| M2 | (01,01,02,03,13,43,23) | 161/32 | 2688 |
| M3 | (01,01,02,03,31,41,04) | 161/32 | 1344 |
| M4 | (01,01,23,02,12,13,42) | 161/32 | 2688 |
| M5 | (01,02,03,04,12,24,34) | 161/32 | 2688 |
| M6 | (01,02,12,03,13,24,04) | 161/32 | 2688 |
| N3 | (01,02,03,04,14,24,35) | 161/32 | 1344 |
| N7 | (01,02,35,04,14,24,03) | 161/32 | 1344 |
| U | (01,02,12,03,14,15,06) | 321/64 | 1344 |

The stronger submitted assertion is that every separated rho with A3>5 lies either in this nine-orbit union or in exactly one of the following five orbits, each of score 81/16:

| Ordered representative | Orbit size |
|---|---:|
| (01,01,02,03,13,13,03) | 672 |
| (01,01,23,02,12,13,03) | 1344 |
| (01,01,23,04,14,14,04) | 112 |
| (01,02,03,04,14,24,34) | 448 |
| (01,02,03,04,14,24,54) | 1344 |

Thus the whole score-above-five universe contains precisely 21392 canonical tuples: 3920 at 81/16, 16128 at 161/32 and 1344 at 321/64. The nonsharp union contains 17472. No other score above five is permitted by the submitted assertion. This covers A3>81/16 as an empty case, rather than presupposing a separate local upper bound.

The sharp union must also equal the following literal S-0001 catalogue, generated independently from its definition. Start with

    T0=(01,01,23,02,12,13,03), T1=(01,01,02,03,13,13,03),
    T2=(01,01,23,04,14,14,04), T3=(01,02,03,04,14,24,34),
    T4=(01,02,03,04,14,24,45).

For T0,T1,T2 take exactly q with par(q&75)=par(q&51)=0. For T3 take exactly par(q&75)=par(q&45)=par(q&30)=0. For T4 take exactly par(q&75)=1 and par(q&45)=par(q&30)=0. Apply each such mask, then every GL frequency transport, then canonicalize actual classes. Here par is parity of set bits and & is bitwise AND. The five generated sets must be disjoint, have respective cardinalities 1344,672,112,448,1344, and equal the entire 81/16 union. The unswapped T4 is not silently substituted for an allowed sharp orientation.

## Required coverage and exact output

Every loopless seven-edge frequency-labelled class graph with no isolated vertices through fourteen vertices is in scope. Let k be its number of components and beta=7-C+k. A proof using the beta>=3/beta<=2 branches must justify their exhaustiveness and any smaller bound used in a branch. It must justify raw recursion coverage, the graph-isomorphism quotient, every inequality used to discard an object, all endpoint-orientation reductions including disconnected component gauges, all original score computations, and all fixed-frequency GL/orbit expansions. Both directions of the classification, seed identification and attainment, and orbit disjointness are required.

The computational result must be backed by complete named mathematical sources, runners, plans, successful output certificates, and exact output comparisons. Required retained output is the full fourteen-token tuple for every member, its exact rational score and orbit identity, plus the classifier representatives' actual graph, endpoint mask, full orientation basis, original numerator and denominator and consistently labelled seven line overlaps. Each overlap is the tuple's restriction to the six tokens at a,b,a XOR b for a<b<a XOR b, retaining the common class symbols. Completeness cannot be replaced by sampling, graph invariants, degree data, a histogram alone, or independently chosen overlap names.

The submitted existing evidence comprises 1001 high-cycle records, 336 low-cycle records and their complete 21392-member union. Its full byte identities and the exact successfully inspected source/output/certificate chain are in `INPUT_MANIFEST_v1.md` and Section 8 of `CANDIDATE_PROOF_v1.md`. The existing sources are not promoted lemmas: correctness of their reductions and complete execution/output remains part of the submitted proof obligation. Reproduction, if undertaken by a verifier, must be a separately authorized named run, never an unregistered execution or overwrite of these frozen outputs.

## Dependencies, limits and package boundaries

Foundational input is S-0001's rank-three definition, bit/row conventions and literal sharp-catalogue definition. The computational evidence used is exactly the W4 high-cycle classifier source v1, successful runner v2, plans v1/v2, successful certificate/log/summary/witnesses v2; the W5 low-cycle source/runner/plan/certificate/log/summary/witnesses v1; and the W5 complete-local-orbits source/runner/plan/certificate/log/summary/members v1, all under `EVIDENCE/LOCAL_STRUCTURE` and pinned in the manifest. The assembly brief and the allowed W4/W5 deliverables/input manifests are provenance and source-discovery inputs.

No promoted auxiliary dependency is assumed. In particular, no W3 specialized range table, prior numerical gap theorem, specialized graph exclusion, W5 supplementary analytic U calculation, other-route assertion, public reference, global gluing assertion or rank-four estimate is a premise. The W4 certificate does not bind a plan or binary digest; the separately recorded plan digests must not be misrepresented as fields of that certificate. The W5 certificate's binary digest is historical evidence and was not freshly checked in this assembly. No new mathematical execution, verification or promotion is claimed.

This contract asserts no classification at score at most five, no global profile compatibility theorem, no bound on A4, and no resolution of S-0001. The companion proof and manifest are immutable upon the package's announced freeze; a correction requires a new version. The companion preaudit brief contains only generic strategy hints and supplies no additional mathematical premise.

