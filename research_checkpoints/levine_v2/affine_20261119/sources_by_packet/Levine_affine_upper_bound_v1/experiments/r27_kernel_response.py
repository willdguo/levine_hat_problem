"""Shared restricted responses for the five-hat three-high and structural four-high flags."""
import json
from fractions import Fraction as F
from functools import lru_cache
from itertools import chain, permutations
from math import lcm

import numpy as np

import r27_k3_monochrome as three
import r27_k4_monochrome as four
from r24_anchor_verify import linear_group, stabilizer
from r24_flat_verify import SIMPLEX, lift, span
from r24_signed_rank4 import root_patterns
from r25_signed_dense import BITS, graph_representatives, orientation_classes
from r26_dense_conditional import constraints, parity_rows
from r26_dense_declare_low import weights
from r26_dense_four_central import CRITICAL_TILTS
from r26_dense_outer_clip import tilted_line

FIRST = (3,11,20,100,120)
SECOND = (10,38,56,69,81)
# Each bit identifies a lexicographically sorted distinct signed restricted root.
# Each entry is a chosen subset of roots on one of the 16 physical inner cuts.
ACCEPT = np.asarray([268435456,1,65536,70368744243200,274877906944,1,16777216,1,
                     1653831630848,4,4294967296,262144,1099511627776,1024,268435456,1],
                    dtype=np.uint64)
SECOND_ACCEPT = np.asarray([268435456,131072,33554432,65536,1024,1,256,1,2251799813685248,
                            8796093022208,2199023255552,2199023255552,1099511627776,
                            8796093022208,256,1048576],dtype=np.uint64)
# Gauge mask, acceptance sets, three- and four-high prices, and the split in error mass.
CASES = {FIRST:(1,ACCEPT,F(5,32),F(5,16),F(1,10)),
         SECOND:(5,SECOND_ACCEPT,F(1,16),F(1,16),F(1,4))}


@lru_cache(1)
def inner_maps():
    maps = {tuple(map(int,g[:8])) for g in linear_group() if g[1]==1 and max(g[:8])==7}
    assert len(maps)==24
    return sorted(maps)


def stars(edges):
    vertices = sorted(set(chain.from_iterable(edges[:7])))
    return {j:sum(1<<i for i,edge in enumerate(edges[:7]) if j in edge) for j in vertices}


@lru_cache(None)
def move(word, g):
    return sum(1<<(g[i]-1) for i in range(1,8) if word>>(i-1)&1)


@lru_cache(None)
def signature(words):
    return min(tuple(sorted(move(word,g) for word in words)) for g in inner_maps())


@lru_cache(None)
def hard_charts(inner, orientation, target):
    """All canonical charts for the shared oriented kernel, modulo its formal gauge."""
    inc = stars(inner)
    roots = root_patterns().astype(np.int64)[:,:7]
    index = {r:i for i,r in enumerate(sorted(set(map(tuple,roots))))}
    assert len(index)==57
    result = []
    for g in inner_maps():
        mapped = {j:move(w,g) for j,w in inc.items()}
        if tuple(sorted(mapped.values()))!=target:
            continue
        for vertices in permutations(inc):
            if tuple(mapped[j] for j in vertices)!=target:
                continue
            rank = {v:i for i,v in enumerate(vertices)}
            orient = sum(((rank[inner[i-1][0]]>rank[inner[i-1][1]])^((orientation>>(i-1))&1))
                         <<(g[i]-2) for i in range(2,8))
            for h in range(8):
                for s in range(2):
                    gauge = [(-1)**(((i&h).bit_count()+s)%2) for i in range(1,8)]
                    mask = sum(int(gauge[i-1]<0)<<(i-2) for i in range(2,8))
                    if mask^orient!=CASES[target][0]:
                        continue
                    transformed = roots.copy()
                    for i in range(1,8):
                        transformed[:,g[i]-1] = roots[:,i-1]*gauge[g[i]-1]
                    plus = np.array([1<<index[tuple(row)] for row in transformed],dtype=np.uint64)
                    minus = np.array([1<<index[tuple(-row)] for row in transformed],dtype=np.uint64)
                    result.append((vertices,plus,minus))
    return result


