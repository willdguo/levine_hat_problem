# Root global assembly working proof v2

Status: **candidate**. This is a combination of independently matured INCIDENCE, LOCAL_STRUCTURE and PREFIX_EXTENSION families. It is a working assembly, not a frozen final-cadence candidate. Its three new ingredients remain candidate, so no unconditional result here is promoted. No independent-wave credit. S-0001 is unchanged.

## Exact ingredient contracts

The intended final proof uses only the following three new exact claims, once their own cadences have passed:

1. ALL-LOW-CONNECTED-001 v2, CANDIDATES/ALL_LOW_CONNECTED_v2/CLAIM_CONTRACT.md, SHA256 35ec42693af94e92d57e9aaf91cb5f151723d25d17bddc8c3170f5bab647ed2f: connected all-separated rank-four partitions with every actual local score at most5 have A4<=171/16.
2. LHC-1 / LOCAL_HIGH_CATALOGUE_v2, CLAIM_CONTRACT_v2.md, SHA256 1558f7385cdbc4ad7ffb22f9d45f7aee27b554150805d20664ee9e576095333a: complete all-separated rank-three score>5 classification, including all five sharp and nine nonsharp literal orbits under the contract's full GL(3,2)/H/class-renaming action. This stronger claim excludes scores above81/16; no separate admitted rank-three gap is needed.
3. NINE-SEED-EXTENSION-001 v1, CLAIM_CONTRACT_v1.md, SHA256 e9f999fca7449aacb816b2e50bab31769cdb69bec8df3eb631764075c3b9554c: every all-separated extension of each of the nine literal seeds on frequencies1,...,7 has A4<=171/16, without hypotheses on other planes, connectedness or a smaller final-class cutoff.

Existing independently audited ingredients are COMPONENT-AVERAGING-001 v1, ATTAINMENT-001 v1, SRC-SELECTED, SRC-CATALOG, SRC-SLE14 and the supplied balanced-matrix reduction. Their exact versions and statuses remain in P-0007. A final frozen claim contract must name their exact original contracts and retain their actual statements in its promoted-dependency bundle; this working file cannot substitute for that bundle.

## 1. Ambient frequency transport preserves the full score

Let pi have original class function c. For any invertible linear map T:F2^4->F2^4 define c_T(Ta,b)=c(a,b). Keep the same original class bits. For every row y,

    f_(pi_T,e)(y) = f_(pi,e)(T^t y),

since (Ta) dot y=a dot(T^t y). The bijection y->T^t y permutes all16 rows, so the maximum and its expectation are unchanged. Token transport is bijective; class sizes, class identity and separation are preserved. Any given linear isomorphism from a three-dimensional frequency subspace to H0=span(e1,e2,e3) extends to such a T by choosing one basis vector outside each subspace and mapping the resulting two ambient bases.

## 2. The entire local endpoint-mask group has ambient lifts

Write F=F2^3, indexed by its seven nonzero vectors. The map K:F2^7->F, K(q)=sum_(a!=0) q_a a, is surjective because the three coordinate vectors occur among its columns. Hence ker K has dimension4.

For each t in F, the evaluation word h_t=(a dot t)_(a!=0) belongs to ker K. For t=0 this is immediate. For t!=0, its support is the four-element affine plane {a:a dot t=1}; its vector sum is zero. Indeed, write it as a0+span(u,v), so the four terms sum to4a0+2u+2v=0 over F2. The map t->h_t is injective, because its values on the three coordinate vectors determine t. Its image therefore has dimension3. Every nonzero h_t has weight4.

The all-one word j lies in ker K since each coordinate is1 at exactly four of the seven nonzero vectors. It has weight7, so it is not among the evaluation words. Thus

    ker K = { h_t + epsilon j : t in F, epsilon in F2 }.

This identifies every allowed local mask in LHC-1, not just a generating subset tested on examples. The decomposition is exact and unique.

For an evaluation mask on an arbitrary hyperplane H, extend its defining linear functional to the ambient frequency space by extending a basis. Every ambient linear functional has the form a->a dot s for some s in F2^4. Swap the two endpoints globally at precisely those frequencies for which a dot s=1. If c_s(a,b)=c(a,b+a dot s), then after substituting b'=b+a dot s in the original score sum,

    f_(pi_s,e)(x)=f_(pi,e)(x+s).

Thus this operation preserves every assignment's maximum, including the zero row via the full row permutation.

