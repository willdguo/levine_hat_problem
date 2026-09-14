# HYPERPLANE_RECURSION independent W2 deliverable v1

Immutable substantive deliverable. Every proved mathematical claim below has
status **self-audited**. No verifier-backed status, independent audit,
cross-family review, promotion, route closure, or campaign completion is claimed.
The unrestricted S-0001 target remains **candidate**.

## Result and exact scope

**W2-T1 — full two-peak bound, self-audited.** Write a=(u,v) in F_2^3 x F_2,
H={v=0}, and fix w!=0 in F_2^3. Suppose the four coset frequencies with
u dot w=0 all have the same separated ordered endpoint pair (P0,P1), and
the other four all have the same separated ordered endpoint pair (Q0,Q1).
The seven H endpoint pairs are arbitrary separated pairs. Every identification
among all these endpoints is permitted. Then

    A_4 <= 171/16.

No nonsharpness assumption is needed for this theorem. If the two coset pairs
use four distinct classes, the stronger bound is A_4<=167/16. If they use the
same two classes, A_4<=21/2.

**W2-T2 — none-sharp two-peak bound, self-audited.** If in addition all fifteen
rank-three restrictions are nonsharp, then

    A_4 <= 85/8 = 170/16.

**W2-C1 — matching construction, self-audited.** The following all-separated
partition, in the frequency order 1,...,15 of S-0001, has A_4=171/16:

    (BC,AD,BC,DE,BC,EA,BC,AB,AC,AB,AC,AB,AC,AB,AC),

where A,B,C,D,E are five distinct classes. Its fifteen hyperplanes consist of
three with A_3=39/8 and twelve with A_3=81/16. In particular this construction
is not in the none-sharp target subcase.

These are statements about the specified two-peak family only. An arbitrary
all-separated partition need not have any split of this form.

## Input and method accounting

The exact input list is W2_INPUT_MANIFEST_v1.md. Only S-0001, the W2 brief,
the three permitted baseline snapshots, KILL_DELIVERABLE_v1.md,
SEARCH_DELIVERABLE_W1_v1.md, and personally created W2 artifacts were read.
Early work is preserved in W2_EARLY_PROOF_v1.md and W2_EARLY_PROOF_v2.md.
No other route, root synthesis, mutable record, source archive, web source,
child agent, or mathematical executable was used. All calculations are hand
proofs. Every identity used from the earlier route reports is proved afresh
below. The external rank-three gap theorem is not used.

## W2-L1 — folding and the exact residual, freshly proved

For every original global class c retain its independent fair bit e_c. Set

    d_a=e_(c(a,1))-e_(c(a,0)),
    F(y)=sum_(u!=0)d_(u,0)(-1)^(u dot y),
    G(y)=sum_u d_(u,1)(-1)^(u dot y),
    T=sum_(a!=0,b)e_(c(a,b)).

The two token contributions at frequency a sum to

    (e_(c(a,0))+e_(c(a,1)))/2 + d_a(-1)^(a dot x)/2.

Maximizing the final coordinate of x=(y,t) therefore gives, pointwise,

    max_x score(x)=T/2+(1/2)max_y(F(y)+|G(y)|).

Every one of the thirty token bits has mean one half, including repeated uses
of the same class bit, so E[T/2]=15/2.

Put p=e_P1-e_P0 and q=e_Q1-e_Q0. Summing the four characters with u dot w=0
gives four at y=0,w and zero elsewhere. Summing the complementary four gives
four at 0, minus four at w, and zero elsewhere. To verify these claims, pair
the terms of the dimension-two subspace under addition by a vector on which
the evaluated nontrivial character is negative. Thus

    G(y)=4(p+q)1_(y=0)+4(p-q)1_(y=w).

Define the disjoint events N={p=q=0}, I={exactly one of p,q is nonzero}, and
B={both are nonzero}. Their probabilities are

| Distinct coset classes | Pr(N) | Pr(I) | Pr(B) |
|---|---:|---:|---:|
| Two | 1/2 | 0 | 1/2 |
| Three | 1/4 | 1/2 | 1/4 |
| Four | 1/4 | 1/2 | 1/4 |

For two classes, p and q agree or are opposite. For three classes, denote the
common endpoint by A and the other endpoints by B,C. Event N is all three
bits equal, event I is e_B!=e_C, and event B is e_B=e_C!=e_A. Orientations
do not change these events. For four classes the two pair-activity indicators
are independent fair bits. These facts prove the table and cover every
intersection pattern of two separated endpoint pairs.

