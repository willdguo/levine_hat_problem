"""Exact capped-mark inequalities from the cubic-response histogram of a binary segment."""
from fractions import Fraction as F
from functools import lru_cache

@lru_cache(None)
def histogram(size,ambient=F(1)):
    assert F(0)<=size<=ambient<=1 and ambient.numerator==1 and ambient.denominator&(ambient.denominator-1)==0
    if not size:return ((ambient,F(0)),)
    if size==ambient:return ((ambient,ambient**2),)
    top=ambient
    while top>size:top/=2
    if size==top:
        return tuple((z,v) for z,v in ((top,top**2),(ambient-top,F(0))) if z)
    tail=size-top
    rows=[(ambient-2*top,F(0)),(top,top**2+3*tail**2)]
    rows.extend((mass,3*top*tail+value) for mass,value in histogram(tail,top))
    hist={}
    for mass,value in rows:
        if mass:hist[value]=hist.get(value,F(0))+mass
    return tuple((mass,value) for value,mass in sorted(hist.items(),reverse=True))


def price(hist,bound,z):
    left=bound;cost=F(0)
    for mass,value in hist:
        if value<=z or left==0:break
        allocate=min(mass,left);cost+=allocate*(value-z);left-=allocate
    return cost


def augment(system,m,n,p,q,lex):
    import numpy as np
    from r26_conditional_verify import lower_integer,upper_integer
    g,b,*rest=system;rows=[];rhs=[]
    for hi,target_color in ((q,True),(1-p,False)):
        distribution=histogram(lex.dyadic_above(hi))
        for is_high,start,cap,mark_mass in ((True,15,4+n,q),(False,10,5-m/2,1-p)):
            special=(4 if is_high else 3) if target_color else (1 if is_high else 0)
            for z in sorted({r for _,r in distribution}|{F(0)}):
                charge=4*cap*price(distribution,mark_mass,z)
                for complement in (False,True):
                    row=[F(0)]*g.shape[1]
                    for k in range(5):
                        population=k if is_high else 4-k
                        if population==0:continue
                        x=int(k==special)-z
                        row[start+k]+= -x if complement else x
                        if complement:row[k]+=cap*population*x
                    rows.append([lower_integer(v) for v in row]);rhs.append(upper_integer(charge))
    return np.vstack((g,np.asarray(rows,dtype=g.dtype))),np.r_[b,np.asarray(rhs,dtype=b.dtype)],*rest
