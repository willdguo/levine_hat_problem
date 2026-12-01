"""First exterior-count moment jointly with the three-position kernel deficit."""
from fractions import Fraction as F

def augment(system,intervals,m,n,p,q):
    import numpy as np
    from r26_conditional_verify import lower_integer
    g,rhs,blocks,*rest=system
    out=[]
    for (lo,hi,*_),block in zip(intervals,blocks,strict=True):
        a=max(F(0),3*(1-n/2-hi))
        b=min(F(15),3*(1-m/2-lo))
        assert a<=b
        extra=[]
        for e,s in ((q,1),(p,-1)):
            for anchor,direction in ((a,1),(b,-1)):
                row=np.zeros(block.shape[1],dtype=block.dtype)
                for k in range(5):
                    coefficient=s*direction*(k-4*e)
                    row[5+k]=lower_integer(coefficient)
                    row[k]=lower_integer(-anchor*coefficient)
                extra.append(row)
        out.append(np.vstack((block,extra)))
    return g,rhs,out,*rest
