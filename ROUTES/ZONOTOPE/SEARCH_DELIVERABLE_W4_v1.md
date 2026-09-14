# ZONOTOPE W4 — dense pair saturation and a sharp defect obstruction

Status: **self-audited** for the proved results below. This immutable same-route continuation earns no new independent credit. No verifier-backed, promoted, or independently audited status is claimed. No executable mathematical computation ran. The exact S-0001 target remains unresolved.

## 1. Exact results and scope

For an all-separated rank-four partition into five nonempty classes, write `S=sum_i r_i` and `P=sum_(i<j)r_ij`, with half-ranges defined below.

**Theorem Z5-DS.** If at least nine of the ten pair cuts have half-range eight, exactly nine do. After relabelling the omitted pair as12, their maximizing differences have a rank-two repeated-coordinate geometry; `r_1,r_2,r_12<=2`. Consequently

    S<=28,  P<=74,  S+P<=102,  A_4<=171/16.

**Corollary Z5-P78.** Every all-separated five-class partition satisfies `P<=78`. Therefore the desired defect inequality `P<=72+D`, for `D=30-S`, holds for every `D>=6`. This newly covers D=6,7, and Theorem Z5-DS also handles every D in the nine-saturated-pair subclass.

**Exact construction Z5-EQ.** A fully specified five-class partition below has `S=28`, `P=74`, and `A_4=171/16`. Besides supplying a matching lower-bound witness directly from S-0001, it refutes the natural boundary-based proposed strengthening

    (BD1)  P<=71+D.

Thus W3's boundary bound `P<=71` cannot be propagated with a universal loss of at most one pair-range unit per singleton-defect unit. At D=2 the construction has P=74>73. This refutes (BD1), not the S-0001 target; the requested inequality is attained exactly.

The remaining five-class numerical gap is D=1,...,5 outside the nine-saturated subclass. C>=6 remains unresolved. The inherited W3 D=0 theorem remains self-audited and is not promoted here. No sharp-restriction status is asserted for the equality construction.

## 2. Definitions, original bit law, and integer ranges

For each class i and frequency a!=0, set

    B_(i,a)=1_{(a,0) in i}-1_{(a,1) in i},
    q_i(x)=sum_a B_(i,a)(-1)^(a dot x),
    Q_I=sum_(i in I)q_i,  r(I)=(max_x Q_I-min_x Q_I)/2.

Every frequency has two distinct endpoints, with B entries +1 and -1. Therefore `sum_i q_i=0`. Write `r_i=r({i})`, `r_ij=r({i,j})`.

To verify the score normalization from S-0001, if n_i is the number of tokens in class i, then its selected token sum is `(n_i-q_i(x))/2`. Substituting `e_i=(1+epsilon_i)/2`, the expected row-independent term is `30/4=15/2`, and the row-dependent term is `-(1/4)sum_i epsilon_i q_i`. The independent fair signs have the same law after global negation, so

    A_4=15/2+(1/4) E max_x sum_i epsilon_i q_i(x).

For signs positive on I and negative outside, the process is `2Q_I`. Pairing this sign assignment with its complement gives a sum of maxima `4r(I)`. The five singleton and ten pair cuts represent all nonempty complementary pairs when C=5. Hence exactly

    A_4=15/2+(S+P)/32.                                  (1)

For a nonzero row difference w,

    [Q_I(x)-Q_I(x+w)]/2
      =sum_(a dot w=1) B_(I,a)(-1)^(a dot x).             (2)

The active affine hyperplane contains eight frequencies, and each cut coefficient lies in {-1,0,1}. Thus every half-range is an integer at most eight. Singleton degrees sum to30, so S<=30. If r(I)=8, every active frequency in a maximizing difference must cross I and all eight signed terms must align. No independence between cuts is used.

## 3. Saturated triangles force a linear relation

Suppose pair cuts ij,jk,ki all have range eight, with chosen nonzero maximizing differences w_ij,w_jk,w_ki. Let h(a) be the weight-two incidence vector of the actual frequency edge. Whenever `a dot w_st=1`, saturation forces `h_s+h_t=1` in F2. All three such equations cannot hold together, because their sum is 0=1. Therefore the three linear forms never output111.

Three nonzero binary linear forms that never output111 must sum to zero. If they are independent, the output map is surjective. If their rank is one, they coincide and output111. If their rank is two with a repeated form, the two distinct forms can both equal one and again output111. The remaining case consists of the three distinct nonzero forms in a two-dimensional space, whose sum is zero. Consequently

    w_ij+w_jk+w_ki=0                                   (3)

for every saturated triangle.

## 4. Geometry forced by nine saturated cuts

Assume every pair except possibly12 is saturated. Equation (3) gives vectors u_i with `w_ij=u_i+u_j` for all nine saturated pairs. For example set u_3=0 and u_i=w_i3 for i=1,2,4,5; triangles through3 verify the other available edges. A common translation permits u_1=0. All u values are distinct except possibly u_1=u_2, since every other difference is a nonzero saturated direction.