For a fixed complete bit assignment put

    M=max_y F(y), m=min_y F(y), R=M-m,
    h=|F(0)-F(w)|,
    alpha=M-max(F(0),F(w)),
    beta=min(F(0),F(w))-m,
    Q=h+(alpha-4)_+ +(beta-4)_+,
    Z=1_N R+1_I Q.

All three quantities alpha,beta,h are nonnegative and sum to R. Between two
distinct rank-three rows exactly four of the seven nonzero characters change
sign. Since |d_a|<=1, this proves R<=8.

Complementing every original class bit is a probability-preserving involution.
It negates F,p,q, preserves N,I,B and the location of the height-eight peak
on B, and interchanges alpha,beta. Write C(F,p,q)=max_y(F(y)+|G(y)|).
The sum of C over an assignment and its complement is:

- R on N;
- R+(4-alpha)_+ +(4-beta)_+=8+Q on I;
- 16 on B.

For the last equality, |G| has height eight at a single row r. The range bound
implies C=8+F(r); its complementary value is 8-F(r). For the middle equality,
the two selected rows have bonus four, giving C=M+(4-alpha)_+ and its
complementary value -m+(4-beta)_+. These arguments retain every original
shared bit and do not assume any independence of F from the coset.

Taking the complementary average, and then using the probability table,

    E C=4 Pr(I)+8 Pr(B)+(1/2)E Z=4+(1/2)E Z,
    A_4=19/2+(1/4)E Z.                              (1)

This rederives the exact residual identity. The new substantive estimates
controlling its coupled terms are next.

## W2-L2 — pointwise coefficient control of the two-row correction

Split the seven H frequencies into

    E={u!=0:u dot w=0},  O={u:u dot w=1},

of sizes three and four, respectively. Write F=F_E+F_O and put

    K_E=sum_(u in E)|d_(u,0)|,
    K=sum_(u in O)|d_(u,0)|,
    S=sum_(u in O)d_(u,0).

The even part has F_E(0)=F_E(w)=a, say, while F_O(0)=S and F_O(w)=-S.
Every value of F_O lies between -K and K. The even part has range at most
four: its three frequencies are the nonzero elements of a dimension-two
space, and any character difference changes either zero or two of them.
It follows that

    alpha<=4+K-|S|,       beta<=4+K-|S|.

Since alpha+beta+h=R<=8, at most one of alpha,beta exceeds four. Because
K-|S|>=0, their positive corrections consequently satisfy

    (alpha-4)_+ +(beta-4)_+ <= K-|S|.

As h=2|S|, this proves the new pointwise bound

    Q <= K+|S| <=2K.                                (2)

No activity probabilities or sharing assumptions enter (2). The same actual
four odd coefficients also control the range on N: by subadditivity of range,

    R<=range(F_E)+range(F_O)<=2 K_E+2 K.              (3)

The final inequality follows by summing the ranges of individual nonzero
characters. Thus (2) and (3) depend on the same original endpoint bits, rather
than on independently relaxed coefficient arrays.

## W2-L3 — exact conditional activity tradeoffs

### Three coset endpoint classes

Use the common-endpoint names A and leaves B,C introduced above; these names
refer to original classes, not equal-valued bits. Conditional on N, all three
bits equal one fair bit, independent of every other original class bit.
Conditional on I, the bits of B,C are opposite fair bits, the bit of A is an
independent fair bit, and all other original class bits remain independent fair.

Among the four odd H pairs, let

- t count pairs with unordered endpoints {B,C};
- r count pairs with unordered endpoints {A,B} or {A,C};
- s count pairs with at least one endpoint outside {A,B,C}.

Separation ensures t+r+s=4 and exhausts every case. Reversing any pair does
not change its activity. The exact conditional probabilities are

| H endpoint-pair type | Active on N | Active on I |
|---|---:|---:|
| {B,C} | 0 | 1 |
| {A,B} or {A,C} | 0 | 1/2 |
| At least one endpoint outside {A,B,C} | 1/2 | 1/2 |

For the last line a fresh endpoint remains independent fair; if both endpoints
are outside, separation makes them distinct independent fair bits. The table
does not require different H pairs to have independent activities. Summing
their individual probabilities gives

    E[K|N]=s/2,
    E[K|I]=t+(r+s)/2=2+t/2.                         (4)

Every even H pair is active with probability zero or one half on N, so
E[K_E|N]<=3/2. Equations (2)-(4) yield

    E[R|N]<=3+s,       E[Q|I]<=4+t.

Multiplying by the actual event probabilities, with no independence assumption,

    E Z <=(3+s)/4+(4+t)/2
         =19/4-r/2-s/4,
    A_4 <=171/16-r/8-s/16.                          (5)

