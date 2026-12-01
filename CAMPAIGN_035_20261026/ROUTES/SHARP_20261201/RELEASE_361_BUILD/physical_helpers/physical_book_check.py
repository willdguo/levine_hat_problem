"""Certify the book product inequality; external endpoint labels retain their actual independent signs."""
from fractions import Fraction as F
from itertools import combinations, permutations
from functools import lru_cache
from collections import Counter
from math import lcm
import argparse
import json

import numpy as np

C = F(727,224)
EX = (2,4,6,8)
PRICES = (2,3,4,6,8,12,16,24,32,64,128)  # four times the actual loss price

def words(k):
    return (2*((np.arange(1<<k)[:,None] >> np.arange(k-1,-1,-1)) & 1)-1).astype(np.int16)

def layouts():
    for count in range(5):
        for slots in combinations(range(4),count):
            for retained in permutations(EX,count):
                used=dict(zip(slots,retained))
                new=iter(range(9,13))
                yield tuple(used[j] if j in used else next(new) for j in range(4))

def matches(p):
    return max(sum(p[j^t]==EX[j] for j in range(4)) for t in range(4))

def price(layout, normal, cutoff, node_limit=500000, pair_suffix=False):
    n=max((8,*layout))+1
    X=words(n)
    vs=[v for v in range(1,16) if ((v&normal).bit_count()&1)==0]
    reps=[r for r in range(16) if r<(r^normal)]
    other=np.array(reps)^normal
    edges={}
    for leaf,t in enumerate((1,4,5,8,9,12,13),2):
        edges[t]=(1,leaf)
        edges[t^6]=(0,leaf)
    chars=np.array([[(-1)**((v&r).bit_count()&1) for r in range(16)] for v in edges],dtype=np.int16)
    def losses(x):
        A=np.stack([(x[:,i]-x[:,j])//2 for i,j in edges.values()],1)
        score=A@chars
        return score.max(1)[:,None]-score
    loss1=losses(X)
    X2=X[:,:9].copy()
    if normal==1:
        for j,idx in zip(EX,layout): X2[:,j]=X[:,idx]
    elif normal==2: X2[:,0]=X[:,layout[0]]
    loss2=losses(X2)
    plus=np.minimum((loss1+loss2)[:,reps],(loss1+loss2)[:,other])
    minus=np.minimum((loss1[:,reps]+loss2[:,other]),(loss1[:,other]+loss2[:,reps]))
    cost=np.column_stack((plus,minus))
    budget=F(7,2)*(C-cutoff)
    if F(int(cost.min(1).sum()),len(X)) >= budget:
        return dict(result='incompatible',cost=str(F(int(cost.min(1).sum()),len(X))))
    # keep integer caps in units of 1/unit, with any dyadic denominator up to 2^24
    unit=lcm(4*budget.denominator*(1<<24),cutoff.denominator)
    goal=int(cutoff*unit)
    def cap(total,k,N):
        assert unit%(4*N)==0 and unit%(4*budget.denominator)==0
        return total*(unit//(4*N))+k*budget.numerator*(unit//(4*budget.denominator))
    @lru_cache(None)
    def ctx(count):
        assert count<=20
        return words(count),np.repeat(cost,1<<(count-n),axis=0)
    def type_key(i,j):
        if i<n and j<n: return (i,j)
        if i<n:return (i,n)
        if j<n:return (n,j)
        return (n,n+1)
    def all_edges(count):
        # Already used fresh hats, a single new hat, or two ordered new hats.
        yield from permutations(range(count),2)
        for i in range(count):
            yield i,count
            yield count,i
        yield count,count+1
    X0,loss0=ctx(n+2)
    marginal=[]
    for v in [0,*vs]:
        s=np.array([(-1)**((v&r).bit_count()&1) for r in reps],dtype=np.int16)
        signs=np.r_[s,-s]
        good=loss0[:,signs==1].min(1)
        bad=loss0[:,signs==-1].min(1)
        caps={}
        for i,j in all_edges(n):
            A=(X0[:,i]-X0[:,j])//2
            caps[i,j]=min(cap(int(np.maximum(4*A-k*good,-4*A-k*bad).sum()),k,len(A))
                          for k in PRICES)
        marginal.append((v,signs,caps))
    zero=marginal.pop(0)
    def separation(item):
        vals=sorted(item[2].values(),reverse=True)
        return vals[0]-vals[1]
    marginal.sort(key=separation,reverse=True)
    remaining=[max(zero[2].values())+sum(max(x[2].values()) for x in marginal[i:]) for i in range(8)]
    if pair_suffix:
        # Independently maximize each of four two-position groups in the suffix.
        # This bounded calculation only aims at beating the sum of the individual
        # maxima. Every surviving assignment is checked physically and jointly.
        seq=[*marginal,zero]
        for i in range(6,-1,-1):
            v,sign1,caps1=seq[i]
            w,sign2,caps2=seq[i+1]
            best=-10**30
            for e in sorted(all_edges(n),key=lambda e:-caps1[type_key(*e)]):
                c1=max(n,max(e)+1)
                upper1=caps1[type_key(*e)]
                if upper1+max(caps2.values())<=best:
                    break
                for f in sorted(all_edges(c1),key=lambda f:-caps2[type_key(*f)]):
                    upper=upper1+caps2[type_key(*f)]
                    if upper<=best:break
                    count=max(c1,max(f)+1)
                    xc,lc=ctx(count)
                    data=2*((xc[:,e[0]]-xc[:,e[1]])[:,None]*sign1
                            +(xc[:,f[0]]-xc[:,f[1]])[:,None]*sign2)
                    for k in PRICES:
                        upper=min(upper,cap(int((data-k*lc).max(1).sum()),k,len(xc)))
                        if upper<=best:break
                    best=max(best,upper)
            tail=remaining[i+2] if i+2<8 else 0
            remaining[i]=min(remaining[i],best+tail,
                             max(caps1.values())+remaining[i+1])
    stats=Counter()
    def visit(idx,table,count,bound):
        stats['nodes']+=1
        if stats['nodes']>node_limit:raise RuntimeError(('node limit',normal,layout,stats))
        if idx==7:
            stats['leaves']+=1
            # Final input pair can use up to two new, independently integrated hats.
            xc,lc=ctx(count+2)
            scores=np.repeat(table,4,axis=0)
            pairs=list(all_edges(count))
            A=np.stack([(xc[:,i]-xc[:,j])//2 for i,j in pairs],1)
            acc=None
            for k in PRICES:
                priced=scores-k*lc
                p=priced[:,:8].max(1);m=priced[:,8:].max(1)
                sums=np.maximum(p[:,None]+4*A,m[:,None]-4*A).sum(0)
                vals=np.asarray([cap(int(z),k,len(xc)) for z in sums],dtype=np.int64)
                acc=vals if acc is None else np.minimum(acc,vals)
                if int(acc.max())<=goal:break
            if int(acc.max())>goal:
                raise RuntimeError(('unverified physical tuple',normal,layout,
                                    str(F(int(acc.max()),unit)),count))
            return int(acc.max())
        v,sig,cs=marginal[idx]
        def key(pair):return -cs[type_key(*pair)]
        best=-10**30
        for i,j in sorted(all_edges(count),key=key):
            simple=bound+cs[type_key(i,j)]+remaining[idx+1]
            if simple<=goal:
                best=max(best,simple)
                break
            new_count=max(count,i+1,j+1)
            xc,lc=ctx(new_count)
            prev=table if count==new_count else np.repeat(table,1<<(new_count-count),axis=0)
            data=prev+2*(xc[:,i]-xc[:,j])[:,None]*sig
            adjusted=min(cap(int((data-k*lc).max(1).sum()),k,len(xc)) for k in PRICES[:1])
            for k in PRICES[1:]:
                if adjusted+remaining[idx+1]<=goal:break
                adjusted=min(adjusted,cap(int((data-k*lc).max(1).sum()),k,len(xc)))
            if adjusted+remaining[idx+1]<=goal:
                best=max(best,adjusted+remaining[idx+1])
            else:
                best=max(best,visit(idx+1,data,new_count,adjusted))
        return best
    out=visit(0,np.zeros_like(cost),n,0)
    assert out<=goal,(normal,layout,F(out,unit),cutoff)
    return dict(result='pass',ceiling=str(F(out,unit)),nodes=stats['nodes'],leaves=stats['leaves'])

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--cutoff',type=F,default=F(155,48))
    ap.add_argument('--extra',action='store_true')
    ap.add_argument('--one',type=int)
    ap.add_argument('--pair-suffix',action='store_true')
    args=ap.parse_args()
    if args.extra or args.one is not None:
        for i,layout in enumerate(layouts()):
            if matches(layout)>=3 or args.one is not None and i!=args.one:continue
            print(json.dumps(dict(i=i,layout=layout,normal=1,**price(layout,1,args.cutoff,pair_suffix=args.pair_suffix))),flush=True)
    else:
        for a,layout in ((1,EX),(1,(2,4,6,9)),(2,(0,)),(2,(9,)),(3,())):
            print(json.dumps(dict(layout=layout,normal=a,**price(layout,a,args.cutoff,pair_suffix=args.pair_suffix))),flush=True)
