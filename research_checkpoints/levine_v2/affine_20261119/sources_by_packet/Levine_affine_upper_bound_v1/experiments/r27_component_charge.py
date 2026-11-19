"""Shared physical-response loss on structural squares with two, three or four highs."""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from math import comb
import json

import numpy as np

from r24_flat_verify import SIMPLEX
from r24_signed_rank4 import graphs
from r25_signed_dense_kernel import ORDINARY, REGIMES
from r26_conditional_verify import lower_integer, upper_integer
from r26_dense_conditional import constraints, parity_rows
from r26_dense_declare_low import weights
from r26_dense_four_central import CRITICAL, CRITICAL_TILTS
from r26_dense_outer_clip import tilted_line
from r26_lower_declare import START, END, SIGNED_K2, SIGNED_TWO_TYPES
from r26_signed_anchor_four import DATA
from r26_wide_critical import ordinary_cap
from r27_structural_paths import probability

# Rank and effective number of independent, equally weighted signs.
CAPS = {9:(3,1),15:(4,2),2313:(4,2),13107:(5,3),3855:(5,3)}


@lru_cache(None)
def verify():
    """Replay every cut gap and every graph gluing assertion for the six physical orbits."""
    ordinary = json.loads(ORDINARY.read_text())
    more = json.loads(DATA.read_text())
    selected = (3,4,5,6)
    pairs = [(v,v+1) for v in range(2,16,2)]
    normals, rhs = constraints(1,pairs,selected)
    hw, cw = weights(1,8,pairs,selected,0)
    walsh = 1-2*((np.asarray(SIMPLEX)[:,None]>>np.arange(15))&1)
    counts = {}
    for basis, kind in CRITICAL.items():
        key = ','.join(map(str,basis))
        records = [ordinary[f'{i}/{key}'] for i in range(len(REGIMES)) if f'{i}/{key}' in ordinary]
        records.extend(more.get(key,[]))
        rows = parity_rows(basis)
        for tilt, b, s in CRITICAL_TILTS:
            for tag, raw in records:
                if F(tag)!=tilt:
                    continue
                dual = [F(raw.get(str(j),0)) for j in range(24)]
                if any(dual[20:]) or min(dual)<0:
                    continue
                if tilted_line(rows,normals,rhs,1,hw,cw,0,F(0),dual,tilt)!=(b,s):
                    continue
                vector = np.array([24*x+(24-48*tilt)*y for x,y in zip(hw,cw)],dtype=object)
                vector[0] += 12*tilt
                vector -= np.array(dual,dtype=object)@normals
                values = walsh@vector
                if values[0]-max(values[1:]) >= 16:
                    break
            else:
                raise AssertionError((basis,tilt))
        ranks = []
        for edges in graphs(basis):
            inner = set().union(*map(set,edges[:7]))
            all_hats = set().union(*map(set,edges))
            component = list(range(max(all_hats)+1))
            for i,j in edges[:7]:
                left,right = component[i],component[j]
                component = [left if c==right else c for c in component]
            nc = len({component[j] for j in inner})
            rank = len(inner)-nc
            thirds = [set(edges[j-1])&set(edges[j]) for j in (8,10,12,14)]
            assert all(len(x)==1 for x in thirds)
            third = [next(iter(x)) for x in thirds]
            assert len({component[j] for j in third})==1
            fresh = all_hats-inner
            if fresh:
                assert len(fresh)==1 and set(third)==fresh
            ranks.append((rank,nc,bool(fresh)))
        assert ranks
        rank_cap,signs = CAPS[kind]
        for rank,nc,unused in ranks:
            assert rank<=rank_cap and nc-1<=signs+rank_cap-rank
        # A kernel permitting ANY fresh extension can use two global heavy hats.
        # Rank and connectivity are determined by the inner physical graph alone.
        for rank,nc,fresh in ranks:
            if fresh:
                assert nc+1<=signs+rank_cap-rank
        counts[basis] = len(ranks)
    assert counts=={(15,):16,(1,14):184,(1,490):184,(1,2,12):3256,
                    (1,2,1640):3256,(1,10,1636):3132}, counts
    return counts


