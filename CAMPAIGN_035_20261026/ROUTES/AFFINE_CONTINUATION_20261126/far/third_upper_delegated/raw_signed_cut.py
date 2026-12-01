"""Finite cut support with the actual raw-high mark, from RAW_SIGNED_CUT.md."""
from itertools import combinations
from math import gcd
from fractions import Fraction as F
from functools import lru_cache


def directions(k,sign):
    b=4-k
    return [(3,b,k,k*sign),(3,-b,-k,-k*sign)]+[
        (-1,b-4+2*j,k-2*j,(k-2*j)*sign) for j in range(max(0,k-2),min(2,k)+1)]


def det3(a,b,c):
    return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])


@lru_cache(None)
def rays(k,sgn):
    supports=directions(k,sgn)
    planes=[tuple(int(i==j) for j in range(4)) for i in range(4)]
    planes.extend(tuple(x-y for x,y in zip(v,w)) for v,w in combinations(supports,2))
    output=set()
    for A,B,C in combinations(planes,3):
        cross=tuple((-1)**i*det3(A[:i]+A[i+1:],B[:i]+B[i+1:],C[:i]+C[i+1:]) for i in range(4))
        if max(cross)<=0:cross=tuple(-x for x in cross)
        if min(cross)<0 or cross[3]==0:continue
        norm=gcd(*cross)
        out=tuple(x//norm for x in cross)
        if max(out[:3]):output.add(out)
    return sorted(output)


def value(k,r,l,a,u,sign,x,graph):
    d=1-x/2
    cost=min(sum(i*j for i,j in zip((r,l,a,u),v)) for v in directions(k,sign))
    return (3*r+(4-k)*l)*(1+d)+a*k*(1+x)+u*k*(1-x)-d*cost+(0 if graph else u*k*(3*x/2-1))


def augment(system,mode,m,n,joint):
    import numpy as np
    from r26_conditional_verify import lower_integer
    g,b,blocks,*rest=system
    width=blocks[0].shape[1];graph=mode in (36,40,41);assert graph or mode==25
    raw=width-10-(11 if mode in (40,41) else 0)
    bank=set()
    for k in range(1,5):
        for sign in (-1,1):
            for r,l,a,u in rays(k,sign):
                old=max(joint.joint_bound(k,(r,l,a),x) for x in (m,n))
                cap=max(value(k,r,l,a,u,sign,x,graph) for x in (m,n))
                if cap>=old:continue
                row=[F(0)]*width;row[k]=-cap;row[k+5]=r;row[k+10]=l;row[k+15]=a
                if graph:row[raw+k-1]=-2*u
                bank.add(tuple(lower_integer(x) for x in row))
    if not bank:return system
    extra=np.array(sorted(bank),dtype=blocks[0].dtype)
    return (g,b,[np.vstack((blk,extra)) for blk in blocks],*rest)
