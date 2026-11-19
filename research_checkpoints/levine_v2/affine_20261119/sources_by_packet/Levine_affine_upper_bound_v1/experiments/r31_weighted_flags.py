"""Exact signed-flag duals with a weighted two-high-line minimum."""
import gzip
import json
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations,product
from math import ceil, floor
from pathlib import Path

import numpy as np

import r27_sparse_marked_line as marked
from r29_flat_excess_line import support_values
from r26_dense_signed_marks import SIGNED_CAP, CENTER_CAP

D,UNIT,ZDEN=marked.D,marked.UNIT,marked.ZDEN
ETA=F(3,20)
SCALE=8*D*UNIT
STORE=Path(__file__).with_suffix('.json.gz')


def flag_rows(chart,eta,caps):
    basis,anchor,pairs,high,inside=chart
    point=np.eye(15,dtype=np.int64)
    pair=np.eye(7,dtype=np.int64)
    raw=[];signed=[];rhs=[]
    def put(q=None,s=None,b=()):
        raw.append([0]*15 if q is None else list(q))
        signed.append([0]*7 if s is None else list(s))
        rhs.append([*b,*([0]*(4-len(b)))])
    for x in point:
        put(x-point[anchor-1])
    put(-point[anchor-1],b=[0,-1]);put(point[anchor-1],b=[0,1])
    for i,(x,y) in enumerate(pairs):
        q=point[x-1]+point[y-1]
        sign=-1 if i in high else 1
        put(sign*q,b=[2*sign,-sign]);put(-q,2*pair[i])
    for i,j in combinations(high,2):
        v=pairs[i][0]^pairs[j][0]
        k=next(k for k,pp in enumerate(pairs) if v in pp)
        total=pair[i]+pair[j]+pair[k]
        put(s=total-eta*(pair[i]+pair[j]),b=[1,F(3,2)-2*eta,-1,eta])
        triples=[sum(1<<(v-1) for v in (x,y,x^y)) for x,y in product(pairs[i],pairs[j])]
        if not any(all(not((u&marked.anchor.lift(z)).bit_count()%2) for z in basis) for u in triples):
            put(s=total,b=[F(3,2),F(1,2)])
        if set(inside)=={i,j,k}:
            put(s=-total,b=[-1,F(-3,2),1])
    i,j,_=inside
    put(s=pair[i]+pair[j],b=[0,2,0,-1])
    put(s=-pair[i]-pair[j],b=[0,-2,0,1])
    for i in range(7):
        put(s=pair[i],b=[0,1] if i in high else [1,F(-1,2)])
    j=len(high)-2
    for cap in caps:
        # The cap bounds the conditional six-position hyperplane
        # as in r29_maximum_line_hyperplanes. All seven pair scores
        # below are actual, so the head term uses the actual U.
        ss=[0 if i in inside else F(3,4) if i in high else 1 for i in range(7)]
        put(s=ss,b=[6*cap-F(1,2)-F(j,4),F(j,8)-F(5,4),1,F(-1,4)])
    words=np.bitwise_xor.outer([marked.anchor.lift(z) for z in marked.anchor.span(basis)],marked.anchor.SIMPLEX)
    cuts=1-2*((words[:,:,None]>>np.arange(15))&1)
    def exact(v):
        w=F(v)
        return F(int(w.numerator),int(w.denominator))
    return (np.asarray(raw,dtype=np.int64),
            np.asarray([[exact(v) for v in r] for r in signed],dtype=object),
            np.asarray([[exact(v) for v in r] for r in rhs],dtype=object),cuts)


