# FOUR-CLASS-001 independent reconstruction v1

This is a complete argument reconstructed from the claim contract and its strategy brief. It is not a verdict on an unseen candidate proof. It establishes only the four-class supporting claim; it asserts no campaign resolution, class-count reduction, attainment, or status promotion.

## Frozen actual-input manifest

The only mathematical files read were:

1. `STATEMENT.md`, fixed statement S-0001, SHA-256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
2. `CANDIDATES/FOUR_CLASS_v1/CLAIM_CONTRACT_v1.md`, SHA-256 `d582c78554b07e9017e67e38d0f3ad798c68ce655de9feb6343c15f72575a045`.
3. `CANDIDATES/FOUR_CLASS_v1/PREAUDIT_BRIEF_v1.md`, SHA-256 `b12739e6be59f4692df380cca6a8bbfac709e57984bbfad51c330c2ec04aebba`.

The operational role instruction required proof-blind reconstruction, these three inputs only, and proof-only work. No candidate proof, audit, route, registry, FAILED record, source package, other conversation, or other mathematical input was accessed. No executable mathematical computation, web access, or subagent was used. The working record was created immediately after reading and hashing the authorized inputs.

Promoted mathematical dependencies: none. The argument below proves its specialized inequalities and equality implications. Its elementary tools are finite sums, finite maxima, characters of a binary vector space, rank and kernel dimension, and the nondegeneracy of the usual dot product over F_2.

## Claim

Let pi partition the thirty labelled tokens `(a,b)`, where `a` is a nonzero vector of `V=F_2^4` and `b in F_2`, into exactly four nonempty classes. Suppose the two tokens at every frequency a lie in distinct classes. With the sixteen rows and four independent fair class bits prescribed in S-0001,

`A_4(pi) <= 171/16`.

## 1. Exact reduction to seven ranges

Label the four classes by 1,2,3,4. Write `chi_a(x)=(-1)^(a dot x)`. The token `(a,b)` contributes the sign `s=(-1)^b` to its class. Thus each nonzero frequency a is an edge between its two distinct endpoint classes; its endpoint signs are opposite. Parallel edges and disconnected graphs are permitted throughout.

For each class c define its size `n_c` and the function

`f_c(x)=sum_((a,b) in class c) (-1)^b chi_a(x)`.

For a subset S of classes put `n_S=sum_(c in S) n_c` and `f_S=sum_(c in S) f_c`. Since `L_(a,b)(x)=(1-(-1)^b chi_a(x))/2`, the largest score when exactly the classes in S have bit 1 is

`M(S)=(n_S-min_x f_S(x))/2`.

Each frequency has opposite endpoint signs, so `sum_c f_c=0` and `sum_c n_c=30`. Therefore

`M(S)+M(S^c)=15+(max_x f_S(x)-min_x f_S(x))/2`.

Define `r(S)=(max f_S-min f_S)/2`; then `r(S)=r(S^c)`. Let

`Q={{1},{2},{3},{4},{1,2},{1,3},{1,4}}`.

Pairing the sixteen equally likely class-bit subsets by complementation, with the empty/full pair contributing 15, gives the exact identity

`A_4(pi)=15/2+(1/16) sum_(S in Q) r(S)`.                 (1)

No independence between row maxima or different subsets is used.

For any S, internal edges cancel in f_S. Every edge crossing the class cut `(S,S^c)` contributes one coefficient `s_(a,S) in {+1,-1}`. If rows p,q differ by `w=p+q`, then

`(f_S(p)-f_S(q))/2 = sum_(a crossing S, a dot w=1) s_(a,S) chi_a(p)`.   (2)

When w is nonzero, precisely eight frequencies satisfy `a dot w=1`: a nonzero binary linear functional on a four-dimensional space has a kernel of size eight and a complementary fiber of size eight. All frequencies in the latter fiber are nonzero. When w is zero, the difference vanishes. Consequently

