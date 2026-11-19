"""Check the correlated maximal-line and Fano-moment proof with rational duals."""
import argparse
from fractions import Fraction as F
from functools import lru_cache
import gzip
import json
from math import comb
from pathlib import Path
import numpy as np

import r25_flat_deficit_verify as moments
import r25_flat_trade_verify as trade
import r26_flat_line_verify as line
import r26_flat_zero_verify as zero
from r26_flat_near_verify import lower_low

TARGET=F(79,125)
D=line.GRID
W=2**17
LOCAL=Path(__file__).with_name("r26_flat_line_wide.json.gz")
SAVE=Path(__file__).with_name("r26_flat_combined_moments.json.gz")


def fano_bounds(db,m,n):
    out={}
    for key,c in db.items():
        assert 2*D*int(np.abs(c).max())<2**62
        vals=D*c[...,0]+np.minimum(m*c[...,1],n*c[...,1])
        out[key]=F(int(vals.max(axis=1).min()),D*trade.SCALE)
    return out


def outside_line(z,t,lower_w):
    left,middle,right=[z[j,t] for j in range(3)]
    if left+right<2*middle:
        return left/4,(right-left)/2
    if lower_w<F(1,4):
        return left/4,middle-left
    return (2*middle-right)/4,right-middle


def high_only_available(m, target):
    if target < F(5, 8):
        return False
    if 2*m*m >= 1:
        return True
    if m < F(7, 10):
        return False
    delta = (1-m)/2
    correction = max(F(0), delta**2/(F(1, 2)-delta)-(3*m/2-1))
    return F(5, 8)+correction/4 <= target


def simple(m,n,a,w,v,ds,target,zero_range=None,*,circuit=True,affine_high=False):
    ml,mr,al,lo,hi=F(m,D),F(n,D),F(a,D),F(w,W),F(v,W)
    d=1-ml/2
    t0=ml-d
    t1=3*mr/2-1
    delta=max(0,(mr-ml)*(3*hi-1)/2) if not circuit else 0
    base=(d+delta,t0)
    if base[0]+hi*t0<=target or (d<=target and al>=2*t1):
        return True
    d5=max(F(0),(7*ml-5)/2)
    hs=[(F(0),F(0))]
    if affine_high:
        assert high_only_available(ml, target) and lo>=F(1,4)
        hs.append((-t0/4,t0))
        if F(3,4)-ml/8<=target:return True
    if circuit and lo>=F(1,4):
        hs.append((-d5/4,d5))
    if circuit and lo>=F(9,32):
        hs.append(((d5-5*t1)/16,t1))
    l0=lower_low(ml,mr,lo,hi,zero_range)
    costs=[(l0/2,al/2)]
    for h in hs:
        costs.append(line.affine_sum(h,(l0,0)))
    if ds is not None:
        for t in line.TILTS:
            q=outside_line(ds,t,lo)
            costs.append((q[0]/(2-t),(q[1]+(1-t)*al)/(2-t)))
            for h in hs:
                costs.append(line.affine_sum(q,h,1-t))
    return line.fits([line.affine_sum(base,z,-1) for z in costs],lo,hi,target)


def constraints(m,n,a,w,v,fd,ds,zero_range=None,*,circuit=True):
    ml,mr,al,lo,hi=F(m,D),F(n,D),F(a,D),F(w,W),F(v,W)
    low,high,cap=(zero.LOW,zero.HIGH,zero.CAP) if zero_range is None else zero_range
    sampled_cap=cap if ml>=low and mr<=high else 1
    sl=[min(1-ml/2,sampled_cap)]+[2]*4
    sr=[min(1-mr/2,sampled_cap)]+[2]*4
    cls=(2 if lo>=F(19,64) else int(lo>=F(1,4))) if circuit else 0
    rows,rhs=moments.lp(ml,mr,sl,sr,lo,hi,cls)
    for (k,i),b in fd.items():
        r=[0]*14
        r[k]=b
        r[4+k]=-trade.TILTS[i]
        r[9+k]=-1
        rows.append(r);rhs.append(0)
    if ds is not None:
        for t in line.TILTS:
            c,s=outside_line(ds,t,lo)
            rows.append([0]*5+[-t]*4+[-1]*5)
            rhs.append(-7*(c+min(s*lo,s*hi)))
    d5=max(F(0),(7*ml-5)/2)
    th=3*mr/2-1
    hf=max(0,(16*lo-4)*d5) if circuit and lo>=F(1,4) else 0
    if circuit and lo>=F(9,32):
        hf=max(hf,d5-(5-16*lo)*th)
    rows.append([0]*5+[-1]*4+[0]*5)
    rhs.append(-7*F(hf)/16)
    rows.append([0]*9+[-1]*5)
    rhs.append(-7*lower_low(ml,mr,lo,hi,zero_range))
    # Uniform b,c in E give w^2 A <= 2w h + E l(x) tau(x),
    # where tau(x)=E_y 1_E(y)1_E(x+y). For the six neighbors of
    # a marked low point, three pairs sum to it and twelve are independent.
    rows.append([0]*5+[-6*hi]*4+[12*lo**2-comb(k,2) for k in range(5)])
    rhs.append(-21*lo**2*al)
    rows.append([0]*5+[-2]*4+[-1]*5)
    rhs.append(-7*lo*al)
    return rows,rhs


