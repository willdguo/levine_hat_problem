"""Exact maximal-line sparse estimate with a marked zero-high flag."""

from fractions import Fraction as F
from pathlib import Path
import argparse
import json

from r24_flat_verify import ROOT, SIMPLEX, lift, span
from r26_flat_line_verify import (GRID,TILTS,affine_sum,fits,local_profiles,
                                  rectangle_deficits)
import r26_flat_zero_verify as zero


TIGHT=Path(__file__).with_name("r26_flat_line_tight.json.gz")
GOAL=F(317,500)


def omitted_leader():
    catalogue=json.loads((ROOT/"r24_flat_certificates.json").read_text())
    weight=[min((lift(s)^row).bit_count() for row in SIMPLEX) for s in range(2048)]
    minima=[]
    for key in catalogue:
        b=tuple(map(int,key.split(",")))
        if len(b)!=5:
            continue
        v=set(span(b))
        inside=sum(weight[s] for s in v)
        minima.append(min(inside+sum(weight[s^x] for s in v)
                          for x in range(2048) if x not in v))
    assert sorted(minima)==[176,176,176,176,186,186,188]


def lower_low(ml,mr,lo,hi,zero_range=None):
    low,high,cap=(zero.LOW,zero.HIGH,zero.CAP) if zero_range is None else zero_range
    if ml<low or mr>high:
        return F(0)
    deficit=max(F(0),1-mr/2-cap)
    # P0 contains the nonnegative fourth factorial moment. The cubic
    # contribution decreases everywhere. Add the lower energy at lo.
    p0=max(F(0),1-7*hi+21*hi**2-28*hi**3+7*lo**4/(1-lo))
    # For a marked low position, (k-2)(k-3)/6 >= 1_{k=0}. The first
    # two marked factorial moments bound its expectation by 1-3w+4w^2.
    return deficit*p0/max(1-3*x+4*x**2 for x in (lo,hi))


def near_box(profiles,m,n,a,b,target,subdivisions=64):
    ml,mr,al=F(m,GRID),F(n,GRID),F(a,GRID)
    dm=1-ml/2
    t0=ml-dm
    t1=3*mr/2-1
    if dm<=target and al>=2*t1:
        return True
    d5=max(F(0),(7*ml-5)/2)
    # A <= 2M+d+27 <= 30: all three signed pair scores are >=-9.
    # At A>=1 use only the global inequality wA<=2h+l.
    ds=None if al>=1 else rectangle_deficits(profiles,m,n,a,b)
    cuts=sorted({F(i,subdivisions) for i in range(1+(5*subdivisions)//16)}
                |{F(0),F(1,4),F(9,32),F(5,16)})
    for lo,hi in zip(cuts,cuts[1:]):
        hbounds=[(F(0),F(0))]
        if lo>=F(1,4):
            hbounds.append((-d5/4,d5))
        if lo>=F(9,32):
            hbounds.append(((d5-5*t1)/16,t1))
        l0=lower_low(ml,mr,lo,hi)
        costs=[(l0/2,al/2)]
        for h0 in hbounds:
            costs.append(affine_sum(h0,(l0,0)))
        if ds is not None:
            for t in TILTS:
                z0,z1,z2=(ds[j,t] for j in range(3))
                if z0+z2<2*z1:
                    q=(z0/4,(z2-z0)/2)
                elif hi<=F(1,4):
                    q=(z0/4,z1-z0)
                else:
                    q=((2*z1-z2)/4,z2-z1)
                for h0 in hbounds:
                    costs.append(affine_sum(q,h0,1-t))
                costs.append((q[0]/(2-t),(q[1]+(1-t)*al)/(2-t)))
        if not fits([affine_sum((dm,t0),z,-1) for z in costs],lo,hi,target):
            return False
    return True


def run(profiles,target,subdivisions=64):
    start=F(12,5)*(target-F(1,3))
    assert start*GRID==int(start*GRID)
    count=0
    def visit(m,n,a,b):
        nonlocal count
        if near_box(profiles,m,n,a,b,target,subdivisions):
            count+=1
            return
        if a>=GRID or n-m>=b-a:
            v=(m+n)//2
            assert m<v<n,(m,n,a,b)
            visit(m,v,a,b)
            visit(v,n,a,b)
        else:
            v=(a+b)//2
            assert a<v<b,(m,n,a,b)
            visit(m,n,a,v)
            visit(m,n,v,b)
    for m,n in [(int(start*GRID),int(zero.HIGH*GRID)),(int(zero.HIGH*GRID),GRID)]:
        visit(m,n,0,GRID)
        visit(m,n,GRID,30*GRID)
    return count


if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--target",type=F,default=GOAL)
    parser.add_argument("--subdivisions",type=int,default=128)
    args=parser.parse_args()
    omitted_leader()
    print(f"Checked rank-six extensions and {zero.verify()} zero-high duals.",flush=True)
    profiles=local_profiles(TIGHT,F(19,2),14981)
    print("Checked 14,981 signed-score duals on 3,380 marked flags.",flush=True)
    print(f"Certified sparse S<={args.target} on {run(profiles,args.target,args.subdivisions)} rectangles.")