`0 <= r(S) <= 8`, and `r(S)` is an integer.              (3)

Integrality also follows directly from (2). Moreover, `r({c})<=n_c`.

Set

`D=30-sum_(c=1)^4 r({c})`,

`E=24-r({1,2})-r({1,3})-r({1,4})`.

Both are nonnegative integers. By (1), it suffices to prove `D+E>=3`.

## 2. The singleton defect is at least two

For each class c choose a maximizing row p_c and a minimizing row q_c of f_c, and put `z_c=p_c+q_c`. Formula (2) gives

`r({c})=sum_(a incident to c, a dot z_c=1) s_(a,c) chi_a(p_c)`.

An incident frequency contributes the following amount to `n_c-r({c})`:

- 1 if `a dot z_c=0`;
- 0 if `a dot z_c=1` and `s_(a,c) chi_a(p_c)=+1`;
- 2 if `a dot z_c=1` and `s_(a,c) chi_a(p_c)=-1`.

All these contributions are nonnegative. Define the linear map

`T: V -> F_2^4,  T(a)=(a dot z_1,a dot z_2,a dot z_3,a dot z_4)`.

If T(a) has weight zero, the two endpoint incidences together contribute 2 to D. If T(a) has weight one, at most one of the distinct endpoint classes can be at its sole 1 coordinate, so these incidences contribute at least 1. Hence, writing N_j for the number of nonzero frequencies with `weight(T(a))=j`,

`D >= 2N_0+N_1`.                                      (4)

Let the rank of T be t. Each image vector has exactly `2^(4-t)` preimages, so `N_0=2^(4-t)-1`. The possibilities are as follows.

- If `t<=2`, then `2N_0>=6`.
- If `t=4`, all four weight-one vectors are in the image and each has one preimage, so `N_1=4`.
- If `t=3`, the image is a hyperplane `{v:h dot v=0}` for some nonzero `h in F_2^4`. Here `N_0=1`. A unit vector is in the image exactly at a zero coordinate of h, and each such vector has two preimages. Thus `2N_0+N_1=2+2(number of zero coordinates of h)`.

It follows that `D>=2`. Moreover, if `D=2`, T has rank three and

`image(T)={v:v_1+v_2+v_3+v_4=0}`.                      (5)

In this case

`z_1+z_2+z_3+z_4=0`,                                 (6)

and this is the only nonzero linear relation among the four z_c. In particular, any three z_c are linearly independent, and every z_c and every pair sum of distinct z_c is nonzero. To justify the relation statement explicitly, the kernel of the map `lambda -> sum_c lambda_c z_c` is the orthogonal complement of image(T); by (5) this kernel consists of zero and `(1,1,1,1)`.

If `D>=3`, the desired result follows already from `E>=0`. It remains to treat `D=2`.

## 3. What equality D=2 forces

Assume `D=2`. The kernel of T is `{0,a_0}` for a unique nonzero frequency a_0. Its two endpoint incidences contribute exactly 2 to D. Since all incidence contributions above are nonnegative, every incidence at every other frequency must contribute zero. Thus, whenever `a!=a_0` is incident to class c,

`a dot z_c=1` and `s_(a,c) chi_a(p_c)=+1`.              (7)

For each unordered class pair `{i,j}`, let

`F_ij={a:T(a)=e_i+e_j}`,

where e_i are the coordinate unit vectors of F_2^4. By (5), each F_ij consists of precisely two frequencies differing by a_0. By (7), their endpoints must be exactly i and j. These six sets supply twelve forced frequencies. The other nonzero frequencies are a_0 and the two preimages of `(1,1,1,1)`. Their endpoint assignments need not be specified.

For every `a in F_ij`, the opposite endpoint signs and (7) imply

`a dot (p_i+p_j)=1`.                                 (8)

Indeed, multiplying the two sign equations in (7) yields `chi_a(p_i+p_j)=-1`.

## 4. A maximal doubleton range forces a relation between its two singleton rows

