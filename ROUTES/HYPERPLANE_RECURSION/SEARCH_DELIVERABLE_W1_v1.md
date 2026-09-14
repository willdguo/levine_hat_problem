# HYPERPLANE_RECURSION independent W1 deliverable v1

Immutable substantive W1 deliverable. Every proved mathematical assertion below has status **self-audited**. The remaining bounds explicitly identified as unproved have status **candidate**. No promotion, independent audit, cross-family review, route closure, or campaign completion is claimed.

## Input and method accounting

The exact input files are recorded in W1_INPUT_MANIFEST_v1.md: STATEMENT.md, SEARCH_BRIEF_W1_v1.md, the three route-filtered baseline snapshots, and KILL_DELIVERABLE_v1.md. Early proof work is preserved in W1_EARLY_PROOF_v1.md. All these route artifacts lie in ROUTES/HYPERPLANE_RECURSION/. No other route, root record, registry, candidate, audit, archive, source, web page, or mathematical executable was consulted. No child agent was used. All calculations are hand proofs. File reading and writing do not execute a mathematical search.

All identities used from the preparatory kill are proved afresh here. The counterexample and special-family results below do not use the admitted external rank-three gap theorem. Nonsharpness is verified directly from the fixed numerical definition A_3<81/16.

## W1-L1: fresh folding and complete sharing classification — self-audited

Write a=(u,v) in F_2^3 x F_2, x=(y,t), and H={v=0}. Retain every original global class bit. Let

    d_a=e_(c(a,1))-e_(c(a,0)),
    F(y)=sum_(u!=0) d_(u,0)(-1)^(u dot y),
    G(y)=sum_u d_(u,1)(-1)^(u dot y),
    T=sum_(a!=0,b) e_(c(a,b)).

Each complementary pair contributes its two-bit sum divided by two, plus d_a(-1)^(a dot x)/2. Consequently

    max_x score(x)=T/2+(1/2)max_y(F(y)+|G(y)|).

If M=max_y F(y) and Delta=max_y(F(y)+|G(y)|)-M, taking expectations gives

    A_4=15/2+(1/2)E(M+Delta),
    A_3(pi|H)=7/2+(1/2)E M,
    A_4=A_3(pi|H)+4+(1/2)E Delta.                 (1)

These equalities keep all global shared identities, including classes meeting both H and its coset.

Fix w!=0. Let the coset pairs be the separated ordered pair (P0,P1) when u dot w=0, and the separated ordered pair (Q0,Q1) when u dot w=1. Put p=e_P1-e_P0 and q=e_Q1-e_Q0. Orthogonality of the four characters in each half gives

    G(y)=4(p+q)1_(y=0)+4(p-q)1_(y=w).            (2)

For completeness, the even-half character sum is four at y=0,w and zero elsewhere. The odd-half sum is four at y=0, minus four at y=w, and zero elsewhere. These statements follow by pairing summands under a vector of the even-half subspace on which y has nonzero dot product.

The two unordered endpoint pairs have intersection size two, one, or zero. Because each pair is separated, these exhaust all possible cross-identifications. Orientations and event probabilities are as follows. Let N mean p=q=0, I mean exactly one of p,q is nonzero, and B mean both are nonzero.

| Sharing pattern | Number of endpoint classes | Pr(N) | Pr(I) | Pr(B) | Both-active peak |
|---|---:|---:|---:|---:|---|
| Same unordered pair | 2 | 1/2 | 0 | 1/2 | Row 0 if the orders agree; row w if reversed |
| One common endpoint | 3 | 1/4 | 1/2 | 1/4 | Row 0 if the common endpoint has the same endpoint position in both ordered pairs; row w otherwise |
| Disjoint endpoint pairs | 4 | 1/4 | 1/2 | 1/4 | Rows 0 and w each have probability 1/8 unconditionally |