This is the requested quantitative event-N/event-I tradeoff. In particular,
increasing the number of odd edges that can be active on N cannot be treated
as cost-free in the event-I correction.

### Four coset endpoint classes

Conditional on N, the P pair shares one fair bit and the Q pair shares another
independent fair bit, independent of all other classes. Every H pair is then
active with probability zero or one half. Consequently E[K_E|N]<=3/2 and
E[K|N]<=2, giving E[R|N]<=7 by (3).

Conditional on I, every pair of distinct original classes is unequal with
probability one half. This includes all six pairs among the four coset classes:
each designated coset pair is active with conditional probability one half;
for a cross-pair, condition on which coset pair is active. The active pair has
opposite fair bits and the inactive pair has an independent common fair bit,
so either selected cross-pair endpoint is unequal to the other with probability
one half. A pair with an outside class has the same probability by independence.
Therefore, for all possible H sharing,

    E[K|I]=2,       E[Q|I]<=4,
    E Z<=7/4+4/2=15/4,
    A_4<=167/16.                                    (6)

### Two coset endpoint classes

Here I is empty, Pr(N)=1/2, and R<=8, so E Z<=4. Equation (1) gives
A_4<=21/2. Together with (5)-(6), this completes W2-T1.

## W2-L4 — sharp restriction forced in the remaining aligned case

We now prove W2-T2 without the external rank-three gap theorem. Only the
three-class case with t=4 remains after (5): whenever r+s>=1, (5) gives
A_4<=171/16-1/16=85/8. The two- and four-class bounds are smaller already.

If t=4, all four odd H pairs have unordered endpoints {B,C}. Write their
coefficients as epsilon_u(e_C-e_B), with epsilon_u in {1,-1}. On I,
K=4 and |S|=|sum epsilon_u|. If these orientations are not all the same,
|S|<=2, and (2) gives Q<=6. On N all four vanish and E[R|N]<=3, so
E Z<=3/4+3=15/4 and A_4<=167/16.

Suppose instead that the four odd H pairs have the same orientation. Let
E0={(u,v):u dot w=0,v=0}; this is a dimension-two frequency subspace with
three nonzero frequencies. If any one of its three H pairs has an endpoint
outside {A,B,C}, call its frequency k and its difference j.

Choose a rank-three hyperplane K0 with K0 intersect E0=span(k). Such a
hyperplane exists: choose a linear functional on F_2^4 nonzero on E0 with
kernel span(k) there, and extend it to the full frequency space. The quotient
map (u,v) -> (u dot w,v) then maps K0 onto F_2^2 with kernel span(k).
The seven pairs in this restriction are therefore:

- the pair j at frequency k;
- two identically oriented copies of the B,C pair;
- two identically oriented copies of the A,B pair;
- two identically oriented copies of the A,C pair.

Choose a basis k,p,q of K0 so its three nonzero quotient fibers are
{p,p+k}, {q,q+k}, {p+q,p+q+k}. This merely chooses frequency coordinates;
the original endpoint labels, constant terms and class bits stay unchanged.
The centered field on the eight rows is

    j(-1)^z+(1+(-1)^z) U(x,y),

where U is a rank-two character field whose three coefficients are the three
oriented endpoint differences along the triangle A,B,C. When A,B,C are not
all equal, exactly two of these differences are nonzero. Their two distinct
nonzero rank-two characters are independent, so U has maximum two and minimum
minus two. Hence the z=0 rows have extrema j+4,j-4; the z=1 rows have value
-j, which lies between them because |j|<=1. The centered range is exactly
eight on this event.

When A=B=C, U=0 and the range is 2|j|. Since j has at least one endpoint
outside {A,B,C} and its endpoints are separated, E[|j| | A=B=C]=1/2.
The full expected centered range is thus

    8*(3/4)+(1/4)*2*(1/2)=25/4.

For any rank-three partition, global complementation negates its centered
field, so the expected centered maximum is half its expected range. Its mean
uncentered baseline is 7/2, by the same pair expansion used in W2-L1. Therefore

    A_3(pi|K0)=7/2+(1/4)*(25/4)=81/16.

This is sharp under the exact numerical definition in S-0001. Thus none-sharpness
forces all three even H pairs to have both endpoints in {A,B,C}. On N every
H difference then vanishes, so R=0; on I the four aligned odd coefficients
give h=8, hence alpha=beta=0 and Q=8. Therefore E Z=4 and A_4=21/2.
This completes the proof of W2-T2, including the remaining aligned case.

## W2-C1 — full verification of a matching partition

Use low-bit-first coordinates a=(s,r1,r2,v), with w=(1,0,0). Use five distinct
classes A,B,C,D,E and the tuple stated above. Equivalently:

