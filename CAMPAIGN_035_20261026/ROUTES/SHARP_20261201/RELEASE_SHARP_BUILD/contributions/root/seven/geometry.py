from collections import Counter
from functools import lru_cache
from fractions import Fraction as F
from itertools import combinations,permutations,product
KEY='3-48-776-6613-12296-19584-26214-273'
L=F(16,5)

def parity(a,b):return (a&b).bit_count()%2
bases={};gauge_masks=[sum((parity(t,j)^b)<<(j-1) for j in range(1,8)) for t in range(8) for b in range(2)]
for n in range(1,16):
    H=[i for i in range(1,16) if not parity(i,n)]
    bases[n]=[[a,b,a^b,c,a^c,b^c,a^b^c] for a,b,c in permutations(H,3) if a^b!=c]
    assert len(bases[n])==168
def oriented_key(edges,normal):
    best=None;orbits=[]
    for inds in bases[normal]:
        pairs=[edges[i-1] for i in inds];stars={}
        for j,ends in enumerate(pairs):
            for k in ends:stars[k]=stars.get(k,0)|(1<<j)
        shape=tuple(sorted(stars.values()))
        if best is not None and shape>best:continue
        direction=sum(1<<j for j,(a,b) in enumerate(pairs) if (stars[a],a)>(stars[b],b))
        if shape!=best:best=shape;orbits=[]
        orbits.append(direction)
    flip=[0]
    for star,n in Counter(best).items():
        if n>1:
            assert n==2
            flip += [i^star for i in flip]
    return best,min(q^g^f for q in orbits for g in gauge_masks for f in flip)
def token(key):
    shape,mask=key
    return '-'.join(map(str,shape))+'/'+str(mask)
def eligible_triangle(e,n):
    E=[tuple(sorted(e[j-1])) for j in range(1,16) if not parity(n,j)]
    M=Counter(E);doubles=[k for k,v in M.items() if v==2]
    return sorted(M.values())==[1,2,2,2] and len(set(k for p in doubles for k in p))==3

def geometries(ee):
    E,N,C=ee
    for a in range(1,16):yield a,oriented_key(E,a)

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
            if all((b^parity(i,r))==x for i,x in enumerate(y,1)):yield b,r

def matches(E1,p1,E2,a):
    target=frame(E1,p1)
    S=stars(target);sig=sorted(S.values())
    for p2 in bases[a]:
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
    e=next(v for v in range(1,16) if parity(v,a))
    return [*bases,e,*[e^v for v in bases]]

def system(obj,a,bs,ren,eps,shift):
    E,N,C=obj;M=sum(N)
    f=formal(a,bs)
    w=[F(sum(m*parity(i,j) for i,m in enumerate(N,1)),M) for j in f]
    edges=[]
    for v,j in enumerate(f,1):
        i,k=E[j-1]
        if eps^parity(shift,v):i,k=k,i
        edges.append((ren[i],ren[k]))
    return tuple(edges),tuple(w)

def gen(g):
    first=g[KEY][0];cat={k:list(geometries(v)) for k,v in g.items()};ident={v:v for e in first for v in e}
    for a,tag in cat[KEY]:
        b1=bases[a][0]
        sys1=system(g[KEY],a,b1,ident,0,0)
        for k,types in cat.items():
            for n,tag2 in types:
                if tag!=tag2:continue
                for b2,ren,b,r in matches(first,b1,g[k][0],n):
                    for d in completions(first,g[k][0],ren):
                        yield a,k,n,sys1,system(g[k],n,b2,d,b,r)

