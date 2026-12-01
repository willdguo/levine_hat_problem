"""Construct all signed cell transfers for the 103/32 physical five-head class."""
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path
from itertools import product
import json,sys,gzip
import numpy as np
HERE=Path(__file__).resolve().parent
KEY='158-1638-10537-21841-31360-1'
RAW=json.loads((HERE/'chart.json').read_bytes())
O,_,half,*stars=map(int,RAW['record'].split());assert len(stars)==5 and half==16 and O<1024
om=sum(((O>>i)&1)<<v for i,v in enumerate((11,9,8,7,5,4,3,2,1,0)))
EDGE=[]
for i in range(15):
    a,b=[k for k,z in enumerate(stars) if z&(1<<i)];EDGE.append((b,a) if om&(1<<i) else (a,b))
N=5;xs=tuple(product((-1,1),repeat=5));Y=np.array(xs,dtype=np.int64)
H=np.array([[(-1)**((r&v).bit_count()%2) for v in range(1,16)] for r in range(16)],dtype=np.int64)
ext=(H[1:]<0).astype(np.int64)
arrows=lambda x:np.array([(x[a]-x[b])//2 for a,b in EDGE])
assert F(sum(int(max(H@((np.array(RAW['normals'])@ext)*arrows(x)))) for x in xs),32*sum(RAW['normals']))==F(103,32)
def data(a,choice,override=None):
    wp=np.array(RAW['normals'])@ext;sets={}
    for x in xs:
        if min(x)==max(x):continue
        sc=H@(wp*arrows(x));sets[x]=np.flatnonzero(sc==sc.max()).tolist()
    labels=sorted({r[0] for r in sets.values() if len(r)==1});assert len(labels)==5
    cells={}
    for x,t in sets.items():
        vals=[labels.index(r) for r in t if r in labels]
        if len(vals)>1 and (choice&1):vals=vals[::-1]
        if len(vals)>1:choice>>=1
        cells[x]=vals[0]
    assert not choice
    if override is not None:
        assert set(override)==set(cells) and all(k in range(5) for k in override.values());cells=dict(override)
    ma={r:[] for r in range(16)}
    for i,k in enumerate(labels):ma[k].append((i,1));ma[k^a].append((i,-1))
    V=np.array([[sum(w[i] for w,k in cells.items() if k==j) for j in range(5)]for i in range(5)]);sc=Y@V.T
    stat={};bs=np.zeros(15,dtype=np.int64);ties={};bt=np.zeros(150,dtype=np.int64)
    for x,i in cells.items():
        ev=(ext*arrows(x))@H.T
        tie=np.array([(x[u]-x[k] if side==0 else x[k]-x[v])*H[:,idx] for idx,(u,v) in enumerate(EDGE) for side in (0,1) for k in range(5)])
        r0=labels[i];bs+=ev[:,r0];bt+=tie[:,r0];stat[x]=ev[:,[r0]]-ev;ties[x]=tie[:,[r0]]-tie
    def move(x,j,sg):
        q=sg*(Y[:,j] if j<5 else np.ones(32,dtype=int))-Y[:,cells[x]]
        return q[:,None]*np.array(x),np.abs(q)
    V=[];T=[];rows=[];indices=list(cells)
    def add(x,r,j,sg,z=None):
        v,t=move(x,j,sg);caps=np.zeros(30,dtype=np.int64);caps[indices.index(x)]=1
        if z:
            u,b=move(z,j,sg);v+=u;t+=b;caps[indices.index(z)]=1
        V.append(v);T.append(t)
        d=stat[x][:,r];rows.append(np.r_[d,caps,ties[x][:,r],d-d[a-1]])
    for x,i in cells.items():
        for r in range(16):
            if labels[i]==r:continue
            for j,sg in (ma[r] or ((5,-1),(5,1))):
                add(x,r,j,sg)
                if j==i and sg==-1 and r in labels:
                    for z,k in cells.items():
                        if k==labels.index(r):add(x,r,j,sg,z)
    B=np.r_[5*bs-512,[5]*30,5*bt,5*(bs-bs[a-1])]
    return sc,np.array(V),np.array(T),np.array(rows),B,labels,cells

def certify(a,choice,weights,override=None):
    sc,v,t,A,B,labels,cells=data(a,choice,override);lam=np.array(weights,dtype=np.int64);assert min(lam)>=0
    bc=int(B@lam);rc=A@lam
    if min(rc)>=0 and bc<0:return 'impossible',F(0)
    assert bc>0 and min(rc)>0
    def evaluate(sc,v,t,m):
        d=m.denominator;n=m.numerator;y=sc*d+32*n*v;away=32*n*t
        cap=np.maximum.reduce((np.ptp(y,axis=1),np.max(np.abs(y),axis=1)+away+2*d,2*away+2*d))
        return F(int(cap.sum()),2048*d)
    up=max([evaluate(sc,v[0],t[0],F(0)),*[evaluate(sc,z,w,F(bc,160*int(price))) for z,w,price in zip(v,t,rc)]])
    return 'priced',up
