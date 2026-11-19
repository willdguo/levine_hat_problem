"""Eliminate the fixed-line counts analytically from the clipped two-high comparison."""
from fractions import Fraction as F
from math import ceil,floor

from r27_dense_sparse_transfer import D,W
from r31_weighted_flags import ETA
from r31_weighted_line import maximum_deficit

DEN=256


def bits(i,j):
    return (1<<j)-(1<<i)


def ordinary_prices(flags,m,n,a,b,u,ur,eta=ETA):
    import r31_weighted_line as line
    direct=flags.bounds(m,n,a,b,u,ur) if eta==ETA else {}
    old=flags.old.bounds(m,n,a,b,u,ur)
    fee=eta*F(ur,D)
    budget=max(F(0),(a-eta*ur)/D)
    gap=min(fee,F(b,D)-budget)
    regular=line.correct(old,gap/2,'ordinary',fee,gap)
    for key,v in direct.items():regular[key]=max(v,regular.get(key,v))
    k=1-eta;cross=2*F(a,D)-(1+eta)*F(ur,D)
    values={}
    for j in range(3):
        hs=F(u,D) if j==2 else 0
        pairs={F(0):F(0)}
        for (jj,t),v in regular.items():
            if jj==j:pairs[t]=max(pairs.get(t,0),v)
        if j:
            v=(2 if j==1 else 1)*k
            pairs[v]=max(pairs.get(v,0),cross)
        if j==2:
            for (jj,t),bx in old.items():
                if jj!=2:continue
                r=t*eta/k
                tt=(t+r*k)/(1+r)
                bound=(bx+r*cross)/(1+r)
                pairs[tt]=max(pairs.get(tt,0),bound)
        # Lower bound r*H+L using the convex hull of the existing
        # comparisons after subtracting the pointwise high minimum.
        relevant=[(t,bx-t*hs)for t,bx in pairs.items()]
        hull=[]
        for t,intercept in sorted(relevant):
            if hull and intercept<=hull[-1][1]:continue
            while len(hull)>=2:
                x0,y0=hull[-2];x1,y1=hull[-1]
                if (y1-y0)*(t-x1)>(intercept-y1)*(x1-x0):break
                hull.pop()
            hull.append((t,intercept))
        for t in (F(1,4),F(3,8),F(1,2),F(5,8),F(3,4),F(7,8),F(1)):
            v=hull[-1][1]
            for (x0,y0),(x1,y1) in zip(hull,hull[1:]):
                if x0<=t<=x1:
                    v=((x1-t)*y0+(t-x0)*y1)/(x1-x0)
                    break
            values[j,t]=t*hs+v
    return values


def price_intervals(values,m,n,a,u,ur,target,eta=ETA):
    """Return the price, the three conditional costs and its clipping level."""
    lo,hi=F(m,D),F(n,D)
    k=1-eta
    cross=2*F(a,D)-(1+eta)*F(ur,D)
    U=F(u,D)
    limit=min((3*lo/2-1)/2,F(1,4)-hi/8,lo**2-F(1,2))
    candidates={F(0),limit,U/2}
    candidates.update(F(j,100) for j in range(1,11))
    epsilons=sorted(e for e in candidates if F(0)<=e<=limit)
    z0=max(v for (j,t),v in values.items() if j==0)
    for t in (F(1,4),F(3,8),F(1,2),F(5,8),F(3,4),F(7,8),F(1)):
        lam=1-t
        def at(j):
            if (j,t) in values:return values[j,t]
            if t<F(3,8):return (8*t/3)*values[j,F(3,8)]
            assert t==F(5,8)
            return (values[j,F(1,2)]+values[j,F(3,4)])/2
        one,two=at(1),at(2)
        for ep in epsilons:
            if not ep:
                b1,b2=one,two
            else:
                b1=min(one,cross-max(lam,2*k-t)*ep)
                b2=min(two,cross+t*U-max(lam,2*k)*ep)
                if 2*ep>U:
                    # t+lam=1 and k<=1.
                    both=max(values[2,F(1)]-2*lam*ep,cross+(1-k)*U-2*lam*ep)
                    b2=min(b2,both)
            yield lam,ep,(z0,b1,b2)


def extra_prices(flags,m,n,a,b,u,ur,target,eta=ETA):
    """Existing common kernel and four-lift prices; use the actual selector's repair."""
    import r31_weighted_line as line
    old=flags.old
    budget=max(F(0),(a-eta*ur)/D)
    fee=eta*F(ur,D)
    gap=min(fee,F(b,D)-budget)
    fixed=line.correct(old.fixed_difference().bounds(m,n,a,b,u,ur),gap/2,'difference',fee,gap)
    charged=line.correct(old.global_excess().bounds(m,n,a,b,u,ur),gap/2,'excess',fee,gap)
    for (j,g,t),v in fixed.items():
        charged[j,g,t,F(0)]=v
    lo,hi=F(m,D),F(n,D)
    for g,t,c in sorted({key[1:]for key in charged}):
        assert 0<=t<=1 and g>=1
        toll=4*c*(3*hi/2-1+max(0,F(3,4)-lo))+2*(g-1)*(F(3,2)-lo/4-2*target)
        base=tuple(charged[j,g,t,c]-toll for j in range(3))
        yield 1-t,F(0),base


