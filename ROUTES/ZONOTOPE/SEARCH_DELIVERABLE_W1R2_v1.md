# ZONOTOPE first-wave bounded deliverable — Z-W1R2-0001-v1

Status: **self-audited** for the explicit lemmas and construction below; not verifier-backed, promoted, or independently audited. The full S-0001 target remains unresolved. This is a continuation of IW1-ZONOTOPE-0001 after interruption, not a new wave. This finished version is immutable.

## Exact claim proved and scope

For every d >= 2, the maximum of A_d over all-separated partitions with exactly three classes is

    (2^d-1)/2 + 3*2^(d-4).                         (T3)

For every d >= 1, the maximum over all-separated partitions with exactly two classes is

    (2^d-1)/2 + 2^(d-3).                           (T2)

Consequently every all-separated rank-four partition with at most three classes has A_4 <= 21/2 = 168/16 < 171/16. Such partitions automatically have all fifteen rank-three restrictions nonsharp because the fixed sharp catalog uses at least four classes. These results handle only a special class-count range; they are not campaign success.

## 1. Normalization derived from the original independent bits

Let N=2^d-1 and chi_a(x)=(-1)^(a dot x). For each original class c let n_c be its number of tokens and put

    B_(c,a) = 1_{(a,0) in c} - 1_{(a,1) in c},
    q_c(x) = sum_(a != 0) B_(c,a) chi_a(x).

The total contribution of its tokens in row x is (n_c-q_c(x))/2. The sum over all classes of q_c is zero, and the sum of n_c is 2N. Write e_c=(1+epsilon_c)/2, where the epsilon_c are the original independent fair signs. Then the row score is

    N/2 + (1/4) sum_c n_c epsilon_c
        - (1/4) sum_c epsilon_c q_c(x).

The scalar middle term has expectation zero. Simultaneously reversing all independent signs preserves their joint law. Therefore, with F(x)=sum_c epsilon_c q_c(x),

    A_d = N/2 + (1/4) E max_x F(x).                (1)

No class identity is changed; all 2^d rows including zero are retained. This derivation is supplied here to avoid promoting the earlier kill deliverable by citation.

## 2. Uniform range lemma for every class cut

For any subset S of the original classes let Q_S=sum_(c in S) q_c. Each Fourier coefficient of Q_S belongs to {-1,0,1}: it is +1 when the b=0 endpoint alone belongs to S, -1 when the b=1 endpoint alone belongs to S, and zero otherwise. Write these coefficients beta_a.

For distinct rows x,y, set z=x+y != 0. Since chi_a(y)=chi_a(x)(-1)^(a dot z),

    Q_S(x)-Q_S(y)
      = 2 sum_(a dot z=1) beta_a chi_a(x).

There are exactly 2^(d-1) frequencies with a dot z=1: a nonzero linear functional on F_2^d has two fibers of equal size, and zero is not in this fiber. Every summand is at most one. Thus Q_S(x)-Q_S(y) <= 2^d for all distinct x,y; for equal rows it is zero. Taking the maximum and minimum over the finite complete row set gives

    range(Q_S) := max_x Q_S(x)-min_x Q_S(x) <= 2^d. (2)

This proof permits all endpoint orientations, multiple frequencies with the same class endpoints, and disconnected class graphs.

## 3. Exact three-class upper bound

Suppose the three nonempty classes are 1,2,3. Since q_1+q_2+q_3=0, the two sign assignments with all signs equal have F=0. The other six assignments form three pairs: the assignments whose exceptional sign is in class c give F=2q_c and F=-2q_c. Each of the eight assignments has probability 1/8 by the full product law. It follows exactly that

    E max_x F(x)
      = (1/8) sum_(c=1)^3 [max_x(2q_c(x))+max_x(-2q_c(x))]
      = (1/4) sum_(c=1)^3 range(q_c)
      <= 3*2^(d-2).                               (3)

Substitution in (1) proves the upper bound in (T3). At d=4, E max F <=12 and A_4 <=15/2+3=21/2.

## 4. Explicit equality construction for three classes

For d>=2, choose coordinate basis e_1,...,e_d and, for every nonzero frequency a=(a_1,...,a_d), assign the ordered endpoint classes as follows:

| (a_1,a_2) | class of (a,0), class of (a,1) |
|---|---|
| (0,0) | (1,2) |
| (1,0) | (1,3) |
| (0,1) | (2,3) |
| (1,1) | (1,2) |

The zero frequency is omitted, as required. Each of the three classes is nonempty because the frequency fibers (1,0), (0,1), and (1,1) are nonempty. Every displayed endpoint pair uses distinct classes, so the partition is all separated.

For q_1, compare x=0 with y=e_1. The differing frequencies are exactly a_1=1, and at all of them B_(1,a)=+1. Hence q_1(0)-q_1(e_1)=2*2^(d-1)=2^d.

