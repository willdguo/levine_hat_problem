"""Exact primal and certified upper for the local marginal relaxation."""
from fractions import Fraction as F
from functools import reduce
from math import lcm
from pathlib import Path
import json
import sys
import time
import numpy as np
from scipy.linalg import qr
from sympy import Matrix, ZZ
from sympy.polys.matrices import DomainMatrix
import local_lp as local

HERE=Path(__file__).resolve().parent


def integers(vals):
    v=[F(x) for x in vals];den=reduce(lcm,(x.denominator for x in v),1)
    return [int(x*den) for x in v],den


def support_solution(A,b,scales,indices):
    # Multiplying each column by its fixed orbit or model denominator
    # produces an integer matrix; variable z_j equals x_j/scales_j.
    B=(A[:,indices].toarray()*scales[indices]).astype(np.int64)
    assert np.array_equal(B/scales[indices],A[:,indices].toarray())
    _,R,rows=qr(B.T.astype(float),pivoting=True,mode='economic')
    n=len(indices)
    if any(abs(R[i,i])<1e-8 for i in range(n)):raise ValueError('positive columns are dependent')
    square=DomainMatrix.from_Matrix(Matrix(B[rows[:n],:])).convert_to(ZZ)
    rhs=DomainMatrix.from_Matrix(Matrix(b[rows[:n]].astype(np.int64))).convert_to(ZZ)
    num,den=square.solve_den(rhs,method='rref')
    z=[F(int(v),int(den)) for v in num.to_Matrix()]
    assert min(z)>=0
    for rr,y in zip(B,b):assert sum(int(rr[i])*z[i] for i in np.flatnonzero(rr))==F(y)
    return [a*int(t) for a,t in zip(z,scales[indices])]


def record(k,ties=False):
    name=f"lp{k}"+("-ties" if ties else "")
    rr,sz,val,data,A,b,obj=local.build_lp(k,ties)
    floats=np.load(HERE/(name+'.npz'));src=floats['x'];yi=floats['dual']
    ix=np.flatnonzero(src>1e-9)
    scales=np.r_[sz,np.full(len(obj)-len(rr),2**(2*k),dtype=np.int64)]
    exact=support_solution(A,b,scales,ix)
    mass={int(i):x for i,x in zip(ix,exact)}
    primal=sum(F(int(val[i]))*x for i,x in mass.items() if i<len(rr))
    p=[[int(rr[i]),str(x)] for i,x in mass.items() if i<len(rr) and x]
    hull=[]
    examples=[]
    for d in data:
        mix=[]
        for j,seq in enumerate(d['seq']):
            w=mass.get(d['c0']+j,F(0))
            if w:mix.append([list(seq),str(w)])
        assert sum(F(w) for _,w in mix)==1
        hull.append([list(d['S']),mix])
    # Every real equality price is eligible in the support bound; round it
    # to a rational vector and recompute every support maximum exactly.
    mass_denominator=reduce(lcm,(x.denominator for x in exact),1)
    best=None
    denominators=[10**9]
    if mass_denominator<2**40:denominators.append(mass_denominator)
    for denominator in denominators:
        penalties=np.zeros(len(rr),dtype=object);payments=0;prices=[]
        for d in data:
            y=[round(-float(v)*denominator) for v in yi[d['r0']:d['r0']+len(d['lr'])]]
            iy=np.asarray(y,dtype=object)
            penalties+=d['P'].T@iy
            payments+=int((d['C'].T@iy).max())
            prices.append(y)
        bound=max(F(int(v))-F(int(z),denominator*int(s)) for v,z,s in zip(val,penalties,sz))+F(payments,denominator*2**(2*k))
        if best is None or bound<best[0]:best=bound,denominator,prices
    dual,denominator,prices=best
    assert primal<=dual
    report=dict(k=k,ties=ties,primal_score=str(primal),upper=str(dual),price_denominator=denominator,
                orbit_masses=p,local_physical_mixtures=hull,local_dual_prices=prices)
    (HERE/(name+'-exact.json')).write_text(json.dumps(report,separators=(',',':'))+'\n')
    print('exact lower',primal,float(primal),'upper',dual,float(dual),'difference',dual-primal,'largest denominator digits',max(len(str(x.denominator)) for x in exact),'support',len(p),flush=True)


if __name__=='__main__':
    import argparse
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('k',type=int)
    parser.add_argument('--ties',action='store_true')
    options=parser.parse_args()
    record(options.k,ties=options.ties)