In the three-class case, N consists of all three bits equal; B consists of the common endpoint bit different from both other, equal bits; I contains the other four assignments. In the four-class case the two activity indicators are independent fair bits, and, conditional on both being active, their signs are independent fair signs. In the two-class case q=p or q=-p. This proves every entry without assumptions concerning H classes. The position of a shared endpoint, rather than merely the number of endpoint classes, determines the orientation information in the last column.

On N the absolute field is zero. On I it has height four at both 0,w. On B it has height eight at exactly one of these rows, denoted r. Complementing every global class bit negates F,p,q, preserves N,I,B, and preserves r.

## W1-L2: exact coupling to both endpoint values and the H maximum — self-audited

For any assignment put

    M=max_y F(y),  m=min_y F(y),  R=M-m,
    h=|F(0)-F(w)|,
    alpha=M-max(F(0),F(w)),
    beta=min(F(0),F(w))-m.

Then alpha,beta,h>=0 and R=alpha+beta+h. Also R<=8: between distinct rows exactly four of the seven nonzero H characters change sign, each contributing a difference of absolute value at most two. Thus every row difference is at most eight.

Equations (1)-(2) imply the following pointwise increments:

    Delta=0                         on N,
    Delta=(4-alpha)_+               on I,
    Delta=8-M+F(r)                  on B.        (3)

The last expression is nonnegative because M-F(r)<=8. No conditional independence of an H bit from a coset bit is needed.

Global bit complementation exchanges alpha and beta and sends M to -m. It follows that

    E[1_B Delta]=8 Pr(B)-(1/2)E[1_B R],
    E[1_I Delta]=(1/2)E[1_I((4-alpha)_++(4-beta)_+)].    (4)

For the first equality, r is invariant and F(r) changes sign, so E[1_B F(r)]=0; also E[1_B M]=E[1_B R]/2. The second equality simply averages the two complementary assignments. In particular, (4) couples the two peaks to the actual values at both rows and to the actual maximum and minimum of F, with every original shared class bit retained.

Define

    Q=h+(alpha-4)_++(beta-4)_+,
    Z=1_N R+1_I Q.

Since (4-alpha)_++(4-beta)_+=8-R+Q, adding (4) to E M=E R/2 yields

    E max_y(F(y)+|G(y)|)
       =8 Pr(B)+4 Pr(I)+(1/2)E Z
       =4+(1/2)E Z.                              (5)

The last equality holds in each of the three sharing patterns in the table. Therefore the exact full-score substitute is

    A_4=19/2+(1/4)E Z.                            (6)

This is an identity, not an unproved ordinary-projection law. In particular the desired full-score bound for a two-peak partition is exactly equivalent to

    E Z<=19/4.                                    (7)

Equation (7) remains **candidate** in the unrestricted three- and four-endpoint cases. Recording the exact residual is not a proof of its bound.

Two immediate proved consequences are useful:

1. For every two-peak partition with arbitrary shared H classes,

       E Delta<=8 Pr(B)+4 Pr(I)=4.                (8)

   This follows directly from (3), since alpha>=0 and M>=F(r). The bound is attained by the construction below, so four is the exact best uniform increment constant for the entire two-peak family.

2. When the two coset endpoint pairs have the same unordered pair, I is empty. Since Pr(N)=1/2 and R<=8, (6) gives

       A_4<=19/2+(1/4)*4=21/2<171/16.            (9)

   This full-score bound permits arbitrary identifications of all H classes with either coset endpoint and with one another. It needs no rank-three theorem. It is a special-family result only; no claim of sharpness for (9) is made.

## W1-C1: unconditional increment caps fail inside the exact none-sharp target subcase — self-audited

The named assertions refuted are:

- For every two-peak all-separated partition, E Delta<=13/4.
- For every two-peak all-separated partition whose selected H is nonsharp, E Delta<=53/16.
- The same two assertions even after imposing that all fifteen hyperplanes are nonsharp.

Here is a fully specified partition. Use distinct classes A,B,C. In coordinates a=(s,r1,r2,v), set w=(1,0,0). At every nonzero frequency with v=0 use ordered endpoint classes (A,C). When v=1,s=0 use (A,B). When v=1,s=1 use (B,C). Equivalently, in low-bit-first labels a=s+2r1+4r2+8v, the fifteen ordered endpoint pairs are

    (AC,AC,AC,AC,AC,AC,AC,AB,BC,AB,BC,AB,BC,AB,BC).

