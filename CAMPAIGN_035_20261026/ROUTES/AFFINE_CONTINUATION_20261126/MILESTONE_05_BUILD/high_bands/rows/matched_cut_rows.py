"""Local simultaneous row/column cut caps from MATCHED_CUT_CAPS.md."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from itertools import product,combinations
from math import gcd

@lru_cache(None)
def partitions(k,least=1):
    if k==0:return ((),)
    return tuple((j,)+tail for j in range(least,k+1) for tail in partitions(k-j,j))

@lru_cache(None)
def support_lines(k,r,l,a,failed=None):
    low=4-k;h=min(2,k) if a>=l else max(0,k-2)
    c=max(low*l+k*a,2*r+2*l+(a-l)*h)
    v11=3*r+low*l+2*a*k;v10=2*c
    v00={};v01={}
    for j in range(k+1):
        slots=[4*a]*j+[2*l]*low+[0]*(k-j)
        v00[j]=max(2*low*l+4*a*j,4*r+sum(sorted(slots,reverse=True)[:2]))
        v01[j]=3*r+low*l+2*a*j
    laws=[]
    for group in partitions(k):
        odd=any(v%2 for v in group)
        if failed is False and odd:continue
        oddfrac=(F(1,2) if odd else F(1)) if failed is True else F(0)
        counts=Counter(sum(bit*n for bit,n in zip(bits,group)) for bits in product((0,1),repeat=len(group)))
        laws.append((oddfrac,[(j,F(mult,1<<len(group))) for j,mult in counts.items()]))
    top=max([0,v10-v11+(2*a if failed else 0)]+[v01[j]-v00[j] for j in range(k+1)])
    # On each unit interval every constituent maximum is affine. Include
    # crossings between the finitely many partition expectations.
    def mean(case,z):
        oddfrac,law=case
        one=(1-oddfrac)*max(v11,v10-z)+oddfrac*max(v11-2*a,v10-z)
        return (one+sum(prob*max(v00[j],v01[j]-z) for j,prob in law))/2
    zs={F(z) for z in range(top+1)}
    for z in range(top):
        affine=[(mean(law,z),mean(law,z+1)-mean(law,z)) for law in laws]
        for (v,s),(w,t) in combinations(affine,2):
            if s==t:continue
            x=(w-v)/(s-t)
            if 0<x<1:zs.add(z+x)
    return tuple((z,max(mean(law,z) for law in laws)) for z in sorted(zs))

def augment(system,mode,m,n,joint):
    import numpy as np
    from r26_conditional_verify import lower_integer
    g,b,blocks,*rest=system;width=blocks[0].shape[1]
    graph=mode in (36,40,41);assert graph or mode==25
    raw=width-10-(11 if mode in (40,41) else 0)
    rows=set()
    for k in range(1,5):
        for r,l,a in product(range(4),range(4),(1,2,3)):
            if not (r or l) or gcd(r,l,a)!=1:continue
            cap=min(max((3*r+(4-k)*l)*(1-x/2)+z*(1-x)/2+constant+
                        (0 if graph else a*k*(3*x/2-1)) for x in (m,n))
                    for z,constant in support_lines(k,r,l,a))
            older=max(joint.joint_bound(k,(r,l,a),x) for x in (m,n))
            other=max(joint.joint_bound(k,(r,l,0),x) for x in (m,n))+a*k*(2 if graph else 1+3*n/2)
            failed_adjust=None
            if graph and k==4:
                def refined(failed):
                    return min(max((3*r+(4-k)*l)*(1-x/2)+z*(1-x)/2+c for x in (m,n))
                               for z,c in support_lines(k,r,l,a,failed))
                keep=refined(False);bad=refined(True);failed_adjust=keep-bad;cap=keep
            if cap>=min(older,other) and (failed_adjust is None or failed_adjust<=0):continue
            row=[F(0)]*width;row[k]=-cap;row[5+k]=r;row[10+k]=l;row[15+k]=a
            if graph:row[raw+k-1]=-2*a
            if failed_adjust is not None:row[raw+4]=failed_adjust
            rows.add(tuple(lower_integer(w) for w in row))
    if not rows:return system
    aug=np.asarray(sorted(rows),dtype=blocks[0].dtype)
    return (g,b,[np.vstack((blk,aug)) for blk in blocks],*rest)
