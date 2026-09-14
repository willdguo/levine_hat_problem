# ATTAINMENT-001 — proof-blind independent reconstruction v1

Status: candidate reconstruction argument. This artifact is immutable after creation. It proves the specified attainment claim directly; it gives no verdict on an unseen candidate proof and does not promote a result or complete the campaign.

## 1. Inputs, independence, and scope

The reconstruction began with no inherited candidate-proof context. The only mathematical inputs read were:

| Actual input | SHA-256 |
| --- | --- |
| `STATEMENT.md`, fixed statement S-0001 | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/ATTAINMENT_v1/CLAIM_CONTRACT_v1.md` | `50d253cd7784156dd3dd011574faeedca964a39c52eb341ac753562954ad88a7` |
| `CANDIDATES/ATTAINMENT_v1/PREAUDIT_BRIEF_v1.md` | `21df049f1533b310fdf051c84f10fc5f210968ef90805327b93df9a0266b8a63` |

Promoted dependencies: **none**. No other mathematical input or external theorem is used. In particular, no sharpness catalog membership, rank-three result, prior-case upper bound, or infinite-game reduction is used. All identities, maxima, and counts needed below are established here. No candidate proof, audit, registry, route/search file, source/archive, or other conversation was read. No web, subagent, executable mathematical computation, numerical experiment, or programmatic enumeration was used. Tool use was limited to reading the three listed text inputs, cryptographic hashing, and writing these reconstruction artifacts. The role instruction supplied only the allowed inputs, proof-only conditions, output location, and required deliverable.

The claim to establish is that the supplied endpoint list defines a six-class, all-separated partition of the thirty labelled tokens and has exact score 171/16. No none-sharp hypothesis or assertion is part of this claim.

## 2. The partition and the character expansion

Use frequency label i for its low-bit-first four-bit binary vector, as in the contract. The endpoint pairs, with the class of token (i,0) listed first, are

    i =  1      2      3      4      5      6      7
       (2,0)  (2,1)  (1,0)  (3,5)  (5,3)  (3,5)  (5,3)

    i =  8      9     10     11     12     13     14     15
       (3,4)  (4,3)  (3,4)  (4,3)  (5,4)  (4,5)  (5,4)  (4,5).

Every one of the fifteen nonzero frequencies appears exactly once in this list, and each pair assigns both of its labelled tokens to a unique class. Thus all thirty tokens are assigned exactly once. Classes 0,1,2 each contain two tokens: the three pairs at frequencies 1–3 form the three edges on these labels. Classes 3,4,5 each contain eight tokens: frequencies 4–7 join 3 with 5, frequencies 8–11 join 3 with 4, and frequencies 12–15 join 5 with 4, with four edges in each group. All six classes are therefore nonempty, and their token counts total 3·2+3·8=30. Every displayed pair has different endpoints, proving all separation requirements.

Denote the six independent fair class bits by

    a=e_0, b=e_1, c=e_2, d=e_3, e=e_4, f=e_5.

Here a,b,c,d,e,f are scalars in {0,1}, not frequency vectors. For a row x=(x_1,x_2,x_3,x_4), put

    u=(-1)^{x_1}, v=(-1)^{x_2}, w=(-1)^{x_3}, t=(-1)^{x_4}.

As x ranges over F_2^4, the sign tuple (u,v,w,t) ranges bijectively over {−1,1}^4. In particular, the zero row is the included tuple (1,1,1,1).

For frequency i let χ_i=(-1)^{i·x}. Then

    L_(i,0)(x)=(1−χ_i)/2,
    L_(i,1)(x)=(1+χ_i)/2.

If its endpoint classes are p,q, their contribution to the row score is consequently

    e_p L_(i,0)(x)+e_q L_(i,1)(x)
      =(e_p+e_q)/2+(e_q−e_p)χ_i/2.                    (1)

The part in (1) independent of the row sums, using the proved class sizes, to

    K=a+b+c+4(d+e+f).                                 (2)

The characters at frequencies 1,2,3 are u,v,uv. The characters at frequencies 4–7 are w,uw,vw,uvw; those at 8–11 are t,ut,vt,uvt; those at 12–15 are wt,uwt,vwt,uvwt. Inserting the endpoint pairs into (1) gives the complete row score

    R(u,v,w,t)=K+P(u,v,w,t)/2,

where

    P(u,v,w,t)=B(u,v)+(1−u)(1+v)Q(w,t),               (3)
    B(u,v)=(a−c)u+(b−c)v+(a−b)uv,
    Q(w,t)=(f−d)w+(e−d)t+(e−f)wt.

To verify the factor in (3) explicitly, the coefficient of w over frequencies 4–7 is

    (f−d)(1−u+v−uv)=(f−d)(1−u)(1+v).

The coefficient of t from 8–11 is the same factor times e−d, and the coefficient of wt from 12–15 is that factor times e−f. This accounts for all fifteen frequencies and both tokens at each frequency.

## 3. Exact maximum over all sixteen rows

Direct substitution of the four sign pairs gives

| (u,v) | B(u,v) | (1−u)(1+v) |
| --- | --- | --- |
| (1,1) | 2(a−c) | 0 |
| (1,−1) | 0 | 0 |
| (−1,1) | 2(b−a) | 4 |
| (−1,−1) | 2(c−b) | 0 |

Likewise, direct substitution in Q gives

| (w,t) | Q(w,t) |
| --- | --- |
| (1,1) | 2(e−d) |
| (1,−1) | 2(f−e) |
| (−1,1) | 0 |
| (−1,−1) | 2(d−f) |

Let M=max_(w,t) Q(w,t). If d=e=f, all entries in the second table are zero, so M=0. If they are not all equal, at least one of e−d, f−e, d−f is positive: otherwise the three nonpositive inequalities give e≤d≤f≤e and force equality. As d,e,f are bits, each of these differences lies in {−1,0,1}. Thus in the nonconstant case the largest difference is exactly 1 and M=2. We have proved

    M = 0 if d=e=f,
    M = 2 otherwise.                                 (4)

Every row is represented by one entry of the first table and one of the second. Hence (3), with the nonnegative factor shown in the first table, gives the exact maximum

    max P=max{2(a−c), 0, 2(c−b), 2(b−a)+4M}.          (5)

There is no upper relaxation in (5): the first three values occur for every choice of (w,t) at their specified (u,v), and the fourth occurs for (u,v)=(−1,1) and a pair (w,t) attaining M.

If d,e,f are nonconstant, (4) makes the fourth entry in (5) equal to 8+2(b−a), which is at least 6. Every other entry in (5) is at most 2. Therefore

    max P=8+2(b−a)   when d,e,f are nonconstant.        (6)

If d=e=f, (5) is twice the maximum of a−c, 0, c−b, b−a. When a=b=c the maximum is zero. When they are nonconstant, at least one of the three differences is positive: if all were nonpositive, then a≤c≤b≤a would force equality. Their values again lie in {−1,0,1}. Consequently

    max P=0   when d=e=f and a=b=c,
    max P=2   when d=e=f and a,b,c are nonconstant.    (7)

Equations (6)–(7) specify the exact maximum for every one of the sixty-four six-bit assignments, and (5) proves attainment by an included row in every case.

## 4. Exact expectation over the complete six-bit cube

Each of the eight assignments to a triple of independent fair bits has probability 1/8. Exactly two assignments are constant, namely 000 and 111, and the other six are nonconstant. The low and high triples are independent because their class bits are distinct.

For any fixed nonconstant high triple, averaging (6) over all eight low triples gives

    E_(a,b,c)[max P]=8+2(E[b]−E[a])=8,

since E[a]=E[b]=1/2. For either constant high triple, (7) gives conditional expectation

    E_(a,b,c)[max P]=(2/8)·0+(6/8)·2=3/2.

Thus

    E[max P]=(6/8)·8+(2/8)·(3/2)
             =6+3/8=51/8.                            (8)

For an explicit full-cube sum, the six nonconstant high triples each contribute a sum of 8·8=64 over the low cube, and the two constant high triples each contribute 6·2=12. The sum of max P over all sixty-four assignments is therefore 6·64+2·12=408, in agreement with (8).

From (2), linearity of the finite average gives

    E[K]=3/2+4·(3/2)=15/2.                            (9)

For every fixed bit assignment K is row-independent, so the exact row maximum is K+(max P)/2. No independence between K and max P is required to average this identity. Combining (8) and (9) with the definition of A_4 gives

    A_4(pi)=E[K]+(1/2)E[max P]
           =15/2+51/16
           =171/16.

Equivalently, the sum of K over the full bit cube is 64·15/2=480; the sum of exact row maxima is 480+408/2=684; and 684/64=171/16.

This proves the exact attainment claim with all nonemptiness, separation, bit assignments, and rows accounted for. It establishes only the specified witness and its value. It does not establish the missing universal upper bound, any none-sharp property, promotion, independent-family audit status, or full campaign completion.
