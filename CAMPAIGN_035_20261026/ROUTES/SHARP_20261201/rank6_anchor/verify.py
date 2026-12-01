"""Standalone integer verification of nonlinear-anchor prices. No optimizer is imported."""
from collections import Counter
from fractions import Fraction as F
from hashlib import sha256
from itertools import product
from pathlib import Path
import argparse,gzip,json
PIN='5e7b1d9b10fa7c5c2ac3071fe28c6593526b80b4'
def parity(a,b):return (a&b).bit_count()%2
def read_physical(row):
    orient,raw,half,*stars=map(int,row.split())
    assert 0<=orient<1024 and 2*half==1<<len(stars) and all(0<s<32768 for s in stars)
    supplied=(11,9,8,7,5,4,3,2,1,0);mask=sum(((orient>>i)&1)<<z for i,z in enumerate(supplied))
    pairs=[]
    for v in range(15):
        i,j=[k for k,s in enumerate(stars) if s&(1<<v)]
        pairs.append((j,i) if mask&(1<<v) else (i,j))
    return len(stars),pairs
def price(c):
    n,edges=read_physical(c['record']);pricing=c['normals'];assert len(pricing)==15
    anchors=c['anchors'];extreme=c['extremizers']
    mass=sum(pricing)+sum(a['weight'] for a in anchors)
    assert mass>0 and all(type(w) is int and w>=0 for w in pricing+[a['weight'] for a in anchors]+[q[3] for q in extreme])
    assert all(0<=q[0]<15 and (q[1]==edges[q[0]][0] or q[2]==edges[q[0]][1]) for q in extreme)
    tab=[[0]*16 for _ in range(n)]
    def add(i,j,s,k):
        assert 0<=i<n and 0<=j<n and type(k) is int
        for r in range(16):
            val=k*(-1 if (s>>r)&1 else 1);tab[i][r]+=val;tab[j][r]-=val
    def char(v):return sum(parity(v,r)<<r for r in range(16))
    gain=sum(a['weight'] for a in anchors)
    for v,(i,j) in enumerate(edges,1):
        add(i,j,char(v),gain+sum(w*parity(v,s) for s,w in enumerate(pricing,1)))
    credit=F(0)
    for a in anchors:
        free=a.get('free',0);basis=a['basis']
        assert free in range(4) and len(basis)==3-free and all(type(k) is int and 0<=k<65536 for k in basis)
        masks=[0]
        for k in basis:masks+=[s^k for s in masks]
        for mask,(i,j) in zip(masks[1:],a['pairs'],strict=True):add(i,j,mask,-a['weight'])
        credit+=F(2,5)*(8-len(masks))*a['weight']
    for v,i,j,w in extreme:add(i,j,char(v+1),2*w)
    s=0
    for x in product((-1,1),repeat=n):s+=max(sum(z*t[r] for z,t in zip(x,tab)) for r in range(16))
    return F(s,(1<<(n+1))*mass)-credit/mass
def verify(book):
    rows=book['rows'];assert book['pin']==PIN and F(book['threshold'])==F(16,5) and len(rows)==len({z['key'] for z in rows})
    out={}
    for z in rows:
        v=price(z);assert v==F(z['upper'])<=F(16,5);out[z['key']]=str(v)
    return out
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('packet',type=Path,nargs='?',default=Path(__file__).with_name('certificates.json'));a=p.parse_args()
    data=a.packet.read_bytes();v=verify(json.loads(data));r=dict(pin=PIN,sha256=sha256(data).hexdigest(),record_count=len(v),verified=v)
    out=a.packet.with_suffix('.verified.json');out.write_text(json.dumps(r,indent=2)+'\n');print(sha256(out.read_bytes()).hexdigest(),len(v))