def _charge_coefficients(rank,degree):
    """Supporting affine lines for the positive part of the normalized sign sum."""
    factor = F(1,6*2**rank)
    for j in range((degree+1)//2):
        prob = sum(F(comb(degree,i),2**degree) for i in range(j+1))
        mean = sum(F(comb(degree,i)*(degree-2*i),degree*2**degree) for i in range(j+1))
        yield factor*prob,factor*mean


def _rooted(s):
    return 3*(F(1,16)+(s-F(1,2))**2 if s<=F(3,4) else (s-F(1,2))/2)


@lru_cache(2048)
def _global_rows(p,q):
    rows=[]
    for i in range(9):
        eta=F(i,8)
        s=q+eta*(1-q)
        exponents=[eta**(4-k) for k in (2,3,4)]
        rows.append((exponents,probability(s)))
        rows.append(([F(k,4)*v for k,v in zip((2,3,4),exponents)],q*_rooted(s)))
        rows.append(([F(4-k,4)*eta**(3-k) if k<4 else F(0) for k in (2,3,4)],
                     (1-p)*_rooted(s)))
    return rows


def augment(system,intervals,m,n,p,q):
    """Append five local mass columns; input uses the original four-high mark at column 20."""
    assert START<=m<=n<=END and F(1,2)<=p<=q<=1
    main,rhs,blocks,tags,(cross,limits),aux = system
    high_min,high_max=F(1,2)+m/4,F(1,2)+n/4
    ordinary=ordinary_cap(m,n)
    global_rows=_global_rows(p,q)
    bounds=[upper_integer(bound) for _,bound in global_rows]
    # The two largest colors have been removed. The tails obey sum c_i^2<=p^2/8
    # and sum c_i^3<=p^3/27 by convexity on the sorted probability simplex.
    bounds.extend([upper_integer(6*q*q/8),upper_integer(4*q**3/27)])
    result=[]; coupled=[]
    for iv,types,block,existing in zip(intervals,intervals.types,blocks,cross):
        lo,hi=iv[:2]
        w=block.shape[1]
        structural={2:w,3:w+1,4:20}
        outsider={2:w+2,3:w+3,4:w+4}
        supports=[]
        def put(terms):
            row=np.zeros(w+5,dtype=np.int64)
            sums=defaultdict(F)
            for col,value in terms:
                sums[col]+=value
            for col,value in sums.items():
                row[col]=lower_integer(value)
            supports.append(row)
        possible=set(types)&set(CAPS)
        for k in (2,3):
            put([(structural[k],1),(k,-int(bool(possible)))])
        for k in (2,3,4):
            put([(outsider[k],1),(structural[k],-1)])
        detail=getattr(intervals,'pair_graphs',False)
        if detail:
            from r27_pair_graph_catalogue import SHAPES
            # Pair-graph modes append the 17 shape masses, ten tagged masses,
            # and one further failure mass in the two paid modes.
            shapes=w-len(SHAPES)-10-int(detail in (30,31))
            path=[i for i,(k,word) in enumerate(SHAPES) if k==3 and word.bit_count()==2]
            assert len(path)==1 and shapes>=21
            put([(structural[3],1),(shapes+path[0],-1)])
        if possible and lo+high_min>2*ordinary:
            rank=max(CAPS[t][0] for t in possible)
            degree=max(CAPS[t][1] for t in possible)
            for tilt in (F(0),F(2,15),F(1,6),F(1,4),F(3,8)):
                struc=min(((1-2*tilt)/(1-2*z))*(b+max(s*m,s*n))+
                          (1-(1-2*tilt)/(1-2*z))*((hi+high_max) if tilt>=z else
                                                   (lo+high_min))/2 for z,b,s in CRITICAL_TILTS)
                for price in (F(1,4),F(1,2)):
                    pieces={}
                    for k in (2,3,4):
                        normal=ordinary
                        if k==3 and 3855 in possible:
                            normal=max(normal,F(3,4)-m/8-price/16)
                        if k==2 and set(types)&SIGNED_TWO_TYPES:
                            normal=max(normal,SIGNED_K2)
                        normal=(1-2*tilt)*normal+tilt*(hi+high_max)
                        load=min((1-x/2)/2+(F(1,2)-tilt)*(1-x/2+k*(3*x/2-1)/4)+
                                 tilt*(F(1,2)+x/4) for x in (m,n))
                        costs=[(k,load-normal),(structural[k],normal-struc),
                               (5+k,-F(1,6)),(10+k,-(F(1,2)-tilt)*(F(1,4)+price)),
                               (15+k,-(F(1,2)-tilt)/4)]
                        put(costs)
                        pieces[k]=costs
                    raw=next(((b,s) for z,b,s in CRITICAL_TILTS if z==tilt),None)
                    if raw is None:
                        continue
                    # Charge the particular dual at THIS tilt, independently of any
                    # other line attaining the minimum used in the unpaid rows.
                    paid=raw[0]+max(raw[1]*m,raw[1]*n)
                    for family in ((3,4),(2,3,4)):
                        base=[term for k in family for term in pieces[k]]
                        base.extend((structural[k],struc-paid) for k in family)
                        for prob,mean in _charge_coefficients(rank,degree):
                            terms=[(structural[k],prob+mean) for k in family]
                            terms.extend((outsider[k],-mean) for k in family)
                            terms.extend((k,-prob) for k in range(5))
                            put(base+terms)
        result.append(np.vstack((np.pad(block,((0,0),(0,5))),*supports)))
        rows=np.zeros((len(bounds),w+5),dtype=np.int64)
        for i,(values,_) in enumerate(global_rows):
            for k,value in zip((2,3,4),values):
                rows[i,structural[k]]=lower_integer(value)
        for k in (2,3,4):
            rows[-2,outsider[k]]=lower_integer(comb(k,2))
            rows[-1,outsider[k]]=lower_integer(comb(k,3))
        coupled.append(np.vstack((np.pad(existing,((0,0),(0,5))),rows)))
    return main,rhs,result,tags,(coupled,np.r_[limits,bounds]),aux+5


if __name__=='__main__':
    print('Verified structural response cut gaps and graph components:', verify(),flush=True)
