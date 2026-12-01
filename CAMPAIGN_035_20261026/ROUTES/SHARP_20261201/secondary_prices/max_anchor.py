"""Discover competing-anchor upper prices for individual chart/normal pairs."""
from fractions import Fraction as F
from itertools import product
from pathlib import Path
from math import lcm
from functools import reduce
from math import gcd
import warnings
import json
import subprocess
import numpy as np
from scipy.optimize import linprog,OptimizeWarning
from scipy import sparse
from find import V,layout,N
CHARS8=np.array([[1-2*((u&j).bit_count()%2) for u in range(1,8)] for j in range(8)],int)

def anchor_rows(record,anchor,weight,new_anchor=None):
    pay,r=layout(record);n=len(r);edges,dim=V.physical(record)
    xs=np.array(list(product((-1,1),repeat=dim)),int)
    chars=np.array(V.CHARS)
    counts=pay[:,:,anchor-1]
    Xrange=np.c_[xs,np.zeros((n,1),dtype=int)]
    base=[(-counts,F(-16,5),'minimum'),*((counts-pay[:,:,a-1],0,('inside',a)) for a in range(1,16) if a!=anchor)]
    for j,(i,k) in enumerate(edges):
        # No /2 is needed for these homogeneous extremizer inequalities.
        for h in range(dim+1):
            if h!=i:base.append(((Xrange[:,h]-xs[:,i])[:,None]*chars[:,j][None,:],0,('max',j,i,h)))
            if h!=k:base.append(((xs[:,k]-Xrange[:,h])[:,None]*chars[:,j][None,:],0,('min',j,k,h)))
    H=[j for j in range(1,16) if (j&anchor).bit_count()%2==0]
    oldraw=sum((xs[:,i]-xs[:,k])[:,None]*chars[:,j-1][None,:] for j,(i,k) in enumerate(edges,1) if j in H)
    mixed=r>=0
    choices=np.arange(16)[None,:]
    lift=(mixed[:,None]&((r^anchor)[:,None]==choices)).astype(int)
    wrong=(mixed[:,None]&(r[:,None]!=choices)&((r^anchor)[:,None]!=choices)).astype(int)
    bonus=weight.denominator*lift+weight.numerator*wrong
    for target,pairs in new_anchor or []:
        mats=np.array([Xrange[:,i]-Xrange[:,k] for i,k in pairs]).T
        obs=mats@CHARS8[np.array(target)].T
        base.append((obs-oldraw,0,('anchor',target,pairs)))
    return xs,Xrange,oldraw,bonus,base

def separate(xs,rule,old,seed):
    n,dim=xs.shape
    moments=xs.T@rule
    # Appending a zero head only uses the finite-cylinder approximation.
    moments=np.vstack([moments,np.zeros(16)])
    best=-1e10;found=None
    rng=np.random.default_rng(seed)
    start=[rng.integers(0,8,16) for _ in range(50)]
    # Include the formal rank-three projections as deterministic initializations.
    for a in range(1,16):
        H=[u for u in range(1,16) if not (u&a).bit_count()%2]
        i,j=H[:2];k=next(v for v in H if v not in [i,j,i^j])
        start.append(np.array([((r&i).bit_count()%2)+2*((r&j).bit_count()%2)+4*((r&k).bit_count()%2) for r in range(16)]))
    for tar in start:
        for it in range(15):
            val=moments@CHARS8[tar]
            mx=val.argmax(axis=0);mn=val.argmin(axis=0)
            M=moments[mx]-moments[mn]
            nextval=CHARS8@M
            opt=nextval.argmax(axis=0)
            v=nextval.max(axis=0).sum()
            if v>best:
                best=v;found=(opt.tolist(),list(map(list,zip(mx.tolist(),mn.tolist()))))
            if (nextval[tar,np.arange(16)]>=nextval.max(axis=0)-1e-9).all():break
            tar=opt
    return best-old,found

def solve(record,anchor,w,rounds=24):
    extras=[]; xs,Xrange,old,obj,base=anchor_rows(record,anchor,w)
    n=len(xs)
    eq=sparse.kron(sparse.eye(n),np.ones((1,16)),format="csr")
    for k in range(rounds+1):
        xs,Xrange,old,obj,base=anchor_rows(record,anchor,w,extras)
        A=sparse.csr_matrix(np.array([p.reshape(-1) for p,b,d in base]))
        bs=np.array([float(b)*n for p,b,d in base])
        with warnings.catch_warnings():
            warnings.simplefilter('ignore',OptimizeWarning)
            lp=linprog(-obj.ravel(),A_ub=A,b_ub=bs,A_eq=eq,b_eq=np.ones(n),bounds=(0,None),method='highs-ds',options={'threads':1})
        if not lp.success:
            print('infeasible',k,lp.message,flush=True);return None
        K=lp.x.reshape(n,16)
        gap,cut=separate(xs,K,float(np.sum(K*old)),k)
        if gap<=1e-8 or k==rounds:break
        extras.append(cut)
    # A nonnegative price on all upper inequalities gives an integral support
    # bound even when discovery has not found every possible alternate anchor.
    weights=[F(float(-p)).limit_denominator(1000000) for p in lp.ineqlin.marginals]
    assert all(x>=0 for x in weights)
    scale=lcm(*(v.denominator for v in weights))
    wi=[int(v*scale) for v in weights]
    # Exact sum max_x[obj - sum lambda A]+sum lambda b.
    sup=np.array(obj.tolist(),dtype=object)*scale
    bsum=F(0)
    for (mat,b,tag),m in zip(base,wi):
        if m:
            sup-=m*mat.astype(object);bsum+=m*F(b)
    upper=(F(int(sup.max(axis=1).sum()),n)+bsum)/(scale*w.denominator)
    return dict(record=record,anchor=anchor,weight=str(w),upper=str(upper),rounds=k,
                scale=scale,prices=[(i,v) for i,v in enumerate(wi) if v],extras=extras)

if __name__=="__main__":
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--src',default='old-lift.json');p.add_argument('--index',type=int,default=0);p.add_argument('--anchor',type=int,default=1);p.add_argument('--weight',default='0');p.add_argument('--out',type=Path,required=True);p.add_argument('--rounds',type=int,default=24);a=p.parse_args()
    record=json.load(open(a.src))['classes'][a.index]['record']
    res=solve(record,a.anchor,F(a.weight),a.rounds)
    if res:
        a.out.write_text(json.dumps(res,separators=(',',':'))+'\n')
        print(res['upper'],float(F(res['upper'])),res['rounds'],flush=True)
