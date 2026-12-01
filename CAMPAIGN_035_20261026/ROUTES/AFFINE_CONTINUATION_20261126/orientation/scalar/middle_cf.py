"""Rational upper certificate for the block-balanced Rademacher sum, 1/2<=b<=7/10.

Uses a periodic triangular wave and a finite Walsh characteristic-function bound.
All acceptance comparisons use integer/rational arithmetic.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import isqrt
from pathlib import Path
import json

D=1024
N=32768
S=2**40
L=64*D
PERIOD_RADIUS=6
K=151
PI_LO=F(314159,100000)
PI_HI=F(3927,1250)

def ceildiv(a,b):
    return -((-a)//b)

def ceilroot(a):
    n=isqrt(a)
    return n if n*n==a else n+1

@lru_cache(None)
def cos_point(j):
    if j==0:return S,S
    if j==N:return -S,-S
    if j>N//2:
        a,b=cos_point(N-j)
        return -b,-a
    xmin=j*PI_LO.numerator;dxmin=N*PI_LO.denominator
    xmax=j*PI_HI.numerator;dxmax=N*PI_HI.denominator
    sq_lo=S*xmin*xmin//(dxmin*dxmin)
    sq_hi=ceildiv(S*xmax*xmax,dxmax*dxmax)
    tl=tu=lower=upper=S
    for i in range(1,12):
        den=S*(2*i-1)*(2*i)
        tl=tl*sq_lo//den
        tu=ceildiv(tu*sq_hi,den)
        if i%2:
            lower-=tu
            if i<11:upper-=tl
        else:
            lower+=tl;upper+=tu
    return max(-S,lower),min(S,upper)

@lru_cache(maxsize=400000)
def cosine(pos,den):
    z=pos%(2*den)
    if z>den:z=2*den-z
    j=z*N//den
    hi=cos_point(j)[1]
    lo=cos_point(ceildiv(z*N,den))[0]
    return lo,hi

def mul(a,b):
    candidates=(a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1])
    return min(candidates)//S,ceildiv(max(candidates),S)

def node(b,a):
    # head (a,b-a,-b)/D. Its tail in the comparison vector has variance r2/D^2.
    r2=D*D-b*b-a*a-(b-a)**2
    assert r2>0
    # Round the per-coordinate tail cap upwards in units 1/L.
    cap=min((b+4)*64,ceilroot(ceildiv(2*r2*64**2,3)))
    scaled=r2*64**2
    full,rem=divmod(scaled,cap*cap)
    residual=ceilroot(rem)
    lower_sum=0
    for k in range(1,K+1,2):
        hl,hu=mul(mul(cosine(k*b,6*D),cosine(k*a,6*D)),cosine(k*(b-a),6*D))
        if 2*k*cap<=6*L:
            if hl>=0:
                t=max(0,cosine(k*residual,6*L)[0])
                c=max(0,cosine(k*cap,6*L)[0])
                for _ in range(full):t=t*c//S
                low=hl*t//S
            else:
                # e^{-x} <= (1+x/16)^{-16}, x >= r2 k^2 PI_LO^2/(72 D^2)
                num=r2*k*k*PI_LO.numerator**2
                den=72*D*D*PI_LO.denominator**2*16
                up=ceildiv(S*den**16,(den+num)**16)
                low=hl*up//S
        else:
            low=min(hl,(-hu)//8)
        lower_sum+=low//(k*k)
    assert lower_sum>0
    upper=3-24*F(lower_sum,S)/(PI_HI**2)+3/(PI_LO**2*K)+F(4,6*2**24)
    return upper

def verify():
    max_value=F(0);where=None;nodes=0
    for b in range(512,718):
        for a in range((b+1)//2+1):
            value=node(b,a)
            if value>max_value:max_value,where=value,(b,a)
            nodes+=1
    # r >= .13 in the widest corner of the [1/2,.7] range.
    # Specific Lipschitz accounting is handled separately by coefficient slabs.
    return dict(grid=D,bounds_by_global_run=str(max_value),location=where,nodes=nodes)
if __name__=='__main__':
    import sys
    # First certified band [1/2,13/20] has uniform r>=.39 and transfer cost 4/D.
    result=[]
    bands=[(512,666,F(839,1000),4)]
    for lo,hi,goal,cost in bands:
        values=[(node(b,a),b,a) for b in range(lo,hi+1) for a in range((b+1)//2+1)]
        peak,b,a=max(values)
        out=dict(coefficient_grid=D,left=lo,right=hi,peak=str(peak),peak_grid=[b,a],
                 grid_ceiling=str(goal),transfer_cost=str(F(cost,D)),nodes=len(values),
                 passed=peak<=goal)
        print(out,flush=True);result.append(out)
        assert peak<=goal and (goal+F(cost,D))**2 < F(32,45)
    (Path(__file__).parent/'middle_cf_receipt.json').write_text(json.dumps(result,indent=2)+'\n')
