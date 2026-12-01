"""Fixed common-exterior-surplus comparisons, all groups use the same branch."""
from fractions import Fraction as F


def ranges(m,n,target,ceiling,z0,z1):
    m,n,target,ceiling,z0,z1=map(F,(m,n,target,ceiling,z0,z1))
    assert F(3,4)<=m<=n<=1 and F(5,8)<=target<=ceiling
    assert 0<=z0<=z1<=4*(F(3,2)-m/4-2*target)
    return max(F(0),F(3,2)-n/4-2*ceiling-z1/4),F(3,2)-m/4-2*target-z0/4


def augment(system,m,n,target,ceiling,z0,z1):
    import numpy as np
    from r26_conditional_verify import lower_integer,upper_integer
    dl,du=ranges(m,n,target,ceiling,z0,z1)
    if dl>du:raise ValueError('Inconsistent fixed surplus and signed score band')
    g,b,blocks,*tail=system
    extra=np.zeros((2,g.shape[1]),dtype=g.dtype)
    extra[0,5:10]=lower_integer(-1);extra[1,5:10]=lower_integer(1)
    result=[]
    for block in blocks:
        loc=np.zeros((2,block.shape[1]),dtype=block.dtype)
        for k in range(5):
            loc[0,k]=lower_integer(min((k-2)*(3*x/2-1)+z0 for x in (m,n)))
            loc[1,k]=lower_integer(min(-(k-2)*(3*x/2-1)-z1 for x in (m,n)))
            loc[0,10+k]=loc[0,15+k]=lower_integer(-1)
            loc[1,10+k]=loc[1,15+k]=lower_integer(1)
        result.append(np.vstack((block,loc)))
    return np.vstack((g,extra)), np.r_[b,upper_integer(-3*dl),upper_integer(3*du)],result,*tail