def coefficients(basis, tilt):
    if basis==three.BASIS:
        return three.PARITY,three.PENALTY,three.SCALE,three.RAW_SUPPORT
    label = ','.join(map(str,basis))
    source = json.loads(four.ORDINARY.read_text())
    extra = json.loads(four.DATA.read_text())
    records = [source[f'{i}/{label}'] for i in range(len(four.REGIMES)) if f'{i}/{label}' in source]
    records.extend(extra.get(label,[]))
    pairs = [(v,v+1) for v in range(2,16,2)]
    selected = (3,4,5,6)
    normals,rhs = constraints(1,pairs,selected)
    hk,ck = weights(1,8,pairs,selected,F(0))
    parity = parity_rows(basis)
    target = next((b,s) for t,b,s in CRITICAL_TILTS if t==tilt)
    for st,record in records:
        z = [F(record.get(str(i),0)) for i in range(24)]
        if F(st)==tilt and tilted_line(parity,normals,rhs,1,hk,ck,0,F(0),z,tilt)==target:
            break
    else:
        raise AssertionError((basis,tilt))
    fee = np.asarray([24*F(h)+(24-48*tilt)*F(c) for h,c in zip(hk,ck)],dtype=object)
    objective = fee.copy()
    objective[0] = 12*tilt
    residual = objective-np.asarray(z,dtype=object)@normals
    d = lcm(*(F(x).denominator for x in (*residual,*fee)))
    v = np.asarray([int(d*x) for x in residual],dtype=np.int64)
    w = np.asarray([int(d*x) for x in fee],dtype=np.int64)
    return v,w,48*d,F(int((parity@v).max(1).sum()),48*d*len(parity))


