"""Cross-group consistency of the common exterior deficit with the kernel mean."""
from fractions import Fraction as F


def augment(system, intervals, m,n,t):
    import numpy as np
    from r26_conditional_verify import lower_integer,upper_integer
    g,b,blocks,tags,(old_cross,limits),aux=system
    cap=6-m-8*t
    assert F(3,4)<=m<=n<=1 and t>F(5,8) and cap>=0
    rr=F(3,4)*cap
    # s>=0 and R>=0 force ER<=3cap/4.
    knots=[rr*F(i,8) for i in range(9)]
    rules=['low','upper','mid-low','mid-high'];coupling=[]
    bounds=[4*z*z/3 for z in knots for rule in rules]
    for inc,prior,block in zip(intervals,old_cross,blocks):
        lo,hi,*_=inc
        low=max(F(0),3*(1-n/2-hi));high=3*(1-m/2-lo)
        assert low<=high
        rows=[]
        for z in knots:
            for rule in rules:
                mirror=rule=='upper' or (rule=='mid-low' and low>=z) or (rule=='mid-high' and high<=z)
                a=high if mirror else low
                coef=8*z/3-cap+(cap if mirror else 0)
                row=[F(0)]*block.shape[1]
                for k in range(5):
                    row[5+k]=coef
                    row[k]=-a*max((k-2)*(3*x/2-1) for x in (m,n))-(cap*a if mirror else 0)
                    row[10+k]=a;row[15+k]=a
                rows.append([lower_integer(v) for v in row])
        coupling.append(np.vstack((prior,np.asarray(rows,dtype=prior.dtype))))
    assert len(coupling)==len(blocks)==len(intervals)
    return g,b,blocks,tags,(coupling,np.r_[limits,np.asarray([upper_integer(v) for v in bounds],dtype=limits.dtype)]),aux
