# ATTAINMENT-001 explicit six-class partition — v1

Status: candidate. Exact claim: the partition pi specified in the contract is all-separated and has A_4(pi)=171/16. This is an attainment result for the unrestricted partition optimum, not a none-sharp claim or a proof of the missing upper bound. No promoted dependencies are used. A bounded search suggested the object, but the proof below is analytic and does not use its numerical output as a premise.

Use low-bit-first frequency labels. The ordered pairs c(a,0),c(a,1), for a=1,...,15, are

    (2,0),(2,1),(1,0),(3,5),(5,3),(3,5),(5,3),
    (3,4),(4,3),(3,4),(4,3),(5,4),(4,5),(5,4),(4,5).

All endpoints of a pair differ; all six labels occur. These pairs assign all thirty labelled tokens exactly once to six nonempty classes, so pi is a valid all-separated partition.

For independent fair signs epsilon_c=2e_c-1, define chi_a(x)=(-1)^(a dot x), q_c(x)=sum_a[1_(c(a,0)=c)-1_(c(a,1)=c)]chi_a(x), and F(x)=sum_c epsilon_c q_c(x). Expanding L_(a,b)=(1-(-1)^b chi_a)/2 gives

    score(x,e)=15/2+(1/4)sum_c n_c epsilon_c-(1/4)F(x).

The middle term is row-independent with expectation zero, and simultaneous sign reversal preserves the law and sends F to -F. Therefore

    A_4(pi)=15/2+(1/4)E max_x F(x).                       (1)

Write x=(u_1,u_2,v_1,v_2), with u,v in F_2^2. The frequencies1,2,3 depend only on u. Their contribution is

    P(u)=(epsilon_2-epsilon_0)chi_1(u)
          +(epsilon_2-epsilon_1)chi_2(u)
          +(epsilon_1-epsilon_0)chi_3(u).                (2)

If epsilon_0,epsilon_1,epsilon_2 are all equal, P is identically zero. Otherwise exactly two of its three coefficients are nonzero and each is +2 or -2. The two associated distinct nonzero frequencies in F_2^2 are independent. Their two character signs can be chosen freely by u, so max_u P(u)=4 and |P(u)|<=4. The probability of this second case is6/8=3/4. Hence E max_u P(u)=3, and for any fixed u_0, E P(u_0)=0.

Let u_0=(1,0). For each outer coset t+{0,1,2,3}, with t=4,8,12, the listed endpoint order changes sign exactly when the lowest frequency bit is one. Consequently its signed character sum is

    sum_(a in t+{0,1,2,3}) (-1)^(lowest_bit(a)) chi_a(x)
        =4 1_(u=u_0) chi_t(v).                         (3)

This follows by factoring the four-term sum as (1+(-1)^(u_1+1))(1+(-1)^(u_2)), times chi_t(v). Thus the contribution of frequencies4,...,15 is 4 1_(u=u_0) H(v), where

    H(v)=(epsilon_3-epsilon_5)chi_4(v)
          +(epsilon_3-epsilon_4)chi_8(v)
          +(epsilon_5-epsilon_4)chi_12(v).              (4)

The same two-frequency argument as in (2) gives max_v H(v)=0 if epsilon_3,epsilon_4,epsilon_5 are all equal, and4 otherwise. These two cases have probabilities1/4 and3/4 and are independent of the signs in P.

Combining (2)-(4), the complete sixteen-row process is

    F(u,v)=P(u)+4 1_(u=u_0)H(v).                       (5)

If the last three signs are all equal, (5) reduces to P, so the conditional expected maximum is3. If they are not all equal, the maximum on rows with u=u_0 is P(u_0)+16. This is at least12 because |P|<=4. On rows with u!=u_0, F=P(u)<=4. Thus the global maximum in this case is exactly P(u_0)+16, whose conditional expectation is16, since the first three signs remain independent and E P(u_0)=0. No row, including zero, was omitted; the comparison explicitly accounts for rows outside u=u_0.

It follows that

    E max_x F(x)=(1/4)*3+(3/4)*16=51/4.

Substitution into (1) yields A_4(pi)=15/2+51/16=171/16. The construction proves the required matching lower bound for A_4(P_4). It does not claim that the fifteen restrictions are all nonsharp and does not resolve the remaining universal upper bound. All mathematical steps use only S-0001 and finite character/probability identities supplied here.

