"""Exact seven-hat incompatibility and product replay at 16/5."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import lcm
from pathlib import Path
from hashlib import sha256
import argparse,importlib.util,json
import numpy as np
HERE=Path(__file__).resolve().parent
def local(name):
    s=importlib.util.spec_from_file_location("seven_"+name,HERE/(name+".py"))
    m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
P=local("geometry")
weighted=local("weighted_product")
CH=np.array([[1-2*P.parity(j,r) for r in range(16)] for j in range(1,16)],dtype=np.int16)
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


def decode(record):
    ori,_,half,*stars=map(int,record.split())
    positions=[11,9,8,7,5,4,3,2,1,0]
    signs=sum(((ori>>j)&1)<<p for j,p in enumerate(positions))
    out=[]
    for i in range(15):
        e=tuple(k for k,s in enumerate(stars) if (s>>i)&1)
        assert len(e)==2
        out.append(e[::-1] if (signs>>i)&1 else e)
    assert 2*half==1<<len(stars)
    return tuple(out)

def equivalent(goal,source,proof):
    bs=proof["basis"];ren=proof["hats"]
    assert len(bs)==4 and sorted(ren)==list(range(len(ren)))
    basis=[0]
    for t in bs:basis.extend([a^t for a in basis])
    assert sorted(basis)==list(range(16))
    for j,p in enumerate(basis[1:],1):
        e=tuple(ren[k] for k in source[p-1])
        if proof['b']^P.parity(proof['shift'],j):e=e[::-1]
        assert e==goal[j-1]

def boundary_check(seed_e,normal,weights):
    repeated=[j for j in range(1,16) if not P.parity(j,normal)]
    reps=Counter(tuple(sorted(seed_e[j-1])) for j in repeated)
    js=[j for j in repeated if reps[tuple(sorted(seed_e[j-1]))]==2]
    assert js==[1,6,7,8,14,15]
    total=0
    for x in product((-1,1),repeat=7):
        cut=np.array([(x[i]-x[k])//2 for i,k in seed_e])
        scores=cut[:,None]*CH
        fail=(scores[np.array(js)-1]<0).any(0)
        w=[sum(k*P.parity(a,j) for a,k in enumerate(weights,1)) for j in range(1,16)]
        total+=int((np.array(w)@scores-12*fail).max())
    assert total==3208 and (F(total,128)+12*F(3,80))/sum(weights)==F(2041,640)<P.L

def models():
    data=json.loads((HERE/'models.json').read_bytes())
    raw=data['catalogue'];excluded=data['point_exclusions']
    assert len(raw)==121 and len(excluded)==9 and all(F(x)<=P.L for x in excluded.values())
    assert Counter(v[2] for v in raw.values())=={'triangle':102,'book':14,'K5':4,'seven':1}
    seven=decode(raw[P.KEY][0])
    seven_bins={P.oriented_key(seven,a):[] for a in range(1,16)}
    for a in range(1,16):seven_bins[P.oriented_key(seven,a)].append(a)
    needed=set();triangles=set()
    for k,(row,value,family) in raw.items():
        assert F(value)>P.L
        if k in excluded:continue
        e=decode(row)
        for a in range(1,16):
            if family=='triangle' and not P.eligible_triangle(e,a):continue
            key=P.oriented_key(e,a)
            if key in seven_bins:
                if family=='triangle':triangles.update(seven_bins[key])
                else:needed.add(k)
    assert triangles=={6} and needed==set(data['priced'])
    out={}
    for k,m in data['priced'].items():
        e=tuple(map(tuple,m['edges'])); w=tuple(m['weights']); c=F(m['value'])
        assert len(e)==len(w)==15 and min(w)>=0 and sum(w)>0 and c==F(raw[k][1])
        equivalent(decode(raw[k][0]),e,m['equivalence'])
        wv=tuple(sum(k*P.parity(a,v) for a,k in enumerate(w,1)) for v in range(1,16))
        _,val=small(e,wv,sum(w));assert val==c
        out[k]=(e,w,c)
    assert out[P.KEY][0]==seven
    boundary_check(seven,6,out[P.KEY][1])
    return out

ORDER=(1,7,4,2,5,3,8,14,9,15,12,10,13,11,6)
@lru_cache(None)
def product_price(s,t):
    edges=[[w[0][j-1] for j in ORDER] for w in (s,t)]
    weights=[[F(7,4)*w[1][j-1] for j in ORDER] for w in (s,t)]
    scale=lcm(*(q.denominator for row in weights for q in row))
    ws=[[int(q*scale) for q in row] for row in weights]
    cert=weighted.price([],8,P.L,edge_pair=edges,edge_weights=ws,edge_weight_scale=scale,node_limit=6000)
    assert cert['result']=='pass' and F(cert['ceiling'])<=P.L
    return cert['ceiling']

def verify():
    assert __debug__
    g=models();counts=Counter(); pending=Counter(); maxima={};cross_gaps={}
    for a,k,n,u,v in P.gen(g):
        cost,bad=first_test(u,v,g[P.KEY][2],g[k][2])
        counts['alignments']+=1
        if k!=P.KEY:
            counts['cross']+=1
            margin=cost-(g[P.KEY][2]+g[k][2]-2*P.L)
            cross_gaps[a]=min(margin,cross_gaps.get(a,margin))
            assert bad
        if bad:
            counts['incompatible']+=1;continue
        assert k==P.KEY
        counts['products']+=1;pending[a]+=1
        ub=F(product_price(u,v));maxima[a]=max(ub,maxima.get(a,ub))
    assert counts=={'alignments':14736,'cross':13776,'incompatible':14706,'products':30}
    assert pending=={a:2 for a in range(1,16)}
    out=dict(counts=dict(counts),target=str(P.L),maximum_product=str(max(maxima.values())),
             per_normal_maximum={str(a):str(z) for a,z in sorted(maxima.items())},
             minimum_cross_margin={str(a):str(z) for a,z in sorted(cross_gaps.items())})
    return out

if __name__=='__main__':
    out=verify()
    expected=json.loads((HERE/'expected.json').read_bytes())
    assert out==expected
    print(json.dumps(out,sort_keys=True))
