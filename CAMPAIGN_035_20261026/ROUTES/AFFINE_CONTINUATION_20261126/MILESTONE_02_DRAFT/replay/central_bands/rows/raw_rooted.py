"""Rooted count bounds on four nonnegative high marks stored in the actual graph LP."""
from fractions import Fraction as F


def augment(system,detail,m,n,p,q):
    import numpy as np
    from r26_conditional_verify import lower_integer
    from lex_counts import dyadic_above,rooted
    g,b,blocks,tags,(prior,limits),aux=system
    # r27_pair_graph_moments.augment appends ten positions ending in X1/2..X4/2.
    # Then charge_failed_squares appends one column at levels 30,31.
    # The component and superhigh modules append a further 5 and 11, respectively.
    physical_level={28:28,29:29,30:30,31:31,33:28,34:29,35:31,36:30,40:30,41:30}
    if detail not in physical_level:
        return system
    excluded=int(physical_level[detail] in (30,31))
    if detail in (33,34,35,36,40,41):excluded+=5
    if detail in (40,41):excluded+=11
    high_cap=3*n/2-1
    assert high_cap>=0 and F(1,2)<=p<=q<=1
    extra_cross=[]
    for block,old in zip(blocks,prior):
        w=block.shape[1];start=w-excluded-4;assert start>20
        rows=[]
        for which,bound in ((4,rooted(dyadic_above(q))),(1,rooted(dyadic_above(1-p)))):
            # coefficients of k*P_k, A_k, and X_k; X_k is stored divided by two.
            for mass,signed,raw in ((0,0,1),(high_cap,0,-1),(0,1,-1),(4,-1,1)):
                row=np.zeros(w,dtype=np.int64)
                for k in range(1,5):
                    cost=int(k==which)-bound
                    row[k]=lower_integer(cost*mass*k)
                    row[15+k]=lower_integer(cost*signed)
                    row[start+k-1]=lower_integer(2*cost*raw)
                rows.append(row)
        extra_cross.append(np.vstack((old,rows)))
    return g,b,blocks,tags,(extra_cross,np.r_[limits,np.zeros(8,dtype=limits.dtype)]),aux
