# HYPERPLANE_RECURSION W1 early proof v1

Status: candidate. Hand derivation; no executable mathematical computation.

## Fresh folding derivation

For a=(u,v), x=(y,t), let d_a=e_(c(a,1))-e_(c(a,0)), and chi_u(y)=(-1)^(u dot y). A complementary pair contributes (e_(c(a,0))+e_(c(a,1)))/2+d_a chi_u(y)(-1)^(vt)/2. Therefore, with T the sum of all token bits,

max score = T/2 + max_y(F(y)+|G(y)|)/2,

where F=sum_(u!=0)d_(u,0)chi_u and G=sum_u d_(u,1)chi_u. All original class identities are retained. In dimension four E(T/2)=15/2, while the restricted H expectation is 7/2+E max F/2. Subtraction gives A_4=A_3(H)+4+E Delta/2.

## Two-peak states and endpoint-sharing classification

Put p=e_P1-e_P0 and q=e_Q1-e_Q0. Summing the four characters in each half of the u-space gives

G(y)=4(p+q)1_(y=0)+4(p-q)1_(y=w).

Since each pair is separated, their two unordered endpoint pairs have intersection size 2, 1, or 0. These are the complete possibilities (respectively 2, 3, or 4 distinct endpoint classes). Orientations affect which of 0,w receives a lone height-eight peak; they do not affect whether there are zero, one, or two active differences.

If both differences vanish, Delta=0. If exactly one is nonzero, both absolute peaks have height four. If both are nonzero, one absolute peak has height eight and the other is zero. Thus if M=max F, the exactly-one-active increment is [4-M+max(F(0),F(w))]_+. On a both-active state with peak row r, Delta=8-M+F(r): any row difference of F is bounded by eight, because exactly four H characters change sign between distinct rows.

The probabilities of (neither, exactly one, both) are (1/2,0,1/2), (1/4,1/2,1/4), and (1/4,1/2,1/4), respectively. In the three-endpoint case the active-both pattern fixes which peak has height eight; in the four-endpoint case both peak choices occur.

## Candidate counterexample with three endpoint classes

Use distinct A,B,C. Put every H pair in (A,C), every coset pair with u dot w=0 in (A,B), and every coset pair with u dot w=1 in (B,C). Then U=e_C-e_A and F(y)=U(8*1_(y=0)-1).

When all three bits agree, both differences vanish and Delta=0 (probability 1/4). When A=C differs from B, both differences are active, F=0, and Delta=8 (probability 1/4). When A differs from C, exactly one difference is active. For U=1, M=7 and max(F(0),F(w))=7. For U=-1, M=1 and max(F(0),F(w))=1 because w!=0. In both cases Delta=4 (total probability 1/2). Hence E Delta=4, refuting the proposed unconditional 13/4 bound, and also 53/16 for this selected H if its nonsharpness is confirmed.

The restricted H score has E max F=2, hence A_3(H)=9/2. Therefore A_4=9/2+4+2=21/2, below the target by 3/16. This auxiliary refutation is not a target refutation. A later deliverable will verify every other hyperplane without relying on the kill's results.
