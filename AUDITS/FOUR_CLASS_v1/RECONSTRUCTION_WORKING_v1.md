# FOUR-CLASS-001 proof-blind reconstruction working record v1

Role: independent reconstruction from the immutable contract and strategy brief. This is an argument-development record, not a verdict on any unseen proof and not a campaign promotion.

Actual mathematical inputs read, and only these:

- `STATEMENT.md`, fixed statement S-0001.
- `CANDIDATES/FOUR_CLASS_v1/CLAIM_CONTRACT_v1.md`.
- `CANDIDATES/FOUR_CLASS_v1/PREAUDIT_BRIEF_v1.md`.

Input SHA-256 hashes:

- `STATEMENT.md`: `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- `CANDIDATES/FOUR_CLASS_v1/CLAIM_CONTRACT_v1.md`: `d582c78554b07e9017e67e38d0f3ad798c68ce655de9feb6343c15f72575a045`.
- `CANDIDATES/FOUR_CLASS_v1/PREAUDIT_BRIEF_v1.md`: `b12739e6be59f4692df380cca6a8bbfac709e57984bbfad51c330c2ec04aebba`.

No candidate proof, audit, route, registry, source package, other conversation, or failed-result record has been read. No executable mathematical computation, web access, or subagent is used. Promoted mathematical dependencies: none.

## Initial derivation

Name the four classes 1,2,3,4. Put `chi_a(x)=(-1)^(a dot x)`. For a class c let `n_c` be its token count and `f_c(x)=sum_((a,b) in c) (-1)^b chi_a(x)`. Then the integer-valued score of class c is `(n_c-f_c(x))/2`. Every frequency occurs twice with opposite signs, so `sum_c f_c=0`; every `f_c` has zero average over all sixteen rows. For a subset S of selected classes, its row maximum is `(n_S-min_x f_S(x))/2`, where `f_S=sum_(c in S) f_c`.

Complementary subsets have `f_(S complement)=-f_S`. Consequently their two maxima sum to `15+range(f_S)/2`. Hence `A_4=15/2+(sum_S range(f_S))/32`, where S runs over four singleton subsets and three complementary representatives of size two. The required bound is `sum_S range(f_S)<=102`.

For `r(S)=range(f_S)/2`, row differences show `r(S)<=min(m(S),8)`, where `m(S)` counts frequencies whose endpoints cross S. Indeed, only the eight frequencies with `a dot (x+y)=1` can contribute to a difference. Thus the target is `sum_S r(S)<=51`. Singletons have total crossing count 30, while each doubleton range contributes at most 8, giving only 54 immediately. A three-unit improvement remains necessary.

## Completed derivation

Choose singleton maximum/minimum rows p_c,q_c and z_c=p_c+q_c. Each endpoint contributes 1 to the singleton defect D if `a dot z_c=0`, zero if it is active and sign-aligned at p_c, and 2 if it is active but sign-misaligned. For `T(a)=(a dot z_c)_(c=1)^4`, a zero-weight image costs two, and a weight-one image costs at least one. Rank/kernel counting proves D>=2. Equality D=2 forces image(T) to be the full even-weight hyperplane of F_2^4, with kernel `{0,a_0}` and sole relation `z_1+z_2+z_3+z_4=0`. All endpoint defects are exhausted by a_0, so all other incidences are active and sign-aligned. Each weight-two image `e_i+e_j` therefore gives exactly two frequencies, both assigned to edge ij.

If any doubleton ij has r(ij)=8, its maximizing/minimizing row difference must annihilate the four forced frequencies internal to ij and its complement. Those frequencies span a three-dimensional space with annihilator `span(z_i+z_j)`, so the difference is z_i+z_j. Its eight active frequencies are the forced crossing frequencies. Their sign alignment with singleton maximum rows implies `p_i+p_j in span(z_i,z_j)`; the forced internal ij edge and opposite endpoint signs sharpen this to `p_i+p_j in {z_i,z_j}`.

If all three complementary doubleton ranges were8, this relation would hold on every class pair. The three pairs among 1,2,3 would sum to zero on the p side but select three elements from the independent vectors z_1,z_2,z_3, which cannot sum to zero. Thus D=2 entails a doubleton deficit of at least1. If D>=3, no further deficit is needed. In all cases the seven half-ranges sum to at most51, proving A4<=171/16.

The full argument with every equality implication expanded has been frozen as `RECONSTRUCTION_v1.md`. No additional mathematical file inputs were used. This reconstruction does not compare against an unseen proof and does not confer any audit or promotion status.