This specifies every one of the thirty tokens, and every complementary pair is separated.

Write U=e_C-e_A. At the selected H={v=0},

    F(y)=U(8*1_(y=0)-1).

The eight equally likely class-bit assignments split into three groups:

| Event | Number of assignments | F | Delta |
|---|---:|---|---:|
| All three bits equal | 2 | 0 | 0 |
| e_A=e_C differs from e_B | 2 | 0 | 8 |
| e_A differs from e_C | 4 | U(8*1_(y=0)-1), U=+/-1 | 4 |

For the middle event, both coset differences are active and (2) gives a height-eight peak while F=0. For the last event, exactly one difference is active, so both peaks have height four. If U=1 then M=7 and max(F(0),F(w))=7. If U=-1 then M=1 and max(F(0),F(w))=1, because w!=0. Hence the two peaks give Delta=4 in either case. This explicitly accounts for the shared A,B,C bits rather than averaging them as independent H and coset variables.

Consequently

    E Delta=(2*0+2*8+4*4)/8=4,
    E M=(7+1)/4=2,
    A_3(pi|H)=9/2,
    A_4=9/2+4+4/2=21/2.                         (10)

The increment is strictly greater than both 13/4 and 53/16. The full score is below 171/16 by 3/16, so this is not a counterexample to S-0001.

## W1-L3: direct verification of every hyperplane score — self-audited

A small general identity simplifies a direct proof. For a partition into at most three named classes A,B,C on rank n frequencies, let f_A(x),f_B(x),f_C(x) be the scores when just that named class is selected, allowing a named class to be absent. Put N_n=2^n-1. At every row,

    f_A(x)+f_B(x)+f_C(x)=N_n,

because precisely one of the complementary pair tokens is one. Averaging the eight named class-bit assignments gives

    A_n=(4N_n+range(f_A)+range(f_B)+range(f_C))/8.    (11)

Indeed, the all-zero assignment contributes zero, the all-one assignment contributes N_n, each one-class assignment contributes max f_j, and its complementary two-class assignment contributes N_n-min f_j. An absent named class causes duplicate assignments but does not change the average: its fair bit is irrelevant.

Now restrict the construction to any three-dimensional hyperplane K. The independent frequency linear forms s,v define a map phi=(s,v) to F_2^2. Its kernel has dimension two. Exactly three of the fifteen K contain this kernel: the preimages of the three lines in F_2^2. They are v=0, s=0, and s=v. On the other twelve hyperplanes the restricted forms s,v remain independent. This covers all fifteen K, without changing constant terms or splitting classes.

For K={v=0}, all seven pairs are (A,C). The sum of their nonzero characters is seven at row zero and minus one at every other row. Thus f_A and f_C each have range four and f_B has range zero. Equation (11) gives A_3=9/2.

For K={s=0}, there are three (A,C) frequencies in {v=0} and four (A,B) frequencies in {v=1}. Class A occupies the zero endpoint at all seven frequencies, so its score has range four. Class C occupies the one endpoint at the three nonzero frequencies of a two-dimensional subspace; their character sum is three on its annihilator and minus one elsewhere, giving range two. Class B occupies the one endpoint on the four-frequency affine coset; its character sum is four, minus four, or zero, giving range four. Thus (11) gives A_3=(28+10)/8=19/4.

For K={s=v}, there are three (A,C) frequencies in {v=0} and four (B,C) frequencies in {v=1}. Class C now occupies the one endpoint at all seven frequencies and has range four; class A has range two on the subspace; class B has range four on the affine coset. Hence A_3=19/4 again.

For each of the remaining twelve K, the rank-two map phi has fibers of size two. The following general calculation also independently checks the full rank-four score. Work in rank n>=3 with independent s,v, and set k=2^(n-2). Denote the three frequency regions by

    R0={v=0}\{0},  P={v=1,s=0},  Q0={v=1,s=1},

