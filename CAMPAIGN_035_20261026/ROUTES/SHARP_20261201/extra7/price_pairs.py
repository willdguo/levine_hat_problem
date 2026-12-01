"""Exact incompatibility of aligned raw charts with a common old restriction."""
from collections import Counter
from functools import lru_cache
from fractions import Fraction as F
from math import lcm
from pathlib import Path
import argparse,hashlib,json
import numpy as np
import pairs as P

HERE=Path(__file__).resolve().parent
CH=np.array([[1-2*P.seed.dot(j,r) for r in range(16)] for j in range(1,16)],dtype=np.int16)
@lru_cache(None)
def small(edges,weights,den):
    n=1+max(i for e in edges for i in e)
    x=(2*((np.arange(1<<n,dtype=np.int16)[:,None]>>np.arange(n,dtype=np.int16))&1)-1)
    cost=np.stack([(x[:,i]-x[:,k])//2 for i,k in edges],1)*np.array(weights,dtype=np.int16)
    scores=cost@CH
    top=scores.max(1)
    return top[:,None]-scores,F(int(top.sum()),den*len(x))

@lru_cache(4096)
def indices(labels,n):
    x=np.arange(1<<n,dtype=np.uint16)
    idx=np.zeros_like(x)
    for j,i in enumerate(labels):
        idx|=((x>>i)&1)<<j
    return idx

def get(sys,n):
    edges,weights=sys
    labels=tuple(dict.fromkeys(i for e in edges for i in e));ren={v:j for j,v in enumerate(labels)}
    den=lcm(*(q.denominator for q in weights))
    e=tuple((ren[i],ren[k]) for i,k in edges)
    x,C=small(e,tuple(int(q*den) for q in weights),den)
    return x[indices(labels,n)],C,den

def first_test(sys1,sys2,C1,C2):
    n=1+max(i for s in [sys1,sys2] for e in s[0] for i in e)
    d1,c1,n1=get(sys1,n);d2,c2,n2=get(sys2,n)
    assert (c1,c2)==(C1,C2)
    d=lcm(n1,n2);m=np.minimum(d1[:,:8],d1[:,8:])*(d//n1)+np.minimum(d2[:,:8],d2[:,8:])*(d//n2)
    raw=F(int(m.min(1).sum()),d*len(m))
    return raw,raw>=C1+C2-2*P.L

def pack(s):
    e,w=s
    return [e,[str(x) for x in w]]

def census():
    g=P.charts();delivered=[];counts=Counter();least={}; failures=[]
    for a,k,n,u,v in P.gen(g):
        loss,excluded=first_test(u,v,g[P.KEY][2],g[k][2])
        tag=(a,k,n);counts[a,k,n,excluded]+=1;least[tag]=min(loss,least.get(tag,loss))
        if not excluded:
            token=[a,k,n,pack(u),pack(v)];delivered.append(token)
    rows=[dict(base=a,other=k,normal=n,all=counts[a,k,n,True]+counts[a,k,n,False],remaining=counts[a,k,n,False],minimum=str(z)) for (a,k,n),z in least.items()]
    (HERE/'compatibility.json').write_text(json.dumps(rows,separators=(',',':'))+'\n')
    (HERE/'pending.json').write_text(json.dumps(delivered,separators=(',',':'))+'\n')
    print('geometry',sum(counts.values()),'remaining',len(delivered),flush=True)
    print(Counter((a,'self' if k==P.KEY else k) for a,k,n,u,v in delivered),flush=True)

if __name__=='__main__':census()