For a frequency a, let v(a) be `(a dot u_1,...,a dot u_5)`, considered modulo complement in `V=F2^5/<11111>`. Put H=K5 minus12. Every H edge crossing the v bipartition must also cross the actual endpoint incidence vector h(a).

A singleton part at3,4,or5 gives an active star of degree four and forces h to have weight one or four, impossible. A singleton part at1 or2 gives a three-edge star and forces the actual endpoints to be exactly1,2. A two-vertex part gives an active graph K2,3 with at most one edge deleted; this graph is connected, so the crossing equations force h to be v or its complement. The actual edge is precisely the two-vertex part. The zero pattern places no restrictions. These are all sixteen quotient patterns.

If u_1=u_2, the three remaining u values are distinct and nonzero. Their rank is at least two, and rank three would allow the forbidden singleton pattern3. Thus they have rank two and `u_3+u_4+u_5=0`. Every nonzero v pattern has its two-vertex part wholly among3,4,5. Therefore q_1,q_2,Q_12 are supported only on the three nonzero frequencies in the two-dimensional kernel. For each row difference, its restriction to this kernel is either zero or has exactly two active frequencies. Equation (2) gives

    r_1,r_2,r_12<=2.                                    (4)

If u_1 differs from u_2, all five u values are distinct, so the rank is at least three. Rank four would produce every quotient pattern, including the forbidden singletons. The image consequently has rank three and is a hyperplane in V. Its defining functional is an even-weight nonzero t in F2^5. Absence of singleton patterns3,4,5 means `t_3=t_4=t_5=1`; evenness gives `t_1+t_2=1`. Exchange1,2 if needed so t_1=0. Select representatives with first coordinate zero. The image then identifies with

    E={p in F2^{ {2,3,4,5} }: p_2+p_3+p_4+p_5=0}.

Its nonzero patterns are six weight-two vectors e_i+e_j and p_*=1111. Every pattern has two preimages, differing by the unique nonzero kernel frequency a_0. The six weight-two patterns force actual endpoints i,j among2,3,4,5. The p_* pattern is the singleton1 quotient pattern, so its two frequencies have endpoints1,2. Section5 proves that endpoint orientations make this distinct-coordinate case impossible.

## 5. Orientation exclusion of the rank-three case

For each j in{3,4,5}, choose the positive maximizing row x_j of saturated cut1j, whose difference is u_j. Its active frequencies are exactly the six low frequencies incident to j and the two p_* frequencies. Hence all six low singleton terms at j align at x_j. At each low frequency joining distinct j,k in{3,4,5}, their coefficients are opposite, so

    a dot(x_j+x_k)=1.

Both preimages of that low pattern satisfy this equation; subtraction gives `a_0 dot(x_j+x_k)=0`. Translate all rows by x_3, multiplying every frequency's coefficients by the same character. This is a legal common row translation and preserves every cut range. We may therefore assume all x_3,x_4,x_5 annihilate a_0. They define linear functionals f_j on E, and the low coefficient at j is `(-1)^(f_j(e_j+e_k))`.

The three vectors e_2+e_k, k=3,4,5, form a basis of E. Define a linear f_2 uniquely by

    f_2(e_2+e_k)=1+f_k(e_2+e_k).

The low coefficient at endpoint2 is then `(-1)^(f_2(e_2+e_k))`. Thus for every distinct i,j among2,3,4,5,

    f_i(e_i+e_j)+f_j(e_i+e_j)=1.                         (5)

Now take any pair I={i,j} among these four vertices, with complement {k,l} within the four. This pair cut is saturated. Its difference u_i+u_j activates exactly the eight low frequencies over the four cross patterns e_i+e_k,e_i+e_l,e_j+e_k,e_j+e_l; p_* and a_0 are inactive. At its maximizing row d, alignment with either endpoint i on both preimages implies `a_0 dot d=0`. Thus d defines a linear functional g on E, and g agrees with f_i on the two cross patterns incident to i and with f_j on those incident to j. The four cross patterns sum to zero, so

    f_i(e_k+e_l)+f_j(e_k+e_l)=0.

Let s_i=f_i(p_*). Adding (5) gives `s_i+s_j=1`. This holds for every pair among the four vertices, since all six corresponding cuts are saturated. The equations for any three vertices sum to the contradiction0=1. Therefore the rank-three distinct-coordinate configuration is impossible.

This argument uses both frequencies over each low pattern, all actual endpoint orientations, and actual maximizing rows. It does not assume singleton saturation or import the W3 tournament into a defective geometry.

## 6. The quantitative consequences

Nine saturated cuts must have the repeated rank-two geometry of Section4. Equations (4), together with the general range-eight bound for the other three singletons, give S<=28. The pair sum is at most `9*8+2=74`. Equation (1) therefore proves `A_4<=171/16`. Ten saturated cuts are impossible because the omitted pair has range at most two.