@lru_cache(None)
def unpriced(words, vtuple, wtuple):
    """Integer maxima by selected cut and by orientation modulo all signed Walsh gauges."""
    v,w = np.asarray(vtuple),np.asarray(wtuple)
    reps,_ = orientation_classes()
    sign = 1-2*((reps[:,None]>>np.arange(15))&1)
    roots = root_patterns().astype(np.int64)
    walsh = 1-2*((np.asarray(SIMPLEX)[:,None]>>np.arange(15))&1)
    groups = [np.all(1-2*abs(roots)==row,axis=1) for row in walsh]
    tables = []
    for cut in (np.asarray(words)[:,None]>>np.arange(15))&1:
        raw = ((1-2*cut)*walsh)@v
        twice = abs(roots)@(cut*w)-(sign*(cut*w))@roots.T
        negative = np.stack([twice[:,group].min(1)//2 for group in groups],axis=1)
        tables.append((raw-8*negative).max(1))
    return np.asarray(tables)


def check_hard(edges, y, ix, v, w, den, raw, is_three, target):
    _,accept,price3,price4,split=CASES[target]
    assert price3*split==F(1,64)
    roots = root_patterns().astype(np.int64)
    reps,_ = orientation_classes()
    orientation = reps[ix]
    sign = 1-2*((orientation[:,None]>>np.arange(15))&1)
    e = np.asarray(edges)
    states = 1-2*y
    cuts = (states[:,e[:,0]]-states[:,e[:,1]])//2
    parity = (1-2*(abs(cuts[:,None,:])!=abs(roots[None,:,:])))@v
    values = np.asarray([r-4*(abs(roots)@(abs(c)*w)-(sign*(c*w))@roots.T)
                         for c,r in zip(cuts,parity)])
    inner = tuple(map(tuple,edges[:7]))
    for j,o in enumerate(orientation):
        charts = hard_charts(inner,int(o)%128,target)
        if not charts:
            if is_three:
                assert F(int(values[:,j,:].max(1).sum()),den*len(y))<=raw-F(1,64)
            continue
        for vertices,plus,minus in charts:
            colors=y[:,list(vertices)]
            flip=colors[:,0]
            row=(colors[:,1:]^flip[:,None])@(1<<np.arange(4))
            ids=np.where(flip[:,None],minus[None,:],plus[None,:])
            bad=((accept[row,None]&ids)==0).astype(np.int64)
            price = price3 if is_three else -price4
            value = price.denominator*values[:,j,:]+den*price.numerator*bad
            bound = F(int(value.max(1).sum()),den*len(y)*price.denominator)
            assert bound<=raw-(0 if is_three else F(1,128)+price4*split), (bound,raw)


def check_mark(basis, tilt, dangerous=None):
    words = tuple(sorted(lift(s)^w for s in span(basis) for w in SIMPLEX))
    index = {w:i for i,w in enumerate(words)}
    root3 = basis==three.BASIS
    v,w,den,raw = coefficients(basis,tilt)
    table = unpriced(words,tuple(v),tuple(w))
    reps,classes = orientation_classes()
    group = linear_group()
    if root3:
        counts=(32792,2925)
        group=np.array([g for g in stabilizer(group,basis) if set(g[list(three.HIGHS)])==three.HIGHS])
    else:
        counts=four.CASES[basis][:2]
    result = set()
    for edges in graph_representatives(basis,words,index,group,anchor=1,kernel=8,expected=counts):
        n=1+max(map(max,edges))
        if root3 and n!=5:
            continue
        star=stars(edges)
        sig=signature(tuple(sorted(star.values())))
        if not root3 and sig not in dangerous:
            continue
        y=(np.arange(1<<(n-1))[:,None]>>(np.arange(n)-1).clip(min=0))&1
        y[:,0]=0
        e=np.asarray(edges)
        cuts=y[:,e[:,0]]^y[:,e[:,1]]
        ids=np.asarray([index[int(x)] for x in cuts@BITS])
        orient=classes[((cuts*y[:,e[:,0]])@BITS)[:,None]^reps[None,:]]
        best=table[ids[:,None],orient].sum(0)
        if sig in CASES:
            # All k4 gauges must be checked because a negative price is subtracted.
            # This also covers the other inner gauge classes with the unpriced k3 bound.
            check_hard(edges,y,np.arange(len(reps)),v,w,den,raw,root3,sig)
        if root3 and F(int(best.max()),den*len(y))>raw-F(1,64):
            result.add(sig)
        if not root3 and sig not in CASES:
            assert F(int(best.max()),den*len(y))<=raw-F(1,128)
    return result


@lru_cache(1)
def verify():
    three.verify()
    assert three.SIGNED_SUPPORT<=three.RAW_SUPPORT-F(1,64)
    dangerous=check_mark(three.BASIS,F(0))
    assert set(CASES)<=dangerous and len(dangerous)==4
    for basis in four.CASES:
        for t,_,_ in CRITICAL_TILTS:
            check_mark(basis,t,dangerous)
    return F(1,64),F(1,128)


def clip(values,k,subtype,m,n,lo,hi,scale):
    from r27_joint_phase import indices
    discount3,discount4=verify()
    mark,hits=indices()
    if k==3:
        cap=three.RAW_SUPPORT+F(3,8)-m/4-(discount3 if subtype=='discount3' else 0)
        values[:,:,mark]=np.minimum(values[:,:,mark],-((-scale*cap)//1))
    elif k==4:
        loss=discount4 if subtype=='discount4' else 0
        cap=min(max((b+s*x-t*(y+F(1,2)+x/4)-loss)/(F(1,2)-t)
                    for x in (m,n) for y in (lo,hi)) for t,b,s in CRITICAL_TILTS)
        for j in hits:
            values[:,:,j]=np.minimum(values[:,:,j],-((-scale*cap)//1))


def add(context,data,m,n):
    import r26_conditional_verify as base
    import r26_dense_kernel_triangle as triangle
    import r26_inner_histogram as hist
    local,deficits,groups,intervals,level=context
    output=[]
    for (tag,block,supports),(lo,hi,marked,_) in zip(groups,intervals):
        rows=[]
        if marked and hi>=F(52,100):
            prior=[]
            for k in range(5):
                cap=max(1-x/2+k*(3*x/2-1)/4 for x in (m,n))+hi
                if k:
                    previous=base.support_at_slope(data,(3855,),m,n,lo,hi,k,1)
                    if previous is not None:cap=min(cap,previous)
                prior.append(cap)
            for subtype in ('discount3','discount4'):
                localrows=hist.aligned_profiles(m,n,lo,hi,subtype=subtype)
                rows.extend(tuple(map(min,row,prior)) for row in localrows)
        if rows:
            supports=[*supports,(F(1,4),F(1),triangle.mean_envelope(set(rows)),
                                 tuple(map(max,zip(*rows))),False)]
        output.append((tag,block,supports))
    return local,deficits,output,intervals,level


if __name__=='__main__':
    print('Verified shared-kernel support discounts',verify())