of respective sizes 2k-1,k,k. Let S_R,S_P,S_Q denote their character sums at a row x. The class scores are

    f_A=(3k-1-S_R-S_P)/2,
    f_B=k+(S_P-S_Q)/2,
    f_C=(3k-1+S_R+S_Q)/2.

Rows are linear functionals on the frequency space, so s and v themselves name rows. Character orthogonality on ker(phi) gives this complete table:

| Row x | S_R | S_P | S_Q | f_A | f_B | f_C |
|---|---:|---:|---:|---:|---:|---:|
| 0 | 2k-1 | k | k | 0 | k | 3k-1 |
| v | 2k-1 | -k | -k | k | k | 2k-1 |
| s | -1 | k | -k | k | 2k | k-1 |
| s+v | -1 | -k | k | 2k | 0 | 2k-1 |
| Outside span(s,v) | -1 | 0 | 0 | 3k/2 | k | 3k/2-1 |

The last row represents every remaining row; no row is omitted. Each of the three class scores has range 2k. For n=3, k=2, (11) therefore gives

    A_3=(28+12)/8=5.

For n=4, k=4, (11) independently gives A_4=(60+24)/8=21/2, agreeing with (10).

The complete hyperplane score distribution is thus

    1 hyperplane at 9/2,
    2 hyperplanes at 19/4,
    12 hyperplanes at 5.

Every value is strictly below 81/16, proving all fifteen restrictions nonsharp under the fixed statement. No catalog-cardinality inference or external rank-three theorem is needed.

As a further exact check, applying the freshly proved recursion (1) at each of these hyperplanes gives increment expectations 4, 7/2, and 3 respectively. Thus the counterexample refutes a cap for an arbitrary fixed split; twelve other splits in the same example do have smaller increments. This observation does not prove an existential split bound for arbitrary partitions.

## Self-audit and exact remaining gap

The construction uses all thirty distinct labelled tokens and all sixteen rows; no zero row or absent local class is discarded. Separation holds at all fifteen frequencies. The hyperplane classification counts 1+2+12=15 and computes every local score strictly below the literal sharp threshold. All formulas preserve the three original global bits, including events where distinct classes happen to receive equal bits. Complementation is a measure-preserving bijection on complete global bit assignments, not an independence claim between restrictions. The only maxima removed in the height-eight case were removed using the proved deterministic range bound. The full score is exactly 21/2 and does not violate S-0001.

The proposed fixed-split unconditional increment bounds are refuted, and four is the sharp unconditional increment constant for the full two-peak family. The exact substitute (6) and the common-endpoint-pair full-score bound (9) are proved. These are partial-family results with status self-audited, not a completed campaign.

The unrestricted S-0001 target remains **candidate**. Even within the two-peak family, the expectation bound E Z<=19/4 for all admissible three- and four-endpoint patterns has not been proved or refuted. Arbitrary coset endpoint patterns outside the two-peak family remain entirely outside the scope of this W1 result. Cross-family review and promotion have not run.

The decisive next test is to prove or refute the following exact residual assertion: for every two-peak partition with three or four coset endpoint classes, arbitrary separated H pairs, and all fifteen restrictions nonsharp,

    E[1_N range(F)+1_I(|F(0)-F(w)|
      +(max F-max(F(0),F(w))-4)_+
      +(min(F(0),F(w))-min F-4)_+)] <=19/4.

All endpoint orientations and every identification with H must be retained. By (6), a rigorously specified violation satisfying all fifteen hypotheses would be a full target counterexample; a proof would settle precisely this special family. The construction here has E Z=4, leaving a gap of 3/4 in this residual expectation, equivalently 3/16 in the score. A retry that merely restores a uniform fixed-split 13/4 or 53/16 cap is ruled out by the explicit eight-assignment proof above. Any future executable search requires a separately named source, proved count/runtime estimate, timeout, evidence paths, and root advance registration before it runs.
