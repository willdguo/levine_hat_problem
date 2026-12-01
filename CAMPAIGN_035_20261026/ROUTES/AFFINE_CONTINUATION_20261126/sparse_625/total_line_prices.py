"""Exact outside-deficit planes at the five exceptional maximum-total-line orbits."""
from fractions import Fraction as F
from pathlib import Path
from math import lcm
import gzip
import json
import numpy as np


def raw_system(chart):
    import r31_weighted_flags as weighted
    raw,s,rhs,words=weighted.flag_rows(chart,F(0),())
    basis,anchor,pairs,high,inside=chart
    idx={x:i for i,pair in enumerate(pairs) for x in pair}
    lines={tuple(sorted((i,j,idx[pairs[i][0]^pairs[j][0]])))
           for i in range(7) for j in range(i)}
    assert len(lines)==7
    ex=[];right=[]
    for line in sorted(lines):
        ex.append([int(i in line) for i in range(7)])
        right.append([1,F(3,2),-1,0])
    for i in range(7):
        ex.append([int(i==j) for j in range(7)])
        right.append([F(-1,4),F(3,2),-1,0])
    return np.vstack((raw,np.zeros((len(ex),15),dtype=np.int64))),np.vstack((s,ex)),np.vstack((rhs,right)),words


def affine(chart,data,price,witness):
    raw,sg,rhs,words=data
    scale=lcm(*(F(t).denominator for i,t in witness))
    z=np.zeros(len(raw),dtype=np.int64)
    for i,t in witness:
        t=F(t)
        assert 0<=i<len(z) and z[i]==0 and t>0
        z[i]=int(t*scale)
    assert 128*(scale+sum(map(int,z)))<2**60
    wt=-z@raw
    assert sum(abs(int(x)) for x in wt)*len(words)<2**62
    parity=F(int((words@wt).max(1).sum()),scale*len(words))
    _,_,_,high,inside=chart
    out=[x for x in range(7) if x not in inside]
    j=len(high)-2
    objective=np.array([0 if k not in out else price if k in high else 1 for k in range(7)],dtype=object)
    ratio=[F(int(x),scale) for x in z]
    residual=objective-(np.array(ratio,dtype=object)@sg)
    # Bob's pointwise orientation can be optimized while preserving all raw data.
    support=parity+sum(max(x,-2*x) for x in residual)
    h,m,a,u=np.array(ratio,dtype=object)@rhs
    return (4-j-h-support, price*j-F(4-j,2)-m, -a,-u)


class Discovery:
    def __init__(self,chart):
        import scipy.sparse as sp
        self.chart=chart;self.data=raw,sg,rhs,words=raw_system(chart)
        n_groups,n_words,n_pos=words.shape
        flat=words.reshape(-1,n_pos)
        self.ineq=sp.csr_matrix(np.hstack((raw@flat.T,np.asarray(sg,dtype=float))))
        self.eq=sp.hstack((sp.kron(sp.eye(n_groups),np.ones((1,n_words))),sp.csr_matrix((n_groups,7)))).tocsr()
        self.rhs=np.asarray(rhs,dtype=float)
        self.mass=np.full(n_groups,1/n_groups)
        self.bounds=[(0,None)]*len(flat)+[(-2,1)]*7
        self.n=len(flat)

    def find(self,m,a,u,price):
        from scipy.optimize import linprog
        _,_,_,high,inside=self.chart
        objective=[0]*self.n+[0 if k in inside else -float(price) if k in high else -1 for k in range(7)]
        b=self.rhs@np.array([1,m,a,u],float)
        opt=linprog(objective,A_ub=self.ineq,b_ub=b,A_eq=self.eq,b_eq=self.mass,
                    bounds=self.bounds,method='highs',options={'threads':1})
        if not opt.success:return None
        # All rational multipliers are legal. Use dyadic rounding to avoid
        # large least common multiples in the signed supports.
        return tuple((i,str(F(round(-float(x)*2**20),2**20)))
                     for i,x in enumerate(opt.ineqlin.marginals) if -float(x)*2**20>=F(1,2))


def produce(charts,ids,out_path,diagnostic=False):
    import warnings
    from scipy.optimize import OptimizeWarning
    warnings.filterwarnings('ignore',category=OptimizeWarning,message='Unrecognized options')
    ret={}
    for j in range(3):
        for i in ids[j]:
            ch=charts[j][int(i)];obj=Discovery(ch)
            m0=F(7179,10000);eps=1-m0;a0=eps*F(2139,4096);u0=eps*F(1116,4096)
            if diagnostic and j==0:
                w=obj.find(m0,a0,u0,F(1))
                if w is None:print('j=0',i,'infeasible',flush=True)
                else:
                    c0,c1,c2,c3=affine(ch,obj.data,F(1),w)
                    ub=1-m0/2-(c0+c1*m0+c2*a0+c3*u0)/4
                    print('j=0',i,str(ub),float(ub),flush=True)
            if diagnostic:continue
            for price in (F(0),F(1,2),F(1)):
                unique={}
                for m in (F(5,7),F(18,25),F(37,50),F(3,4)):
                    eps=1-m
                    for na in (F(0),F(1,4),F(1,2),F(3,4),F(1)):
                        for frac in (F(0),F(1,2),F(1)):
                            a=eps*na;u=a*frac
                            w=obj.find(m,a,u,price)
                            if not w:continue
                            plane=affine(ch,obj.data,price,w)
                            unique.setdefault(tuple(map(str,plane)),w)
                ret[f'{j}:{int(i)}:{price}']=[list(v) for v in unique.values()]
        if not diagnostic:print('price family',j,'total planes',sum(map(len,ret.values())),flush=True)
    if not diagnostic:out_path.write_bytes(gzip.compress(json.dumps(ret,sort_keys=True,separators=(',',':')).encode(),mtime=0))


def prices(charts,exception,records):
    out={}
    for j in range(3):
        for v in exception[j]:
            i=int(v);ch=charts[j][i];d=raw_system(ch)
            out[j,i]={t:[affine(ch,d,t,w) for w in records[f'{j}:{i}:{t}']]
                      for t in (F(0),F(1,2),F(1))}
    return out