def planes(chart,eta,t,caps,duals):
    raw,ss,rhs,cuts=flag_rows(chart,eta,caps)
    _,_,_,high,inside=chart;j=len(high)-2
    objective=np.array([0 if i in inside else t if i in high else 1 for i in range(7)],dtype=object)
    lower=[]
    for dual in duals:
        z=np.zeros(len(raw),dtype=np.int64)
        for i,value in dual:
            assert 0<=i<len(z) and z[i]==0 and 0<value<1001*ZDEN
            z[i]=value
        assert 16*sum(map(int,z))*len(cuts)<2**61
        parity=-z@raw
        sup=F(int((cuts@parity).max(1).sum()),len(cuts)*ZDEN)
        exact_z=np.asarray(z.tolist(),dtype=object)
        resid=objective-(exact_z@ss)/F(ZDEN)
        sup+=sum(max(v,-4*v) for v in resid)
        offset,slope,def_a,def_u=(exact_z@rhs)/F(ZDEN)
        out=[4-j-sup-offset,j*t-F(4-j,2)-slope,-def_a,-def_u]
        lower.append([floor(v*UNIT) for v in out])
    return lower


class Profiles:
    def __init__(self,old,path=STORE,charts=None):
        self.old=old
        if charts is None:
            _,ix,charts=marked.types_and_charts()
        else:ix=old.source.idx
        records=json.loads(gzip.decompress(Path(path).read_bytes()))
        parts={}
        for label,duals in records.items():
            jj,ii,tt=label.split('/',2);j,i,t=int(jj),int(ii),F(tt)
            assert i in ix[j][17] and t in (F(3,8),F(1,2),F(3,4),F(1))
            caps=[c for flag,c in enumerate((SIGNED_CAP,CENTER_CAP)) if i in old.marks[j,flag]]
            cuts=planes(charts[j][i],ETA,t,caps,duals)
            indices,values=parts.setdefault((j,t),([],[]))
            values.extend(cuts);indices.extend([i]*len(cuts))
        self.parts={k:(np.asarray(ix,dtype=int),np.asarray(pp,dtype=np.int64))for k,(ix,pp) in parts.items()}

    @lru_cache(1024)
    def bounds(self,m,n,a,b,u,v):
        assert F(3,4)<=F(m,D)<=F(n,D)<=F(885,1000)
        old=self.old;src=old.source
        regular=old.global_excess().original(m,n,a,b,u,v)
        result={}
        for (j,t),(idx,pp) in self.parts.items():
            left=regular[j,F(1,2)].clip(max=64*SCALE)
            right=regular[j,F(1)].clip(max=64*SCALE)
            if t>=F(1,2):
                rate=2*t-1
                scores=(rate.denominator-rate.numerator)*(left//rate.denominator)+rate.numerator*(right//rate.denominator)
            else:
                rates=(2*t,t)
                scores=np.maximum(*[(x//r.denominator)*r.numerator for x,r in zip((left,right),rates)])
            # No omitted-chart estimate needs modification beyond the
            # same everywhere-valid repair fee used for retained flags.
            scores-=ceil(SCALE*t*ETA*F(v,D)) if j else 0
            vals=support_values(pp,m,n,a,b,u,v)
            np.maximum.at(scores,idx,8*vals)
            result[j,t]=F(min(int(scores[-1]),int(scores[src.idx[j][17]].min())),SCALE)
        return result


def assemble(flags,old,m,n,a,b,w,v,u,ur,target,eta,**kwargs):
    import r31_weighted_line as line
    assert eta==ETA and old is flags.old
    rows,rhs=line.assemble(old,m,n,a,b,w,v,u,ur,target,eta,**kwargs)
    for (j,t),bound in sorted(flags.bounds(m,n,a,b,u,ur).items()):
        row=[0]*23
        row[14+j],row[17+j],row[20+j]=bound,-t,-1
        rows.append(row)
        rhs.append(0)
    return rows,rhs


def clipped_assemble(flags,old,m,n,a,b,w,v,u,ur,target,eta,*,variable_density=False):
    import r31_weighted_line as line
    from r31_line_clipping import append_rows

    rows,rhs=assemble(flags,old,m,n,a,b,w,v,u,ur,target,eta)
    bounds=dict(flags.bounds(m,n,a,b,u,ur))
    budget=max(F(0),(a-eta*ur)/D)
    fee=eta*F(ur,D)
    gap=min(fee,F(b,D)-budget)
    regular=line.correct(old.bounds(m,n,a,b,u,ur),gap/2,'ordinary',fee,gap)
    for key,value in regular.items():
        bounds[key]=max(value,bounds.get(key,value))
    append_rows(rows,rhs,bounds,m,n,a,b,w,v,u,ur,target,eta,variable_density=variable_density)
    return rows,rhs


def compact_assemble(flags,old,m,n,a,b,w,v,u,ur,target,eta,*,variable_density=False):
    import r31_weighted_line as line
    from r31_line_clipping import append_rows

    assert flags.old is old and eta==ETA
    budget=max(F(0),(a-eta*ur)/D)
    k=1-eta
    rows,rhs=line.global_rows(m,n,w,v,old.source.old.fano(m,n),target,budget,k)
    for j in (1,2):
        row=[0]*23
        row[14+j]=2*budget-k*F(ur,D)
        row[17+j],row[20+j]=-k*(2 if j==1 else 1),-1
        rows.append(row);rhs.append(0)
    row=[0]*23
    row[16],row[19]=F(u,D),-1
    rows.append(row);rhs.append(0)
    bounds=flags.bounds(m,n,a,b,u,ur)
    for (j,t),bx in sorted(bounds.items()):
        row=[0]*23;row[14+j],row[17+j],row[20+j]=bx,-t,-1
        rows.append(row);rhs.append(0)
    append_rows(rows,rhs,bounds,m,n,a,b,w,v,u,ur,target,eta,compact=True,variable_density=variable_density)
    return rows,rhs


def verify_tile(flags,l,r,p,q,target,node):
    """Verify a mixed light/full, symbolic/boxed density weighted tile."""
    from math import ceil
    import r31_weighted_line as line
    import r31_line_density as density
    import r27_dense_sparse_transfer as transfer
    old=flags.old
    m,n=floor(F(l*D,10000)),ceil(F(r*D,10000))
    w,v=floor(p*marked.W/2),ceil(q*marked.W/2)
    assert 0<l<r<=10000 and F(1,2)<=p<q<=1 and target>=F(5,8)
    top=line.maximum_deficit(m,n,v,target)
    if top<0:
        assert node==['Amax']
        return 1
    def visit(a,b,branch):
        if branch[0]=='a':
            assert len(branch)==3 and b-a>=2
            mid=(a+b)//2
            return visit(a,mid,branch[1])+visit(mid,b,branch[2])
        def check(u,ur,data):
            if data[0]=='u':
                assert len(data)==3 and ur-u>=2
                mid=(u+ur)//2
                return check(u,mid,data[1])+check(mid,ur,data[2])
            mode,cert=data
            assert mode in ('light','clip','density','denseclip')
            priced=mode in ('density','denseclip')
            bank=compact_assemble if mode in ('light','density') else clipped_assemble
            rows,rhs=bank(flags,old,m,n,a,b,w,v,u,ur,target,ETA,variable_density=priced)
            if priced:
                density.append_rows(rows,rhs,m,w,v)
                assert density.proves(rows,rhs,cert,m,n,w,v,target)
            else:
                assert transfer.proves(rows,rhs,cert,m,n,v,target)
            return 1
        return check(0,b,branch)
    return visit(0,top,node)


def verify_center():
    """Replay the complete central comparison from the physical catalogue."""
    from functools import partial
    import r29_maximum_line_hyperplanes as base
    import r31_weighted_line as line

    store=Path(__file__).with_name('r31_weighted_hinge_center.json.gz')
    with gzip.open(store,'rt') as file:
        dossier=json.load(file)
    l,r,p,q=dossier['rect']
    assert (l,r,F(p),F(q))==(7995,8005,F(419,500),F(421,500))
    target=F(dossier['tar'])
    assert F(dossier['eta'])==ETA and target==F(1257,2000)
    old=base.Profiles()
    flags=Profiles(old)
    return line.verify_rectangle(old,l,r,F(p),F(q),target,ETA,dossier['tree'],
                                 make_rows=partial(clipped_assemble,flags))


if __name__=='__main__':
    print('Certified weighted clipped leaves',verify_center(),flush=True)
