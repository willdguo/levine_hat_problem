"""Certify the sparse score by fixing the signed deficits of the two highs on a maximizing line."""
import gzip
import json
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, product
from pathlib import Path

import numpy as np

import r24_anchor_verify as anchor
import r26_dense_kernel_type as kernel
import r26_inverse_convolution as convolution
import r26_inverse_sparse_verify as sparse
import r27_dense_sparse_transfer as transfer
import r27_maximal_matches as matches

D,W=transfer.D,transfer.W
UNIT=sparse.previous.line.COEFFICIENT_SCALE
ZDEN=2**21
TARGET=F(63,100)
ROOT=Path(__file__).resolve().parent


def read(name):
    with gzip.open(ROOT/f'r27_sparse_marked_line_{name}.json.gz','rt') as file:
        return json.load(file)


@lru_cache(None)
def marked_type(basis,a,left,right):
    labels=tuple(anchor.lift(s) for s in anchor.span(basis))
    candidates=[]
    for x,y in product(left,right):
        for b,c in ((x,y),(y,x)):
            perm=anchor.span((a,b,c))
            syndromes={kernel.IDENTIFY[sum(((word>>(perm[i]-1))&1)<<(i-1)
                                            for i in range(1,8))] for word in labels}
            candidates.append(sum(1<<s for s in syndromes))
    return min(candidates)


def types_and_charts():
    # The two matched anchor lines force zero syndrome bits on slots 3 and 5.
    # Exhaust all subspaces of the two free slots 6 and 7 and all eight relabellings.
    perms=[anchor.span((1,b,c)) for x,y in product((2,3),(4,5)) for b,c in ((x,y),(y,x))]
    leaders={}
    free=(4,8,12)
    for space in ([0],*([0,i] for i in free),[0,*free]):
        masks=[]
        for pm in perms:
            ids={kernel.IDENTIFY[sum(((kernel.WORDS[i]>>(pm[j]-1))&1)<<(j-1)
                                     for j in range(1,8))] for i in space}
            masks.append(sum(1<<s for s in ids))
        leader=F(sum(max(7-2*(kernel.WORDS[i]^w).bit_count()
                         for w in kernel.WALSH) for i in space),len(space))
        tag=min(masks)
        assert leaders.setdefault(tag,leader)==leader
    assert leaders=={1:7,17:6,4097:5,4369:5}
    with gzip.open(sparse.previous.LOCAL,'rt') as file:
        active={key.split('/')[0] for key in json.load(file)}
    catalogue=json.loads((anchor.ROOT/'r24_flat_certificates.json').read_text())
    extra=json.loads((anchor.ROOT/'r25_signed_entry_certificates.json').read_text())
    catalogue.update({k:v for k,v in extra.items() if k not in catalogue})
    group=anchor.linear_group()
    charts=[[],[],[]]
    types=[[],[],[]]
    for label in catalogue:
        if label not in active:
            continue
        basis=tuple(map(int,label.split(',')))
        for a,pairs,high in anchor.flags(basis,group):
            for i,j in combinations(high,2):
                h=pairs[i][0]^pairs[j][0]
                k=next(k for k,pair in enumerate(pairs) if h in pair)
                count=len(high)-2
                types[count].append(marked_type(basis,a,tuple(pairs[i]),tuple(pairs[j])))
                charts[count].append((basis,a,pairs,high,(i,j,k)))
    assert all(set(part)<=set(leaders) for part in types)
    indices=[{tag:np.flatnonzero(np.asarray(part)==tag) for tag in leaders} for part in types]
    return leaders,indices,charts


