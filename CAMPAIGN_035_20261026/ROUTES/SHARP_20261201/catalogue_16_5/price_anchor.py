"""Exact conditional price for one prescribed minimizing exterior."""
from fractions import Fraction
from itertools import product
from math import lcm
from pathlib import Path
import argparse
import json
import numpy as np
from scipy import sparse
from scipy.optimize import linprog
from classify import verify_boundary as v
from quotients import put

def certify(record,normal,anchor):
    assert len(normal)==15 and sum(normal)>0 and all(x>=0 for a,x in enumerate(normal,1) if a!=anchor)
    cuts=v.cuts(record)
    w=[sum(z for z,H in zip(normal,v.EXTERIORS) if j in H) for j in range(15)]
    weighted=[[s*t for s,t in zip(w,ch)] for ch in v.CHARS]
    return Fraction(sum(max(sum(s*t for s,t in zip(z,b)) for b in weighted) for z in cuts),len(cuts)*sum(normal))

def find(record,anchor):
    cuts=np.asarray(v.cuts(record))
    n=len(cuts)
    exterior=(np.asarray(v.CHARS[1:])<0).astype(int)
    pay=(cuts[:,None,:]*np.asarray(v.CHARS)[None,:,:])@exterior.T
    ub=sparse.hstack((sparse.csr_matrix(pay.reshape(-1,15)),-sparse.kron(sparse.eye(n),np.ones((16,1)))),format="csr")
    bounds=[(0,None)]*15+[(None,None)]*n
    bounds[anchor-1]=(None,None)
    sol=linprog(np.r_[np.zeros(15),np.ones(n)],A_ub=ub,b_ub=np.zeros(n*16),A_eq=np.r_[np.ones(15),np.zeros(n)][None,:],b_eq=[1],bounds=bounds,method="highs-ds",options={"threads":1})
    assert sol.success,sol.message
    w=[Fraction(float(q)).limit_denominator(1000000) for q in sol.x[:15]]
    den=lcm(*(q.denominator for q in w))
    coeff=[int(q*den) for q in w]
    upper=certify(record,coeff,anchor)
    decoder=[[(r,Fraction(float(z)).limit_denominator(1000000)) for r,z in enumerate(row) if z>1e-8] for row in (-sol.ineqlin.marginals).reshape(n,16)]
    denom=lcm(*(m.denominator for row in decoder for _,m in row))
    table=[[(r,int(t*denom)) for r,t in row] for row in decoder]
    assert all(sum(t for r,t in row)==denom for row in table)
    sums=[0]*15
    for z,ts in zip(cuts.tolist(),table):
        for r,t in ts:
            for j in range(15):sums[j]+=t*z[j]*v.CHARS[r][j]
    ext=[Fraction(sum(sums[j] for j in H),n*denom) for H in v.EXTERIORS]
    assert upper==min(ext)==ext[anchor-1]
    return dict(record=record,anchor=anchor,normals=coeff,upper=str(upper),decoder=table,denominator=denom)

if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("record");p.add_argument("anchor",type=int);p.add_argument("out",type=Path)
    a=p.parse_args()
    certificate=find(a.record,a.anchor)
    put(a.out,(json.dumps(certificate,separators=(",",":"))+"\n").encode())
    print(certificate["upper"])
