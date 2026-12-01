"""Sharpen common-window localization by exact global marked count laws.

All prices in this file are in integer matrix units. Therefore outward matrix
rounding of a local coefficient is floor, with no additional grid multiplier.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
from math import comb, floor
from pathlib import Path
import hashlib
import importlib.util

PREDECESSOR = '998da980fcc82d30817dfac32abe105542ace16cea41212b1855ced8e6db2b02'
HERE = Path(__file__).resolve().parent
PATH = HERE / 'stronger_rows.py'
assert hashlib.sha256(PATH.read_bytes()).hexdigest() == PREDECESSOR
_spec = importlib.util.spec_from_file_location('central628_rooted_base', PATH)
prior = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(prior)
LEVEL = 'rooted-window'


def differences(values):
    first = []
    while values:
        first.append(values[0])
        values = [b-a for a,b in zip(values,values[1:])]
    return first


def quadratic_min(a,b,c,lo,hi):
    points = [lo,hi]
    if a>0:
        vert = F(-b,2*a)
        if lo<vert<hi:
            points.append(vert)
    return min((a*x+b)*x+c for x in points)


@lru_cache(maxsize=8192)
def kernel_min(weights,p,q):
    """Minimum when the count is the sum of two independent matched-pair counts."""
    r0,r1,r2,r3,r4 = differences(weights)
    # f(x,z) = ax^2 + bxz + cz^2 + dx + ez + f0.
    a,b,c,d,e,f0 = 4*r2,4*r3,r4,4*r1,2*r2,r0

    def value(x,z):
        return (a*x+b*z+d)*x+(c*z+e)*z+f0

    # The four edges of p<=x<=q, 2x-1<=z<=x.
    possible = [quadratic_min(c,b*x+e,(a*x+d)*x+f0,2*x-1,x) for x in (p,q)]
    for slope,intercept in ((2,-1),(1,0)):
        possible.append(quadratic_min(a+b*slope+c*slope**2,
            b*intercept+2*c*slope*intercept+d+e*slope, c*intercept**2+e*intercept+f0,p,q))
    det=4*a*c-b*b
    if det:
        x=F(b*e-2*c*d,det)
        z=F(b*d-2*a*e,det)
        if p<=x<=q and 2*x-1<=z<=x:
            possible.append(value(x,z))
    # A stationary set of a singular quadratic meets the boundary if nonempty.
    return min(possible)


@lru_cache(maxsize=8192)
def exterior_min(weights,p,q):
    """Minimum price given a low or high marked root and its three other positions."""
    f0,f1,f2,f3=differences(weights)
    if f3>=0:
        # Lowest triple mass is 2x^2-x.
        a,b,c=3*f2+2*f3,3*f1-f3,f0
    else:
        # Highest triple mass is 1-3x+3x^2.
        a,b,c=3*f2+3*f3,3*f1-3*f3,f0+f3
    return quadratic_min(a,b,c,p,q)


@lru_cache(maxsize=8192)
def count_lines(weights,p,q):
    """Affine lower bounds a+4b*x for the unconditional mean count price."""
    w0,w1,w2,w3,w4=differences(weights)
    # Four positions have independent triples. Four-high mass lies in [x^4,x^3].
    poly = [w0,4*w1,6*w2,4*w3,w4] if w4>=0 else [w0,4*w1,6*w2,4*w3+w4,0]
    mid=(p+q)/2
    slopes={F(0),sum(F(j,4)*poly[j]*mid**(j-1) for j in range(1,5))}
    for i,j in combinations(range(5),2):
        b=F(weights[j]-weights[i],j-i)
        if all(weights[i]+b*(k-i)<=weights[k] for k in range(5)):
            slopes.add(b)
    bernstein=prior.source('count').bernstein_lower
    out=[]
    for b in sorted(slopes):
        altered=list(poly)
        altered[1]-=4*b
        lower=min(bernstein(altered,p,mid),bernstein(altered,mid,q))
        lower=max(lower,min(z-k*b for k,z in enumerate(weights)))
        out.append((lower,b))
    return out


def append(system,m,n,p,q,*,previous_ceiling=False):
    """Append only the strengthened localized rows to an already prepared central matrix."""
    import numpy as np
    m,n,p,q=map(F,(m,n,p,q))
    assert __debug__ and F(3,4)<=m<=n<=1 and F(1,2)<=p<=q<=1
    g,rhs,blocks,*tail=system
    t=prior.TARGET
    hi=prior.PREVIOUS_CEILING if previous_ceiling else t+prior.EPSILON
    if previous_ceiling:
        assert F(17,20)<=m<=n<=F(173,200)
    todo=set()
    for row,lim in zip(g,rhs):
        head=tuple(map(int,row))
        limit=int(lim)-head[20]*(t if head[20]>=0 else hi)-sum(min(0,x) for x in head[21:])
        todo.add((head[:20],limit))
    out=set()
    for prices,limit in todo:
        rho=kernel_min(prices[5:10],p,q)
        low=exterior_min(prices[10:14],p,q)
        high=exterior_min(prices[16:20],p,q)
        eta=hi if rho>=0 else t
        lows=[floor(low-3*rho/4)]*4+[0]
        highs=[0]+[floor(high-3*rho/4)]*4
        for a,b in count_lines(prices[:5],p,q):
            P=[floor(a+b*k-limit+min(rho*(6*(1-x/2)+F(3*k,4)*(3*x/2-1)-6*eta)
                                     for x in (m,n))) for k in range(5)]
            coeff=tuple(P+[0]*5+lows+highs)
            if max(coeff)>0:
                out.add(coeff)
    if not out:
        return system
    rows=np.asarray(sorted(out),dtype=blocks[0].dtype)
    width=blocks[0].shape[1]
    aug=np.pad(rows,((0,0),(0,width-20)))
    return g,rhs,[np.vstack((block,aug)) for block in blocks],*tail


def augment(system,mode,m,n,p,q,*,level=LEVEL,wedges=(),previous_ceiling=False):
    """From the original oriented parent, reconstruct the full named rooted-window level."""
    assert level==LEVEL
    system=prior.augment(system,mode,m,n,p,q,level='window',wedges=wedges,previous_ceiling=previous_ceiling)
    return append(system,m,n,p,q,previous_ceiling=previous_ceiling)


def self_check():
    """Exhaustively check the marked count-price inequalities on all colors in F2^3."""
    from collections import Counter
    prices=((0,1,-2,3,1),(4,-1,0,2,1),(-4,2,-1,3,-2),(5,1,4,-2,6))
    examples=0
    for mask in range(1<<8):
        if mask.bit_count()<4:
            continue
        edges=[(mask>>x)&1 for x in range(8)]
        theta=F(sum(edges),8)
        kernels=[Counter() for _ in range(8)]
        rooted=[Counter() for _ in range(8)]
        total=Counter()
        for x in range(8):
            for h in range(8):
                for b in range(8):
                    count=edges[x]+edges[x^h]+edges[x^b]+edges[x^h^b]
                    kernels[h][count]+=1
                    rooted[x][count]+=1
                    total[count]+=1
        for weights in prices:
            for p,q in ((theta,theta),(max(F(1,2),theta-F(1,16)),min(F(1),theta+F(1,16)))):
                r=kernel_min(weights,p,q)
                for hist in kernels:
                    assert sum(weights[k]*v for k,v in hist.items())>=64*r
                for idx,hist in enumerate(rooted):
                    e=edges[idx];u=exterior_min(weights[e:e+4],p,q)
                    assert sum(weights[k]*v for k,v in hist.items())>=64*u
                for a,b in count_lines(weights,p,q):
                    assert sum(weights[k]*v for k,v in total.items())>=512*(a+4*b*theta)
        examples+=1
    return examples

if __name__=='__main__':
    print('Checked all',self_check(),'dense colorings of the rank-three binary space')
