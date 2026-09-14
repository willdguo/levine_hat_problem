# FIRST_LEVEL W1 working derivation — v1

Candidate scratch work; not a claim promotion. Inputs are recorded in INPUT_MANIFEST_W1_v1.md. Proof-first investigation, with no executable mathematical computation planned initially.

Let p_x = P(f=x), and m_c(x)=E[epsilon_c 1_(f=x)]. Then sum_x m_c(x)=0, |m_c(x)|<=p_x, sum_x p_x=1, and beta_(a,c)=sum_x chi_a(x)m_c(x). A common-output consequence is the contraction inequality

    sum_x |sum_c t_c m_c(x)| <= E |sum_c t_c epsilon_c|

for every real input coefficient vector t, by conditional expectation/Jensen. This preserves all sixteen row cells jointly. It may or may not characterize the first-level projection when C>=3. Its exact C=2 specialization should give the kill's independent sum/difference tests after allowing p or eliminating it.

The immediate tasks are: derive exact C=2 cell-vector geometry; determine whether all t contractions admit impossible C>=3 arrays; obtain a decisive support-function or endpoint-width obstruction.

## Proof discovery (no executable calculation)

Let v1=(1,1,1), v2=(1,-1,-1), v3=(-1,1,-1), v4=(-1,-1,1). Put m_c(x_i)=v_(i,c)/4 for four row labels, m_4=0, and all other cells zero. Then the three-column signed total variation equals E|t1 epsilon1+t2 epsilon2+t3 epsilon3| because the eight input sign vectors are exactly ±v_i. Extra independent input coordinates only increase the absolute expectation by Jensen. The column sums vanish and p_(x_i)=1/4 satisfies |m_c(x)|<=p_x. However, the valid four-cell inequality sum_i v_i dot m(x_i)<=2 is violated: left side 3. The RHS follows because max_i v_i dot epsilon is 3 for parity-positive triples and 1 for parity-negative triples, equally likely.

Every scalar sign function of these four cells has separately realizable first-level coefficients: constant gives 0; a two-versus-two split gives a signed dictator vector; a one-versus-three split gives ±v_i/2, realized by a signed three-input majority. Thus this is stronger than the kill's independent-character counterexample.

Use row labels x1=0,x2=e1,x3=e2,x4=e3 and four class columns. For frequency r=(a1,a2,a3), with a4 arbitrary, beta_r is respectively

    000: (0,0,0,0)
    100: (-1/2,1/2,1/2,0)
    010: (1/2,-1/2,1/2,0)
    001: (1/2,1/2,-1/2,0)
    110: (0,0,1,0)
    101: (0,1,0,0)
    011: (1,0,0,0)
    111: (1/2,1/2,1/2,0).

Each nonzero r occurs twice; r000 occurs once (a=e4). Endpoint ranges sum to 12+1=13. Choose ordered endpoint pairs (p0,p1), depending only on r, as 000:(1,2),100:(1,2),010:(2,1),001:(3,1),110:(1,3),101:(1,2),011:(2,1),111:(4,1). These attain every displayed range and define a separated four-class partition whose class graph is a star centered at 1. Every catalog graph contains a triangle, so all fifteen restrictions are nonsharp. The relaxed A is 15/2+13/4=43/4, above 171/16 by 1/16.

For self-audit of actual partition score, U=epsilon2-epsilon1, V=epsilon3-epsilon1, W=epsilon4-epsilon1. The rank-three character sum is H=U(alpha-beta)(1+gamma)+V(alpha beta-gamma)-W alpha beta gamma. Its maximum M=max(2V+W,-W,4|U|-2V+W). The rank-four centered maximum is max(-U,U+2M). Conditional on epsilon1=+1 use U=-2i,V=-2j,W=-2k. In lexicographic (i,j,k) order the eight centered maxima are 0,4,8,4,14,10,22,18 (sum80). Conditional on epsilon1=-1 they are 0,4,8,12,18,22,10,14 (sum88). Thus physical centered mean is 168/16=21/2 and A=81/8. This table follows algebraically and has not been executed as code.

For C=2 the total-variation constraints are exactly ||m1+m2||1<=1 and ||m1-m2||1<=1, with zero column sums. Inverting the row-character transform takes the two requirements to B1±B2 in conv(D), exactly the kill's two independent support tests. Any pair of such zero-sum cell vectors can be realized by independently selecting probability vectors at the (++),(--) pair and at the (+-),(-+) pair; convexification of deterministic maps is exact for linear objectives.

Potential improvement beyond the obstructed relaxation: retain p and include affine contractions sum_x |alpha p_x + sum_c t_c m_c(x)| <= E|alpha+sum_c t_c epsilon_c|. These are also necessary by Jensen, and alpha=-1,t=(1,1,1,0) cuts the tetrahedral witness (left2, right3/2). No sufficiency or target bound is claimed for affine contractions.