def density_mask(flags,m,n,a,b,u,ur,target,request,eta=ETA):
    """On each returned grid interval one price certifies its two endpoints."""
    if not request:return 0
    lo,hi=F(m,D),F(n,D)
    prices=ordinary_prices(flags,m,n,a,b,u,ur,eta)
    T=3*lo/2-1
    result=0
    from itertools import chain
    allprices=chain(extra_prices(flags,m,n,a,b,u,ur,target,eta),
                    price_intervals(prices,m,n,a,u,ur,target,eta))
    for lam,ep,(z0,z1,z2) in allprices:
        left,right=128,DEN
        for M in ((lo,hi) if lo!=hi else (lo,)):
            # Four times the objective minus its target.
            offset=4*(1-M/2-target)+lam*T
            slope=2*(3*M/2-1)-2*lam*T
            # For p>=1/2 the lower hull of the count costs is the
            # lesser of the chords (0,2) and (1,2), evaluated at 2p.
            for c,s in ((z0,z2-z0),(2*z1-z2,2*(z2-z1))):
                for inc,rate in ((ep,-ep),(2*(target-F(5,8)),0)):
                    v0=offset-c-2*lam*inc
                    v1=slope-s-2*lam*rate
                    if v1>0:right=min(right,floor(-DEN*v0/v1))
                    elif v1<0:left=max(left,ceil(-DEN*v0/v1))
                    elif v0>0:right=0
                if left>=right:break
            if left>=right:break
        if left<right:
            result |= request & bits(left,right)
            if result==request:return result
    return result


def verify_grid(flags,l,r,low,high,target,depth,*,eta=ETA,mask_fn=None):
    """Grid bits i certify every 2w in [i/256,(i+1)/256]."""
    assert F(0)<=eta<=F(1,2) and F(5,8)<=target<=1 and 0<l<r<=10000 and 128<=low<high<=DEN
    m,n=floor(F(l*D,10000)),ceil(F(r*D,10000))
    if mask_fn is None:
        mask_fn=density_mask
    caps=[maximum_deficit(m,n,ceil(F((i+1)*W,2*DEN)),target) for i in range(low,high)]
    top=max(caps)
    if top<0:return bits(low,high),0
    count=0
    def walk(a,b,u,ur,need,height):
        nonlocal count
        ur=min(ur,b)
        if u>ur:return need
        if not need:return 0
        covered=sum(1<<(low+i) for i,c in enumerate(caps) if a>c) & need
        remaining=need^covered
        if not remaining:return need
        count+=1
        good=mask_fn(flags,m,n,a,b,u,ur,target,remaining,eta)
        covered|=good;remaining^=good
        if not remaining or height==0:return covered
        if b-a>=2 and (b-a>=ur-u or ur-u<2):
            cut=(a+b)//2
            t1=(a,cut,u,ur)
            t2=(cut,b,u,ur)
        elif ur-u>=2:
            cut=(u+ur)//2
            t1=(a,b,u,cut)
            t2=(a,b,cut,ur)
        else:return covered
        yes=walk(*t1,remaining,height-1)
        if yes:covered|=walk(*t2,yes,height-1)
        return covered
    return walk(0,top,0,top,bits(low,high),depth),count


def source_profiles():
    import r29_maximum_line_hyperplanes as base
    import r31_weighted_flags as weighted

    return weighted.Profiles(base.Profiles())


def verify_archive(flags=None,path=None,target=F(1257,2000)):
    """Return only density intervals accepted by the complete rational replay."""
    import gzip
    import json
    from pathlib import Path

    if flags is None:flags=source_profiles()
    if path is None:
        path=Path(__file__).with_suffix('.json.gz')
        assert target==F(1257,2000)
    with gzip.open(path,'rt') as file:
        records=json.load(file)
    valid=[]
    for row in records:
        l,r=row['M']
        i,j=row['p']
        claimed=int(row['coverage'],16)
        got,_=verify_grid(flags,l,r,i,j,target,row['depth'])
        assert claimed>=0 and claimed&got==claimed
        valid.extend((l,r,F(k,DEN),F(k+1,DEN)) for k in range(i,j) if claimed>>k&1)
    return valid


if __name__=='__main__':
    import argparse
    parser=argparse.ArgumentParser()
    parser.add_argument('--slab',nargs=5,type=int,metavar=('M-left','M-right','p-left','p-right','depth'))
    parser.add_argument('--target',type=F,default=F(1257,2000))
    options=parser.parse_args()
    if options.slab:
        l,r,i,j,d=options.slab
        got,nodes=verify_grid(source_profiles(),l,r,i,j,options.target,d)
        print('Certified mask',hex(got),'rectangles inspected',nodes)
    else:
        print('Verified scalar density bins',len(verify_archive(target=options.target)))
