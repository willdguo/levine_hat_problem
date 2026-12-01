"""Positive-definite kernel-weight cuts after sign normalization."""
from fractions import Fraction as F
from math import comb


def augment(system,m,n,p,q,count_rows):
    import numpy as np
    from r26_conditional_verify import lower_integer,upper_integer
    assert F(3,4)<=m<=n<=1 and F(1,2)<=p<=q<=1
    g,rhs,*rest=system
    rows=[];limits=[];cap=3*(2-m/2)
    for want_high,l,u in ((True,p,q),(False,1-q,1-p)):
        which=4 if want_high else 0
        for i in range(9):
            nu=F(i,8);coeff=[F(0)]*g.shape[1];coeff[which]=-cap
            for k in range(5):
                j=k if want_high else 4-k
                c=comb(j,2) if j>=2 else 0
                polynomial=[F(j==4),0,-nu*c,0,4*nu+nu*nu]
                coeff[5+k]=count_rows.bernstein_lower(polynomial,l,u)
            rows.append([lower_integer(x) for x in coeff])
            limits.append(upper_integer(cap*(nu*nu-2*nu)*l**4))
    return np.vstack((g,np.asarray(rows,dtype=g.dtype))),np.r_[rhs,np.asarray(limits,dtype=rhs.dtype)],*rest