def discover(rows,rhs,target,m,v):
    from scipy.optimize import linprog
    z=np.asarray(rows,dtype=float)
    loss=[0]*5+[1]*9+[1000]
    mat=np.c_[z,-np.ones(len(rows))]
    res=linprog(loss,A_ub=mat,b_ub=np.asarray(rhs,dtype=float),bounds=(0,None),method="highs")
    assert res.success
    ml,hi=F(m,D),F(v,W)
    base=1-ml/2+hi*(3*ml/2-1)
    if float(base)-res.fun/7>float(target)+1e-8:
        return None
    dual={i:str(F(float(-s)).limit_denominator(10**6))
          for i,s in enumerate(res.ineqlin.marginals) if s<-1e-12}
    return dual if moments.proves(ml,hi,rows,rhs,dual,target) else None


def verify(fan,anchored,stored,generate,target=TARGET):
    @lru_cache(None)
    def fvals(m,n):
        return fano_bounds(fan,m,n)
    @lru_cache(maxsize=2048)
    def avals(m,n,a,b):
        return line.rectangle_deficits(anchored,m,n,a,b)
    accepted=easy=0
    def visit(m,n,a,b,w,v):
        nonlocal accepted,easy
        ds=avals(m,n,a,b) if a<D else None
        if simple(m,n,a,w,v,ds,target):
            easy+=1
            return
        key="/".join(map(str,(m,n,a,b,w,v)))
        if generate or key in stored:
            rows,rhs=constraints(m,n,a,w,v,fvals(m,n),ds)
            if generate:
                dual=discover(rows,rhs,target,m,v)
                if dual is not None:
                    stored[key]=dual
            if key in stored:
                assert moments.proves(F(m,D),F(v,W),rows,rhs,stored[key],target),key
                accepted+=1
                return
        # Select a parameter with remaining integer-grid resolution.
        # The rational widths give the same subdivision on every replay.
        widths=[(F(2*(n-m),D),0) if n-m>=2 else (0,0),
                (F(b-a,D),1) if b-a>=2 and a<D else (0,1),
                (F(2*(v-w),W),2) if v-w>=2 else (0,2)]
        length,axis=max(widths)
        assert length>0,(m,n,a,b,w,v)
        if axis==0:
            q=(m+n)//2
            visit(m,q,a,b,w,v);visit(q,n,a,b,w,v)
        elif axis==1:
            q=(a+b)//2
            visit(m,n,a,q,w,v);visit(m,n,q,b,w,v)
        else:
            q=(w+v)//2
            visit(m,n,a,b,w,q);visit(m,n,a,b,q,v)
    start=F(12,5)*(target-F(1,3))
    assert int(start*D)==start*D and start>=zero.LOW
    ms=[int(start*D),int(zero.HIGH*D),D]
    ws=[0,W//4,9*W//32,19*W//64,5*W//16]
    for m,n in zip(ms,ms[1:]):
        for a,b in [(0,D),(D,30*D)]:
            for w,v in zip(ws,ws[1:]):
                visit(m,n,a,b,w,v)
    assert accepted==len(stored)
    return easy,accepted


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--generate",action="store_true")
    args=parser.parse_args()
    zero.verify()
    fd,_,_=trade.local_profiles()
    ld=line.local_profiles(LOCAL,F(47,5),29650,True)
    if args.generate:
        saved={}
    else:
        with gzip.open(SAVE,"rt") as file:
            saved=json.load(file)
    easy,hard=verify(fd,ld,saved,args.generate)
    if args.generate:
        with gzip.GzipFile(filename=str(SAVE),mode="wb",mtime=0) as file:
            file.write(json.dumps(saved,sort_keys=True,separators=(",",":")).encode())
    print(f"Verified sparse S<={TARGET} on {easy} elementary boxes and {hard} moment boxes.")


if __name__=="__main__":
    main()