def local_planes(chart,tilt,witnesses,*,kernel_pairs=(),kernel_price=F(1),
                 raw_objective=None, constant_shift=F(0), coefficient_shift=F(0),
                 word_objective=None, low_price=F(1)):
    basis,a,pairs,high,inside=chart
    points=np.eye(15,dtype=np.int64)
    pair_unit=np.eye(7,dtype=np.int64)
    empty=np.zeros(7,dtype=np.int64)
    zero=np.zeros(15,dtype=np.int64)
    cuts=np.bitwise_xor.outer([anchor.lift(s) for s in anchor.span(basis)],anchor.SIMPLEX)
    signs=1-2*((cuts[:,:,None]>>np.arange(15))&1)
    raw,signed,params=[],[],[]
    # Multiply the right side by 2, using coordinates 1,M,A,U_lower,U_upper.
    def put(x,y,coeff):
        raw.append(x)
        signed.append(y)
        params.append([*coeff,*([0]*(5-len(coeff)))])
    for point in points:
        put(point-points[a-1],empty,[0])
    put(-points[a-1],empty,[0,-2])
    put(points[a-1],empty,[0,2])
    for i,(x,y) in enumerate(pairs):
        pair=points[x-1]+points[y-1]
        direction=-1 if i in high else 1
        put(direction*pair,empty,[4*direction,-2*direction])
        put(-pair,2*pair_unit[i],[0])
    for i,j in combinations(high,2):
        h=pairs[i][0]^pairs[j][0]
        k=next(k for k,pair in enumerate(pairs) if h in pair)
        line=pair_unit[i]+pair_unit[j]+pair_unit[k]
        put(zero,line,[2,3,-2])
        masks=[sum(1<<(v-1) for v in (x,y,x^y)) for x,y in product(pairs[i],pairs[j])]
        if not any(all((word&anchor.lift(s)).bit_count()%2==0 for s in basis) for word in masks):
            put(zero,line,[3,1])
        if set(inside)=={i,j,k}:
            put(zero,-line,[-2,-3,2])
    i,j,_=inside
    put(zero,pair_unit[i]+pair_unit[j],[0,4,0,-2])
    put(zero,-pair_unit[i]-pair_unit[j],[0,-4,0,0,2])
    assert all(k not in high and k not in inside for k in kernel_pairs)
    assert kernel_price*ZDEN == int(kernel_price*ZDEN)
    assert low_price*ZDEN == int(low_price*ZDEN) and tilt*ZDEN/2 == int(tilt*ZDEN/2)
    obj=np.array([0 if k in inside else tilt*ZDEN//2 if k in high
                  else int(kernel_price*ZDEN) if k in kernel_pairs else int(low_price*ZDEN)
                  for k in range(7)],dtype=np.int64)
    j=len(high)-2
    low_weight=low_price*(4-j)+len(kernel_pairs)*(kernel_price-low_price)
    out=[]
    for w in witnesses:
        z=np.zeros(len(params),dtype=np.int64)
        for i,value in w:
            assert 0<=i<len(z) and z[i]==0 and 0<value<1001*ZDEN
            z[i]=value
        assert 8*sum(map(int,z))<2**60
        parity=-(z@np.asarray(raw))
        if raw_objective is not None:
            assert raw_objective.shape == parity.shape and raw_objective.dtype == np.int64
            parity += raw_objective
        rest=obj-z@np.asarray(signed)
        assert sum(abs(int(v)) for v in parity)*len(cuts)<2**61
        assert 4*sum(abs(int(v)) for v in rest)<2**61
        payoff=signs@parity
        if word_objective is not None:
            assert payoff.shape == word_objective.shape and word_objective.dtype == np.int64
            payoff += word_objective
        sup=F(int(payoff.max(1).sum()),len(cuts)*ZDEN)
        sup+=F(int(np.maximum(rest,-4*rest).sum()),ZDEN)
        c,m,aa,ul,ur=(F(int(v),2*ZDEN) for v in z@np.asarray(params))
        # Both U rows involve the same actual U. Bound the combined slope once.
        plane=(low_weight-sup-c+constant_shift,F(j*tilt,2)-F(low_weight,2)-m+coefficient_shift,-aa,-(ul+ur))
        out.append([int(v*UNIT//1) for v in plane])
    return out


class Profiles:
    def __init__(self):
        self.old=transfer._profiles()
        self.pack=matches.profiles(self.old.outside)
        self.leaders,self.idx,charts=types_and_charts()
        records=read('supports')
        tables=defaultdict(list)
        ids=defaultdict(list)
        for key,duals in records.items():
            j,t,i=map(int,key.split('/'))
            assert 0<=j<=2 and t in (1,2) and 0<=i<len(charts[j])
            planes=local_planes(charts[j][i],t,duals)
            k=(j,F(t,2))
            tables[k].extend(planes)
            ids[k].extend([i]*len(planes))
        assert set(tables)==set(self.pack)
        self.extra={k:(np.asarray(ids[k]),np.asarray(v,dtype=np.int64)) for k,v in tables.items()}

    @lru_cache(500)
    def before_split(self,m,n,a,b):
        scores={}
        shift=max(0,m-D//2-b)
        for key,(rows,bad,bonus,pack) in self.pack.items():
            maxrow=int(np.abs(rows).max())
            assert 8*((D+n+b)*maxrow+int(bonus.max())*shift*(UNIT//sparse.previous.line.MULTIPLIER_SCALE))<2**62
            base=D*rows[...,0]+np.minimum(m*rows[...,1],n*rows[...,1])+np.minimum(a*rows[...,2],b*rows[...,2])
            base+=bonus*shift*(UNIT//sparse.previous.line.MULTIPLIER_SCALE)
            assert UNIT*(D+n+b)*int(np.abs(pack).max())<2**62
            price=D*pack[...,0]+np.minimum(m*pack[...,1],n*pack[...,1])+np.minimum(a*pack[...,2],b*pack[...,2])
            scores[key]=np.maximum(8*base.max(1),UNIT*price.max(1))
        return scores

    @lru_cache(1400)
    def bounds(self,m,n,a,b,ul,ur):
        assert 0<=m<=n<=D and 0<=a<=b<=D and 0<=ul<=ur<=b
        ans={tag:{} for tag,leader in self.leaders.items() if 2*D+4*m-2*b<=D*leader}
        for key,old in self.before_split(m,n,a,b).items():
            idx,rows=self.extra[key]
            scores=old.copy()
            assert 8*(D+n+b+ur)*int(np.abs(rows).max())<2**62
            value=D*rows[:,0]+np.minimum(m*rows[:,1],n*rows[:,1])+np.minimum(a*rows[:,2],b*rows[:,2])+np.minimum(ul*rows[:,3],ur*rows[:,3])
            np.maximum.at(scores,idx,8*value)
            if b<m-D//2:
                scores[self.pack[key][1]]=2**62
            for tag,data in ans.items():
                marked=self.idx[key[0]][tag]
                lowest=int(scores[-1])
                if len(marked):
                    lowest=min(lowest,int(scores[marked].min()))
                data[key]=F(lowest,8*D*UNIT)
        return ans


def verify_slab(db,m0,n0,saved):
    visited=set()
    def visit(m,n,a,b,w,v):
        outside=db.old.exterior(m,n,a,b) if a<D else None
        simple=lambda ds:sparse.previous.simple(m,n,a,w,v,ds,TARGET,sparse.ZERO_RANGE)
        if simple(outside):
            return
        key='/'.join(map(str,(m,n,a,b,w,v)))
        if key not in saved:
            widths=[F(2*(n-m),D) if n-m>=2 else 0,F(b-a,D) if a<D and b-a>=2 else 0,F(2*(v-w),W) if v-w>=2 else 0]
            size,axis=max((size,i) for i,size in enumerate(widths))
            assert size>0,key
            x=[m,n,a,b,w,v]
            y=x.copy()
            i=2*axis
            x[i+1]=y[i]=(x[i]+x[i+1])//2
            visit(*x)
            visit(*y)
            return
        visited.add(key)
        kind,cert=saved[key]
        base,rhs=convolution.comparisons(m,n,a,b,w,v,db.old.fano(m,n),outside)
        if kind=='base':
            assert transfer.proves(base,rhs,cert,m,n,v,TARGET),key
            return
        assert kind=='U' and a<D
        def check(ul,ur,evidence):
            if isinstance(evidence,list):
                assert len(evidence)==2 and ur-ul>=2
                mid=(ul+ur)//2
                check(ul,mid,evidence[0])
                check(mid,ur,evidence[1])
                return
            typed=db.bounds(m,n,a,b,ul,ur)
            assert set(map(int,evidence))==set(typed)
            for tag,local in typed.items():
                dual=evidence[str(tag)]
                if dual=='elementary':
                    assert simple(local)
                    continue
                rows=list(base)
                values=list(rhs)
                def put(j,c,h,l):
                    row=[0]*23
                    row[14+j],row[17+j],row[20+j]=c,h,l
                    rows.append(row)
                    values.append(0)
                for (j,t),lower in local.items():
                    put(j,lower,-t,-1)
                put(1,F(2*a-ur,D),-2,-1)
                put(2,F(2*a-ur,D),-1,-1)
                put(2,F(ul,D),-1,0)
                assert transfer.proves(rows,values,dual,m,n,v,TARGET),(key,ul,ur,tag)
        knots=sorted({0,b,*[b*i//4 for i in range(1,4)]})
        assert len(cert)==len(knots)-1
        for ul,ur,proof in zip(knots,knots[1:],cert):
            check(ul,ur,proof)
    kn=(0,W//4,9*W//32,19*W//64,5*W//16)
    for w,v in zip(kn,kn[1:]):
        for a,b in ((0,D),(D,30*D)):
            visit(m0,n0,a,b,w,v)
    assert visited==set(saved)


if __name__=='__main__':
    profiles=Profiles()
    print('Sparse maximal-line local supports verified.',flush=True)
    moments=read('moments')
    cuts=(7120,7400,8000,10000)
    assert set(moments)=={f'{l}/{r}' for l,r in zip(cuts,cuts[1:])}
    for l,r in zip(cuts,cuts[1:]):
        verify_slab(profiles,D*l//10000,D*r//10000,moments[f'{l}/{r}'])
        print('Verified',F(l,10000),F(r,10000),TARGET,flush=True)