- the four v=0,s=1 pairs are (B,C);
- the three v=0,s=0 nonzero pairs, at frequencies 2,4,6, are (A,D),(D,E),(E,A);
- the four v=1,s=0 pairs are (A,B);
- the four v=1,s=1 pairs are (A,C).

All fifteen pairs are separated and all thirty tokens are specified.
Conditional on N={A=B=C}, the odd H field vanishes. The three even coefficients
are the directed triangle differences along A,D,E. Either all three relevant
bits agree, giving a zero field, or exactly two coefficients are nonzero.
Two distinct nonzero rank-two characters then give range four. Conditional
on N, the bits of A,D,E are independent fair, so the expected even range is
4*(3/4)=3. On I={B!=C}, the four odd coefficients are equal nonzero values,
so h=8 and Q=8. It follows directly from (1) that

    E Z=(1/4)*3+(1/2)*8=19/4,
    A_4=19/2+19/16=171/16.

For completeness, all fifteen local scores are checked next. Put
E0={s=v=0}. Exactly three hyperplanes contain E0, corresponding to the three
lines in F_2^2 under the quotient (s,v). On each one, its three E0 pairs form
the directed triangle A,D,E and its other four pairs are one constant pair
among B,C; A,B; and A,C. Write d for this constant-pair difference. The
centered triangle field U has U(0)=0, because its three directed differences
sum to zero. If its three bits are not all equal, U has maximum two and minimum
minus two; otherwise it vanishes. The constant coset field is supported at
the triangle's zero row and has height 4|d| after folding. The centered maximum
on the rank-three restriction is consequently

    max(4|d|, 2*1_(A,D,E not all equal)).

Each constant pair is active with probability one half. Conditional on its
being inactive, the three bits A,D,E remain independent fair, even when d
uses A, since conditioning equality of A to a separate fair bit leaves A
fair. Hence the expected centered maximum is

    4*(1/2)+2*(1/2)*(3/4)=11/4,
    A_3=7/2+(1/2)*(11/4)=39/8.

Every other hyperplane intersects E0 in one of its three nonzero lines and
projects onto the quotient F_2^2. Its restriction has one of the pairs
AD,DE,EA plus two copies each of BC,AB,AC. The field calculation in W2-L4
applies verbatim: each singleton pair has an endpoint outside {A,B,C}, and
its activity conditional on A=B=C is one half. Thus every such restriction
has A_3=81/16. There are twelve of these: in total a four-dimensional binary
space has fifteen hyperplanes (one kernel per nonzero linear functional),
of which exactly three contain E0. This proves the claimed distribution
3 at 39/8 and 12 at 81/16, with no omitted hyperplanes or local class splitting.

## Self-audit, exact gap, and decisive next test

The proof covers every original sharing pattern of the two coset pairs and
arbitrary sharing with all seven H pairs. It permits parallel edges, disconnected
components, repeated pairs, singleton classes, high-degree classes, and classes
absent from a chosen hyperplane. Conditional equality of bit values never merges
the original partition; it only describes the correct conditional probability
space. Every averaging step keeps the same global bits. No local restrictions
are treated as independent. All sixteen global rows and all eight local rows
are included. The only local sharpness claim is proved by the literal exact
score 81/16. Every bound is rational and universal within the stated family.

The false fixed-split increment caps are not restored or used. The progress
beyond W1 is the new pointwise inequality (2), its coupling to (3) through
the exact activity table (4), the complete bound (5)-(6), the strict none-sharp
corollary, and the matching fully specified construction.

There is no remaining gap in the stated two-peak theorem at self-audited status.
Its target constant is attained by W2-C1. For the none-sharp two-peak family,
the proved upper bound is below the original target by 1/16; its optimality
is not claimed. The unrestricted S-0001 claim is still unproved: coset patterns
that cannot be represented by two constant ordered endpoint pairs on the two
four-frequency halves are outside this result. No argument here shows every
partition admits such a split, or bounds the approximation error to this family.

The decisive next mathematical test is a three-pair coset family: decompose
F_2^3 as four two-point fibers of two independent frequency linear forms, put
the same ordered endpoint pair on two fibers and an arbitrary ordered pair on
each of the other two, and retain every endpoint identification with H. Its
fold has up to four supported rows. A substantive extension must prove a new
multirow correction inequality coupled to the actual conditional coefficient
activities; the two-row proof alone does not imply it. Before any executable
test, its named source, complete count/runtime estimate, timeout and evidence
paths must be registered with root as required by the W2 brief.

Cross-family review has not run. This is an immutable self-audited delivery,
not a promoted resolution of S-0001.
