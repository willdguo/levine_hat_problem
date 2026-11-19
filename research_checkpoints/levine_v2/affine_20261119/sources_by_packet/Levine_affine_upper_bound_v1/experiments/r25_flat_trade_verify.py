"""Exact four-tilt rank-four certificate for every sparse non-hyperplane case."""
from fractions import Fraction as F
from math import lcm
from pathlib import Path
import json

import numpy as np

import r24_anchor_verify as anchor
import r25_flat_deficit_verify as deficit
from r25_flat_tilt_verify import all_flags


TILTS=(F(1,4),F(1,2),F(3,4),F(1))
LOCAL=Path(__file__).with_name('r25_flat_trade_certificates.json')
MOMENTS=Path(__file__).with_name('r25_flat_trade_moments.json')
SCALE=2**23
DEN=20000
TARGET=F(16,25)


def support(rows,coeff):
    n=len(rows)
    assert sum(abs(int(x)) for x in coeff)*n < 2**62
    return F(int((rows@coeff).max(axis=1).sum()),n)


def local_profiles():
    weights=json.loads(LOCAL.read_text())
    catalogue=json.loads((anchor.ROOT/'r24_flat_certificates.json').read_text())
    group=anchor.linear_group()
    units=np.eye(15,dtype=np.int64)
    profiles={(k,t):[] for k in range(1,5) for t in range(4)}
    marked=duals=0
    seen=set()
    for name,kind in catalogue.items():
        basis=tuple(map(int,name.split(',')))
        if kind in ('no-cover','signed') or not anchor.physical(basis):
            continue
        words=np.bitwise_xor.outer([anchor.lift(s) for s in anchor.span(basis)],anchor.SIMPLEX)
        rows=1-2*((words[:,:,None]>>np.arange(15))&1)
        leader=support(rows,np.ones(15,dtype=np.int64))
        for a,pairs,high in all_flags(basis,group):
            k=len(high)
            if not k:
                continue
            anc=units[a-1]
            constraints=list(units-anc)+[-anc,anc]
            rhs=[]
            for j,(u,v) in enumerate(pairs):
                s=-1 if j in high else 1
                constraints.append(s*(anc+units[u-1]+units[v-1]))
                rhs.append(s*2)
            constraints=np.asarray(constraints)
            positions=[p-1 for j in high for p in pairs[j]]
            for i,t in enumerate(TILTS):
                key='/'.join((name,str(a),','.join(map(str,high)),str(i)))
                marked+=1
                # tH+L is (7-k)+(tk-(7-k)/2)M minus one half of
                # the weighted sum over 14 lifts, before orientation penalties.
                intercept=F(7-k)
                slope=t*k-F(7-k,2)
                c=np.full(15,t.denominator,dtype=np.int64)
                c[positions]=t.numerator
                c[a-1]=0
                lines=[(F(0),F(0)),(t*(intercept-leader/2),t*(F(3*k,2)-3)),
                       (intercept-support(rows,c)/(2*t.denominator),slope)]
                if key in weights:
                    seen.add(key)
                for row in weights.get(key,[]):
                    z=[F(0)]*24
                    for ix,num in row.items():
                        z[int(ix)]=F(num)
                    assert min(z)>=0
                    den=lcm(t.denominator,*(v.denominator for v in z))
                    dual=np.asarray([int(v*den) for v in z],dtype=np.int64)
                    assert den+sum(abs(int(x)) for x in dual)<2**50
                    cf=c*(den//t.denominator)-dual@constraints
                    maximum=support(rows,cf)/den+sum(x*y for x,y in zip(z[17:],rhs))
                    lines.append((intercept-maximum/2,slope-(z[16]-z[15])/2))
                    duals+=1
                profiles[k,i].append(lines)
    assert marked==11404 and duals==10327 and seen==set(weights)
    # Signed exceptions have omitted signed total <=14(9/16), hence the
    # noncandidate raw bound 48/5-M can also be used for them throughout.
    assert 14*F(9,16)+F(47,50)<F(48,5)
    result={}
    for (k,i),flags in profiles.items():
        t=TILTS[i]
        flags.append([(F(0),F(0)),(t*(F(7-k)-F(24,5)),t*(F(3*k,2)-3))])
        n=max(len(bounds) for bounds in flags)
        arr=np.full((len(flags),n,2),[-999*SCALE,0],dtype=np.int64)
        for j,bounds in enumerate(flags):
            # M>=0, so rounding both coefficients down preserves the lower bound.
            arr[j,:len(bounds)]=[(x*SCALE//1,y*SCALE//1) for x,y in bounds]
        assert int(np.abs(arr).max())*DEN*2<2**62
        result[k,i]=arr
    return result,marked,duals


def interval_bounds(data,a,b):
    out={}
    for (k,i),arr in data.items():
        lines=DEN*arr[...,0]+np.minimum(a*arr[...,1],b*arr[...,1])
        # Lower bound for both endpoints, then optimize inside each flag,
        # then take the worst possible physical flag.
        out[k,i]=F(int(lines.max(axis=1).min()),DEN*SCALE)
    return out


def verify():
    data,marked,duals=local_profiles()
    certificates=json.loads(MOMENTS.read_text())
    counted=0
    for a in range(14720,18800,10):
        b=a+10
        m,mm=F(a,DEN),F(b,DEN)
        d=1-m/2
        caps=interval_bounds(data,a,b)
        def check(lo,hi,section,depth):
            nonlocal counted
            if d+hi*(m-d)<=TARGET:
                return
            key='/'.join(map(str,(a,b,lo,hi,section)))
            if key not in certificates:
                assert depth<17,key
                middle=(lo+hi)/2
                check(lo,middle,section,depth+1)
                check(middle,hi,section,depth+1)
                return
            # Only nonnegativity is needed for the legacy unweighted rows:
            # every nontrivial lower bound comes from the 16 new local profiles.
            s0=[d,2,2,2,2]
            s1=[1-mm/2,2,2,2,2]
            clebsch=(0,1,1,2)[section]
            rows,rhs=deficit.lp(m,mm,s0,s1,lo,hi,clebsch)
            if section>=2:
                # Full fibres have density >1/2 already at w>9/32.
                rows.append([0]*5+[-1]*4+[0]*5)
                rhs.append(-7*(16*lo-4)*max(7*m-5,0)/32)
            for (k,i),bound in caps.items():
                row=[0]*14
                row[k]=bound;row[4+k]=-TILTS[i];row[9+k]=-1
                rows.append(row);rhs.append(0)
            assert deficit.proves(m,hi,rows,rhs,certificates[key],TARGET),key
            counted+=1
        knots=(F(0),F(1,4),F(9,32),F(19,64),F(5,16))
        for j,(lo,hi) in enumerate(zip(knots,knots[1:])):
            check(lo,hi,j,0)
    assert counted==len(certificates)
    print('Sparse S <= 16/25 for .736 <= M <= .94:',
          marked,'local profiles,',duals,'exact local duals, 408 M intervals,',
          counted,'exact moment duals.')


if __name__=='__main__':
    verify()