For q_2, compare x=e_1 with y=e_1+e_2. The differing frequencies have a_2=1. When a_1=0 the endpoint pair is (2,3), so B_(2,a)=+1 and chi_a(e_1)=+1. When a_1=1 the endpoint pair is (1,2), so B_(2,a)=-1 and chi_a(e_1)=-1. In both cases B_(2,a)chi_a(e_1)=+1. Therefore q_2(e_1)-q_2(e_1+e_2)=2^d.

For q_3, compare x=e_1+e_2 with y=0. The differing frequencies have a_1+a_2=1. Their endpoint pairs are (1,3) or (2,3), so B_(3,a)=-1 and chi_a(e_1+e_2)=-1. Again the products all equal +1, giving q_3(e_1+e_2)-q_3(0)=2^d.

The upper bound (2) shows that all three ranges are exactly 2^d. Equation (3), which averages every class-sign assignment, now proves equality in (T3).

At d=4 every induced rank-three partition of this example has at most three classes. All five fixed templates in S-0001 have at least four nonempty classes. The allowed endpoint swaps, invertible frequency permutations, and canonical class renaming preserve the number of nonempty classes. No induced partition with at most three classes can equal a catalog member. Thus the example meets every none-sharp hypothesis, but its value 168/16 is below the target and is not a refutation.

## 5. Exact two-class upper bound and equality

If C=2 then q_2=-q_1. Of the four equally likely independent sign assignments two have F=0 and the other two have F=+2q_1 or -2q_1. Consequently

    E max F = (1/2) range(q_1) <= 2^(d-1).

Equation (1) gives (T2). For equality, put every (a,0) in class 1 and every (a,1) in class 2. Then q_1(0)=N. For x !=0, half the full frequency set F_2^d has chi_a(x)=+1 and half has -1, so its character sum is zero; deleting the zero frequency gives q_1(x)=-1. The range is N+1=2^d. The partition is all separated and both classes are nonempty. At d=4 its value is 19/2.

## Remaining gap, obstruction, and decisive next test

The attempted general principle is to control the exact independent-sign average by the ranges of class-cut Fourier sums. The argument above is sharp for C<=3. The remaining target class counts are 4<=C<=30, still with all fifteen nonsharp restrictions. No reduction from these counts to three classes has been proved. The earlier kill record already gives rank-two failures of unrestricted merge monotonicity, but no such monotonicity is used here.

The smallest class count not handled by this result is C=4. For four classes, pairing complementary sign assignments gives seven nonzero cut ranges rather than three. Bound (2) alone gives E max F <=14, hence A_4 <=11; this exceeds 171/16 by 5/16. This is a limitation of this upper-bound step, not a counterexample to a proposed valid theorem. The smallest actual partition obstructing a successful four-class strengthening is **unknown**.

The next decisive paper test is the exact four-class assertion: for every admissible none-sharp rank-four partition into four classes, the seven complementary-pair cut ranges have total at most 102. The exact expectation is one eighth of this sum, so this assertion would yield E max F<=51/4. This assertion is currently candidate and, for C=4, is equivalent to the desired score bound; merely restating it supplies no proof. A useful noncircular strengthening would derive a forced deficit of at least ten from the naive total range bound 7*16=112 using the fifteen local nonsharp restrictions and the common endpoint incidence data. No such compatibility deficit is proved in v1.

## Dependencies, checks, and exact manifest

The proofs use S-0001's token/partition definition and elementary character algebra proved above. The assertion that <=3 local classes are nonsharp uses the literal catalog definition and accepted SRC-CATALOG identity recorded in P-0001; its inherited promoted status is only reported, not freshly audited here. The numerical rank-three gap theorem is not used. No independence of different restrictions is assumed. No symmetry orbit reduction or executable computation is used. All class-sign outcomes in C=2 and C=3 are accounted for exactly. No claim about a matching target-score partition or the infinite-game conclusion is made.

Actual input files read (including the reread after interruption):

1. `STATEMENT.md` — S-0001.
2. `ROUTES/ZONOTOPE/BASELINE_AUDIT_AC0001.md` — AC-0001.
3. `ROUTES/ZONOTOPE/BASELINE_FAILED_F0001.md` — F-0001.
4. `ROUTES/ZONOTOPE/BASELINE_PROVED_P0001.md` — P-0001.
5. `ROUTES/ZONOTOPE/KILL_BRIEF_v1.md` — KB-0001.
6. `ROUTES/ZONOTOPE/KILL_DELIVERABLE_v1.md` — Z-KILL-0001-v1, self-audited.
7. `ROUTES/ZONOTOPE/SEARCH_BRIEF_W1_v1.md` — IW1-ZONOTOPE-0001.
8. `ROUTES/ZONOTOPE/RESTART_W1_v2.md` — operational amendment.

Own outputs created: `INPUT_MANIFEST_W1R2_v1.md`, `WORKING_W1R2_v1.md`, and this `SEARCH_DELIVERABLE_W1R2_v1.md`, all under `ROUTES/ZONOTOPE/`. No own artifact has yet been read back by a tool at the moment this v1 is frozen. No other files, public sources, sibling routes, root records, source archives, or earlier agent conversations were read. No subagents or executable mathematical computations were used. No independent or cross-family audit has run.