If at most eight pair cuts are saturated, integrality gives `P<=8*8+2*7=78`. If nine are saturated, the stronger bound P<=74 applies. Hence P<=78 universally. Since the target inequality is `S+P<=102`, equivalently `P<=72+D`, every D>=6 follows. These are quantitative new cases, but they do not cover all D=1,...,5.

## 7. Literal equality construction and exact score

Write an S-0001 frequency as a=(alpha,beta), with alpha=(a_1,a_2), beta=(a_3,a_4), each in F2^2. This just uses the four standard binary coordinates; b below remains the separate constant token label. Use classes1,2,3,4,5. For every beta and every nonzero alpha, assign ordered endpoint classes `(class(a,0),class(a,1))` by

    alpha=10: (3,5),
    alpha=01: (5,4),
    alpha=11: (4,3).

For alpha=00 and beta nonzero, assign

    beta=10: (1,3),
    beta=01: (3,2),
    beta=11: (2,1).

These rules assign all thirty tokens, with distinct endpoints at every frequency and all five classes nonempty.

To compute the score analytically, write rows as (x,y) in F2^2 x F2^2 and set `X=chi_10(x)`, `Y=chi_01(x)`, `U=chi_10(y)`, `V=chi_01(y)`. Let `T(y)=1+U+V+UV`, which equals4 at y=0 and zero at the other three y. The five exact polynomials are

    q_1=U-UV,
    q_2=UV-V,
    q_3=T(y)(X-XY)-U+V,
    q_4=T(y)(XY-Y),
    q_5=T(y)(Y-X).

Their sum is zero. The first two have half-range two, and `Q_12=U-V` has half-range two. At y=0, q_1=q_2=0 and the three other polynomials become `4(X-XY)`, `4(XY-Y)`, `4(Y-X)`. Each has maximum8 and minimum-8 among the four x rows. The universal range bound8 proves `r_3=r_4=r_5=8` exactly. Each of the nine pair cuts other than12 equals, at y=0, one of these three polynomials or its negative. Therefore each has half-range eight, again exactly by the universal bound. Consequently

    S=2+2+8+8+8=28,
    P=2+9*8=74,
    A_4=15/2+102/32=171/16.                              (6)

This proves the lower-bound score without an enumeration, a sharpness test, or a source citation. It is not a target refutation.

## 8. Defect obstruction, precise gap, and decisive next test

The construction has D=2 and P=74, so it refutes (BD1), `P<=71+D`. It also refutes the defect-independent proposal `P<=73`. The desired `P<=72+D` is sharp at D=2. Any uniform mechanism must therefore allow the pair sum to rise by at least three between the saturated singleton boundary's upper bound71 and this D=2 example.

The exact remaining task on this route is to prove `P<=72+D` for D=1,...,5 when at most eight pair cuts are saturated. For example the case D=5 requires P<=77; our bound78 leaves only the pattern of eight pair ranges8 and two pair ranges7. The decisive next bounded test is to exclude or quantitatively charge that pattern at S>=25. Its missing pair edges are either adjacent or disjoint, so there are two graph shapes before linear-image and orientation analysis. For smaller D, seven or fewer saturated pairs can also matter. Merely extending the singleton-saturated tournament is invalid; Section7 demonstrates a different, attainable geometry.

No full-five-class completion or arbitrary-class-count theorem is claimed. No proof or refutation of the exact none-sharp target, no promotion, and no upper bound for the infinite game is claimed. Equation (6) does establish an explicit matching lower-bound partition for eventual assembly with a completed universal upper bound.

## 9. Input/evidence manifest and audit limits

Actual external mathematical inputs were exactly the W4 brief, S-0001, `ROUTES/SHARED_PROMOTED_P0003.md`, and the four exact allowed ZONOTOPE files `SEARCH_DELIVERABLE_W1R2_v2.md`, `SEARCH_DELIVERABLE_W2_v1.md`, `HIGHER_CLASS_WORKING_W2_v1.md`, and `SEARCH_DELIVERABLE_W3_v1.md`. The combined W1/W2 display was partly truncated; W2 was then read completely. No linked file was opened. The exact manifest is `INPUT_MANIFEST_W4_v1.md`.

Own W4 artifacts are that manifest, `WORKING_W4_v1.md`, `WORKING_W4_v2.md`, and this frozen deliverable. All specialized mathematics needed for the new claims is re-proved here. The only proof premise beyond elementary binary linear algebra is the fixed token model S-0001. Prior source promotions and the W3 theorem are used solely to report inherited scope.

No other route, root record, candidate, audit, source archive, public source, or other conversation was read. No subagents were used. No enumeration, numerical experiment, solver, executable mathematical test, hash calculation, or other mathematical computation ran. Tools only read/write allowed documents and send progress messages to the parent. There is no unregistered evidence or pending run. Self-audit checked quotient representatives, kernel multiplicities, the two-preimage orientation step, all sixteen rows, the original independent-bit normalization, nonempty classes, and separation in the literal construction. No independent or cross-family audit has run.
