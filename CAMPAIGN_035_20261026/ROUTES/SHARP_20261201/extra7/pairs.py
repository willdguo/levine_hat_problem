"""Match the oriented physical anchor, its Walsh phase, and all fresh vertex coincidences."""
from collections import Counter
from functools import lru_cache
from itertools import combinations, permutations, product
from pathlib import Path
from fractions import Fraction as F
import hashlib,json,sys
from math import lcm
import numpy as np
import orbit as seed

ROOT=Path(__file__).resolve().parent.parent
sys.path[:0]=[str(ROOT/'sharp_partition'),str(ROOT/'catalogue_16_5')]
import partition
import classify
from tempfile import TemporaryDirectory
KEY='3-48-776-6613-12296-19584-26214-273'
L=F(16,5)
def read(f):return json.loads(f.read_bytes())
def norm(c):return F(*c['value']) if isinstance(c['value'],list) else F(c['value'])
def charts():
    proj=read(ROOT/'sharp_partition/partition.json')['bins']
    required={k for row in proj.values() if any(k==KEY for k,a in row) for k,a in row}
    src=[]
    with TemporaryDirectory() as t:
        sh=classify.canon_module(Path(t))
        for r in json.loads(classify.native.source(classify.ORIGINAL))['representatives']:
            k=classify.key(sh,r['record'])
            if k in required:src.append((k,r))
        for d in ['through-four','rank-five']:
            for k in required:
                f=ROOT/'catalogue_16_5/classes'/d/'new'/(k+'.json')
                if f.is_file():src.append((k,read(f)))
        for r in read(ROOT/'catalogue/boundary_prices.json'):
            k=classify.key(sh,r['record'])
            if k in required:src.append((k,r))
    assert set(k for k,r in src)==required and len(src)==len(required)
    g={k:(tuple(map(tuple,partition.physical(r['record']))),tuple(r['normals']),norm(r)) for k,r in src}
    assert g[KEY][2]==F(205,64)
    return g

def geometries(ee):
    E,N,C=ee
    for a in range(1,16):yield a,partition.oriented_key(E,a)

def frame(E,bs):
    return tuple(E[i-1] for i in bs)

def stars(edges):
    ret={}
    for j,p in enumerate(edges):
        for i in p:ret[i]=ret.get(i,0)|(1<<j)
    return ret

def directions(edges):
    return tuple((x>y) for x,y in edges)

def gauges(y):
    for r in range(8):
        for b in range(2):
            if all((b^seed.dot(i,r))==x for i,x in enumerate(y,1)):yield b,r

def matches(E1,p1,E2,a):
    target=frame(E1,p1)
    S=stars(target);sig=sorted(S.values())
    for p2 in partition.bases[a]:
        source=frame(E2,p2);T=stars(source)
        if sorted(T.values())!=sig:continue
        options=[(tuple(i for i,s in T.items() if s==v),tuple(i for i,s in S.items() if s==v)) for v in set(sig)]
        for choices in product(*(permutations(c) for _,c in options)):
            ren={i:j for (ids,_),js in zip(options,choices) for i,j in zip(ids,js)}
            edges=[tuple(ren[s] for s in e) for e in source]
            assert all(set(s)==set(t) for s,t in zip(edges,target))
            for eps,shift in gauges([e!=t for e,t in zip(edges,target)]):yield p2,ren,eps,shift

def completions(E1,E2,ren):
    first={s for e in E1 for s in e}
    other={s for e in E2 for s in e}
    unc1=sorted(first-set(ren.values()));unc2=sorted(other-set(ren))
    for k in range(1+min(len(unc1),len(unc2))):
        for subset in combinations(unc2,k):
            for image in permutations(unc1,k):
                r=ren.copy();r.update(zip(subset,image));fresh=iter(range(len(first),len(first)+len(unc2)))
                for u in unc2:
                    if u not in r:r[u]=next(fresh)
                yield r

def formal(a,bases):
    e=next(v for v in range(1,16) if seed.dot(v,a))
    return [*bases,e,*[e^v for v in bases]]

def system(obj,a,bs,ren,eps,shift):
    E,N,C=obj;M=sum(N)
    f=formal(a,bs)
    w=[F(sum(m*seed.dot(i,j) for i,m in enumerate(N,1)),M) for j in f]
    edges=[]
    for v,j in enumerate(f,1):
        i,k=E[j-1]
        if eps^seed.dot(shift,v):i,k=k,i
        edges.append((ren[i],ren[k]))
    return tuple(edges),tuple(w)

def gen(g):
    first=g[KEY][0];cat={k:list(geometries(v)) for k,v in g.items()};ident={v:v for e in first for v in e}
    for a,tag in cat[KEY]:
        b1=partition.bases[a][0]
        sys1=system(g[KEY],a,b1,ident,0,0)
        for k,types in cat.items():
            for n,tag2 in types:
                if tag!=tag2:continue
                for b2,ren,b,r in matches(first,b1,g[k][0],n):
                    for d in completions(first,g[k][0],ren):
                        yield a,k,n,sys1,system(g[k],n,b2,d,b,r)

if __name__=='__main__':
    g=charts()
    for k,(e,n,c) in g.items():print(k,len(set(v for x in e for v in x)),sum(n),c)
    cc=Counter((a,k) for a,k,n,x,y in gen(g));print('all',sum(cc.values()),cc)