Continue to assume `D=2`. We prove that for any distinct i,j,

`r({i,j})=8  ==>  p_i+p_j is either z_i or z_j`.        (9)

Write `{k,l}` for the complementary class pair. Choose maximizing and minimizing rows p,q for `f_{i,j}` and put `w=p+q`. Since the half-range is eight, w is nonzero. Formula (2) expresses eight as a sum of at most eight terms, each at most one. Equality therefore requires every frequency with `a dot w=1` to cross the cut `{i,j}|{k,l}`, and every such summand to be +1. In particular, every noncrossing frequency satisfies `a dot w=0`.

All four frequencies in `F_ij union F_kl` are noncrossing. They span a three-dimensional subspace: choose `a in F_ij` and `b in F_kl`; their union spans `a,b,a_0`, and these are independent, since T(a) and T(b) are distinct nonzero independent vectors and a_0 is a nonzero kernel vector. The nonzero vector `z_i+z_j` is orthogonal to all four frequencies. Thus their annihilator is exactly `span(z_i+z_j)`, and

`w=z_i+z_j`.                                         (10)

For any frequency a, condition `a dot w=1` now means `T(a)_i+T(a)_j=1`. Among the even-weight vectors in (5), these are exactly `e_i+e_k`, `e_i+e_l`, `e_j+e_k`, and `e_j+e_l`. Consequently the eight contributing frequencies are exactly

`F_ik union F_il union F_jk union F_jl`.

For `a in F_ik union F_il`, its cut coefficient is its coefficient at endpoint i. Equality in (2) and equation (7) then imply

`s_(a,i) chi_a(p)=s_(a,i) chi_a(p_i)=+1`,

so `a dot (p+p_i)=0`. The four frequencies in `F_ik union F_il` span a three-dimensional subspace: two representatives have independent nonzero T-images, and their pairwise lifts supply a_0. They are all orthogonal to z_j. Their annihilator is therefore `span(z_j)`, giving

`p+p_i=alpha z_j` for some `alpha in F_2`.

The same argument with i and j exchanged gives

`p+p_j=beta z_i` for some `beta in F_2`.

Hence `p_i+p_j=alpha z_j+beta z_i`. Apply (8) to any `a in F_ij`. Since `a dot z_i=a dot z_j=1`, it gives `alpha+beta=1`. This proves (9).

## 5. The three doubleton ranges cannot all be maximal

Suppose `E=0`. By (3), all three of `r({1,2})`, `r({1,3})`, and `r({1,4})` equal eight. Complementary subsets have equal ranges, so `r({i,j})=8` for all six unordered class pairs. Applying (9) to the three pairs among classes 1,2,3 gives

`p_1+p_2 in {z_1,z_2}`,

`p_1+p_3 in {z_1,z_3}`,

`p_2+p_3 in {z_2,z_3}`.

The left-hand sides sum to zero. The right-hand sides select three vectors, with repetition allowed, from the independent vectors z_1,z_2,z_3. Their sum cannot be zero: a zero sum of independent binary vectors requires each selected vector to appear an even number of times, whereas the total number of selections is three. This contradiction shows `E!=0`. Since E is a nonnegative integer, `E>=1` when `D=2`.

We have proved `D+E>=3` in every case. Therefore

`sum_(S in Q) r(S)=54-D-E<=51`.

Substituting in (1) yields

`A_4(pi)<=15/2+51/16=171/16`.

This completes the reconstruction of the exact four-class contract. No sharpness assumption or restricted graph structure entered the proof.

## Dependency closure and scope

All specialized steps are proved above: the seven-range identity, the half-range upper bound, the two-unit singleton deficit, its rank-three equality structure, and the doubleton equality incompatibility. The catalog, prior cases, source papers, and infinite-game reduction mentioned in S-0001 are not used. The argument does not claim an attaining four-class partition or extend to other class counts. It requires ordinary review before any status change; cross-family review has not run as part of this reconstruction.
