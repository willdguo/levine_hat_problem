"""Global marked-deficit rows from LEX_MARKED.md. Optional mathematical extension."""
from fractions import Fraction as F
from functools import lru_cache


def ceil_dyadic(x):
    x=F(x)
    if x.denominator & (x.denominator-1)==0:return x
    unit=2**20
    return F(-(-x.numerator*unit//x.denominator),unit)


@lru_cache(maxsize=None)
def profile(a):
    if a in (0,1):return ((F(1),a),)
    if a<F(1,2):
        layers=[(s/2,h/4) for s,h in profile(2*a)]+[(F(1,2),F(0))]
    else:
        b=2*a-1
        layers=[(F(1,2),(1+3*b*b)/4)]+[(s/2,(3*b+h)/4) for s,h in profile(b)]
    ans=[]
    for s,h in layers:
        if ans and ans[-1][1]==h:ans[-1]=(ans[-1][0]+s,h)
        else:ans.append((s,h))
    assert sum(s for s,_ in ans)==1 and all(x[1]>=y[1] for x,y in zip(ans,ans[1:]))
    return tuple(ans)


def augment(system,m,n,p,q):
    import numpy as np
    from r26_conditional_verify import lower_integer,upper_integer
    g,b,*rest=system
    specs=((15,4+n,4,q,q),(15,4+n,1,q,1-p),
           (10,5-m/2,3,1-p,q),(10,5-m/2,0,1-p,1-p))
    rows=[];rhs=[]
    for start,B,j,fc,ac in specs:
        f=ceil_dyadic(fc);a=ceil_dyadic(ac)
        remain=f;pieces=[]
        for size,h in profile(a):
            if not remain:break
            used=min(remain,size);pieces.append((used,h));remain-=used
        assert remain==0
        for tau in {h for _,h in pieces}:
            if tau==profile(a)[0][1]:continue
            bonus=4*B*sum(size*max(F(0),h-tau) for size,h in pieces)
            x=[F(0)]*g.shape[1];y=x.copy()
            for i in range(5):
                rate=int(i==j)-tau
                x[start+i]=rate;y[start+i]=-rate
                y[i]=B*(i if start==15 else 4-i)*rate
            rows.extend((x,y));rhs.extend((bonus,bonus))
    if not rows:return system
    nw=np.asarray([[lower_integer(z) for z in row] for row in rows],dtype=g.dtype)
    return (np.vstack((g,nw)),np.r_[b,[upper_integer(z) for z in rhs]],*rest)
