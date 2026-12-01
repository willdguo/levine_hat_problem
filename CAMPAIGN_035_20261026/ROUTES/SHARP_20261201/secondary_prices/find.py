"""Minimize the weighted exterior loss slope at the exact secondary ceiling."""
from pathlib import Path
from fractions import Fraction as F
from itertools import product
from math import lcm,gcd
from functools import reduce
import argparse
import json
import os
import warnings
import sys
import numpy as np
from scipy import sparse
from scipy.optimize import linprog,OptimizeWarning

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/"catalogue"))
import verify_boundary as V
N=[a for a in range(1,16) if a not in (7,8,15)]
T=F(155,48)
def layout(record):
    e,n=V.physical(record)
    head=sorted({k for j,pair in enumerate(e,1) if j not in (3,5,6) for k in pair})
    assert len(head)==3
    x=np.asarray(list(product((-1,1),repeat=n)))
    z=np.asarray(V.cuts(record))
    chars=np.asarray(V.CHARS)
    pay=(z[:,None,:]*chars[None,:,:])@(chars[1:].T<0).astype(int)
    a,b,c=x[:,head].T
    r=np.select([a>c,b>a,c>b],[0,7,8],default=-1)
    return pay,r

def solve(pay,r,anchor,ratio,ceiling=T):
    mix=r>=0
    score=pay[mix];target=r[mix]
    md=score[np.arange(len(target)),target,:]
    dif=score-md[:,None,:]
    bonus=np.full(dif.shape[:2],ratio.numerator)
    bonus[np.arange(len(target)),target]=0
    bonus[np.arange(len(target)),target^anchor]=ratio.denominator
    A=np.concatenate([dif,bonus[:,:,None]],axis=2).reshape(-1,16)
    A=np.unique(A,axis=0)
    mono,counts=np.unique(pay[~mix],axis=0,return_counts=True)
    h=len(mono)
    fixed=np.zeros(16+h);fixed[:15]=1
    inequalities=sparse.vstack([
      sparse.hstack([sparse.csr_matrix(A),sparse.csr_matrix((len(A),h))]),
      sparse.hstack([sparse.csr_matrix(mono.reshape(-1,15)),sparse.csr_matrix((16*h,1)),-sparse.kron(sparse.eye(h),np.ones((16,1)))]),
      sparse.csr_matrix(np.r_[md.sum(axis=0),0,counts][None,:])],format="csr")
    rhs=np.r_[np.zeros(len(A)+16*h),len(r)*float(ceiling)]
    obj=np.zeros(16+h);obj[15]=-1
    with warnings.catch_warnings():
        warnings.simplefilter("ignore",OptimizeWarning)
        s=linprog(obj,A_ub=inequalities,b_ub=rhs,A_eq=fixed[None,:],b_eq=[1],bounds=[(0,None)]*16+[(None,None)]*h,method="highs-ds",options={"threads":1})
    assert s.success,s.message
    q=[F(float(x)).limit_denominator(100000) for x in s.x[:16]]
    d=lcm(*(x.denominator for x in q))
    w=[int(x*d) for x in q]
    common=reduce(gcd,w);w=[t//common for t in w]
    norms=w[:15]
    assert sum(norms)>0 and min(norms)>=0 and w[15]>0
    support=(pay@np.array(norms))
    support[mix]+=bonus*w[15]
    assert F(int(support.max(axis=1).sum()),len(r)*sum(norms))==ceiling
    D=w[15]*ratio.denominator
    return dict(anchor=anchor,normals=norms,bonus_numerator=w[15],full_bonus=D,slope=str(F(sum(norms),D)))

if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument('--original',action='store_true');p.add_argument('--weight',default='1/4');p.add_argument('--output',type=Path,required=True);p.add_argument('--first',type=int,default=0);p.add_argument('--last',type=int,default=47)
    a=p.parse_args();ratio=F(a.weight);recs=V.bank()[:48];ceiling=T;out=[]
    if a.original:
        import subprocess
        recs=json.loads(subprocess.check_output(['git','show',V.PIN+':'+V.BANK.replace('catalogue_prices.json','catalogue_reference/oriented_shapes.json')]))['representatives'][:11];ceiling=F(13,4)
    for i in range(a.first,min(a.last+1,len(recs))):
        record=recs[i]['record'];pay,r=layout(record)
        rows=[solve(pay,r,anchor,ratio,ceiling) for anchor in N]
        out.append(dict(index=i,record=record,cases=rows))
        worst=max(F(x['slope']) for x in rows)
        print(i,str(worst),flush=True)
        tmp=a.output.with_suffix('.tmp');tmp.write_text(json.dumps(dict(weight=str(ratio),ceiling=str(ceiling),classes=out),separators=(',',':'))+'\n');os.replace(tmp,a.output)