For the remaining local constant-one mask, reverse every global complementary pair. Define c_R(a,b)=c(a,b+1). For the original assignment e put B(e)=sum_(a!=0,b) e_(c(a,b)), with repeated class occurrences counted as actual tokens. Since L_(a,b+1)(x)=1-L_(a,b)(x),

    f_(pi_R,e)(x)=B(e)-f_(pi,e)(x).

Also sum_(a!=0,b) L_(a,b)(x)=15 at every row, whence

    f_(pi,1-e)(x)=15-f_(pi,e)(x).

It follows that

    max_x f_(pi_R,e)(x)=max_x f_(pi,1-e)(x)+B(e)-15.

The original full class-bit distribution is invariant under e->1-e. Each of the thirty token occurrences has bit expectation1/2, regardless of repeated classes, so E B=15. Averaging proves A4(pi_R)=A4(pi). This is an expectation identity, not an assertion that complemented assignments have identical maxima or losses. Global reversal is a token bijection and preserves separation, class identities and nonemptiness.

Combining the two operations lifts every permitted local mask. Their effects outside H need not be fixed: the extension theorem allows every outside pair pattern subject only to separation. No arbitrary ambient XOR-zero mask is assumed score-preserving.

## 3. A high nonsharp local restriction produces a literal seed extension

Let pi be any connected all-separated rank-four partition and suppose it has no sharp restriction but some actual local score>5. Apply a linear ambient map carrying that hyperplane to H0. The original restriction and all its surviving classes are transported as actual token equivalences. LHC-1 says the resulting local partition is in one of its nine nonsharp orbits: the stronger classification excludes every score>5 except the five sharp and nine nonsharp types, and sharpness here is the literal numerical equality81/16.

Orbit membership supplies a linear map in GL(3,2), an allowed mask and a bijective renaming of the surviving local classes that carries the whole fourteen-token partition to one of the nine displayed seeds. Every inverse action has the same allowed form: the kernel of the frequency-XOR map is invariant under invertible linear frequency transport. Hence the direction used to describe membership does not restrict this transport-to-seed statement.

Extend the local linear map by an ambient basis map and lift its accompanying endpoint mask by Section2, applying the mask before or after the map as dictated by the stated action. Rename the actual global classes appearing locally consistently with the seed and assign distinct fresh names to all remaining global classes. A local class renaming is an injective map of distinct original classes; it does not merge two global classes or split one. These operations yield an all-separated global partition whose restriction to H0 is exactly the literal seed partition. Its A4 is unchanged.

If the seed has r classes, at most16 additional classes can appear because precisely16 tokens lie outside H0. Thus this object belongs to the entire domain of the corresponding NINE-SEED-EXTENSION theorem, including all class counts it could have. That theorem yields its score<=171/16 and therefore the same bound for pi. No assumption about other planes after transport, any orbit cardinality-based identification, or any new compatibility statement is needed.

## 4. Connected leaves exhaust all global cases after averaging

For any connected all-separated partition, connectedness of its15-edge class graph implies C<=16: a connected graph on C vertices contains a spanning tree with C-1 edges. It also has C>=2 by separation. Exactly the following alternatives cover it.

If a restriction is sharp, SRC-CATALOG identifies that actual restriction with the selected catalogue and SRC-SELECTED gives A4<=171/16. Otherwise, if all15 local scores<=5, ALL-LOW-CONNECTED-001 applies with its precise class-count/graph/local hypotheses. Otherwise, Section3 supplies the same bound. These are exhaustive alternatives on actual restrictions, not independently chosen local partitions.

For an arbitrary all-separated partition, COMPONENT-AVERAGING-001 expresses its A4 as a finite rational convex combination of scores of connected all-separated partitions. Apply the preceding exhaustive bound to each leaf and average. No sharpness or local<=5 hypothesis is asserted to survive this reduction. Consequently every all-separated partition satisfies A4<=171/16, and in particular the unchanged none-sharp target does.

Any partition not all-separated has at most14 separated pairs and is bounded by SRC-SLE14. Thus every partition of all30 tokens satisfies the same bound. ATTAINMENT-001's exact six-class partition gives A4=171/16, proving equality of the optimum. Finally the supplied balanced-matrix reduction gives V2<=A4(P4)/30=57/160.

## Verification boundary

Sections1–4 are a complete assembly conditional on the exact ingredients above, all with explicitly identified scopes. The new ingredient claims are still candidate, so this entire working assembly has status candidate. It must not be sent to any current hostile or proof-blind reconstruction role. Once every ingredient is promoted, create a new final candidate with exact promoted-dependency statements, freeze a theorem-only claim contract and generic three-hint brief, and run the full new cadence. No state/goal completion before that final promotion. Outside review of new promotions has not run.
