"""Rooted cubic and unrooted quartic additive-count upper bounds for the exterior."""
from fractions import Fraction as F
from functools import lru_cache

def dyadic_above(x, bits=20):
    x=F(x)
    if x.denominator & (x.denominator-1)==0:
        return x
    scale=2**bits
    return F(-(-x.numerator*scale//x.denominator),scale)

@lru_cache(None)
def rooted(x):
    """Density of triples (u,v,u+v) in a binary initial segment at dyadic x."""
    if x==0 or x==1:
        return x
    if x<F(1,2):
        return rooted(2*x)/4
    return (1+3*(2*x-1)**2)/4

@lru_cache(None)
def four(x):
    """Density of binary zero-sum quadruples in an initial segment."""
    if x==0 or x==1:
        return x
    if x<F(1,2):
        return four(2*x)/8
    y=2*x-1
    return (1+6*y*y+four(y))/8

def augment(system,m,n,p,q):
    import numpy as np
    from r26_conditional_verify import lower_integer,upper_integer
    g,b,*rest=system
    hi,lo=dyadic_above(q),dyadic_above(1-p)
    rows=[];limits=[]
    for index,cap in ((4,four(hi)),(0,four(lo))):
        row=[0]*g.shape[1];row[index]=1
        rows.append(row);limits.append(cap)
    for start,maximum,which,cap in (
        (15,4+n,4,rooted(hi)),(15,4+n,1,rooted(lo)),
        (10,5-m/2,3,rooted(hi)),(10,5-m/2,0,rooted(lo))
    ):
        row=[0]*g.shape[1]
        complement=[0]*g.shape[1]
        for k in range(5):
            price=int(k==which)-cap
            row[start+k]=price
            complement[start+k]=-price
            population=k if start==15 else 4-k
            complement[k]=maximum*population*price
        rows.extend((row,complement));limits.extend((0,0))
    extra=np.asarray([[lower_integer(x) for x in row] for row in rows],dtype=g.dtype)
    rhs=np.asarray([upper_integer(x) for x in limits],dtype=b.dtype)
    return np.vstack((g,extra)),np.r_[b,rhs],*rest
