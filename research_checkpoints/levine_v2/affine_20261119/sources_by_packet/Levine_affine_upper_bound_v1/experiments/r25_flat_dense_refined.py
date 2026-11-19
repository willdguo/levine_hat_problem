"""Pointwise reuse of the four weighted dense certificates with affine tilts."""
from fractions import Fraction as F
from math import lcm
import json

import numpy as np

import r25_dense_verify as dense
import r25_dense_moments as moments
from r24_anchor_verify import flags
from r24_flat_verify import ROOT, SIMPLEX, lift, physical, span


def tilt_lines():
    group = dense.linear_group()
    catalogue = json.loads((ROOT/'r24_flat_certificates.json').read_text())
    duals = json.loads(dense.CERTIFICATE.read_text())
    units = np.eye(15,dtype=np.int64)
    for name, kind in catalogue.items():
        basis = tuple(map(int,name.split(',')))
        if kind in ('no-cover','signed') or not physical(basis):
            continue
        words = np.bitwise_xor.outer([lift(s) for s in span(basis)], SIMPLEX)
        rows = 1-2*((words[:,:,None] >> np.arange(15)) & 1)
        n = len(rows)
        leader = F(int(rows.sum(axis=2).max(axis=1).sum()),n)
        for a,pairs,high in flags(basis,group):
            anc = units[a-1]
            constraints = list(units-anc) + [-anc,anc]
            rhs = []
            for j,(b,c) in enumerate(pairs):
                sign = -1 if j in high else 1
                constraints.append(sign*(anc+units[b-1]+units[c-1]))
                rhs.append(2*sign)
            constraints = np.array(constraints)
            for h in range(1,16):
                if (h&a).bit_count()%2 or any((h & pairs[j][0]).bit_count()%2==0 for j in high):
                    continue
                lines = [set() for _ in range(3)]
                for regime,(_,__,t,___) in enumerate(dense.REGIMES):
                    out = lines[int(8*t)]
                    out.add((((3-6*t)*leader+6+60*t)/48,F(-1,8)))
                    key = '/'.join((name,str(a),str(h),','.join(map(str,high)),str(regime)))
                    if key not in duals:
                        continue
                    z = [F(0)]*24
                    for j,w in duals[key].items():
                        z[int(j)] = F(w)
                    assert min(z) >= 0
                    obj = [F(3-6*t if (h&i).bit_count()%2 else 4) for i in range(1,16)]
                    obj[a-1] = 12*t
                    den = lcm(*(q.denominator for q in obj+z))
                    dual = np.array([int(q*den) for q in z],dtype=np.int64)
                    assert sum(abs(int(v)) for v in dual) < 2**50
                    coeff = np.array([int(q*den) for q in obj],dtype=np.int64)-dual@constraints
                    assert sum(abs(int(v)) for v in coeff)*n < 2**62
                    maximum = F(int((rows@coeff).max(axis=1).sum()),n*den)
                    intercept = maximum+sum(w*r for w,r in zip(z[17:],rhs))+24*t
                    out.add((intercept/48,(z[16]-z[15])/48))
                yield len(high),lines


def build():
    flags_with_lines = list(tilt_lines())
    assert len(flags_with_lines)==2856
    den = lcm(*(x.denominator for _,flag in flags_with_lines for lines in flag
                for line in lines for x in line))
    # Each line has form (a+bM)/den. Dummy rows bound the score by 2.
    assert den == 10644480
    coeff = np.zeros((len(flags_with_lines),3,5,2),dtype=np.int64)
    coeff[:,:,:,0] = 2*den
    sizes = np.empty(len(flags_with_lines),dtype=np.int64)
    for i,(sizes[i],flag) in enumerate(flags_with_lines):
        for j,lines in enumerate(flag):
            assert len(lines)<=5
            for k,line in enumerate(lines):
                coeff[i,j,k] = [int(x*den) for x in line]
    return den,coeff,sizes


def moment_cap(scores, density, pieces=32):
    slope = sum(s*z for s,z in zip(scores,moments.DIRECTION))
    const = [sum(s*p[i] for s,p in zip(scores,moments.BASE)) for i in range(5)]
    envelopes = [[v-slope*p/z for v,p in zip(const,poly)] for poly,z in
                 zip(moments.BASE,moments.DIRECTION) if z*slope<=0]
    bounds = ((0,0,0,0,1),) if slope<=0 else ((0,0,0,1,0),(0,1,-3,3,0))
    for poly in bounds:
        envelopes.append([v+slope*p for v,p in zip(const,poly)])
    grid = [density+(1-density)*i/pieces for i in range(pieces+1)]
    return max(min(moments.bernstein(p,a,b) for p in envelopes) for a,b in zip(grid,grid[1:]))


def trivial(m,t,k):
    d = 1-m/2
    return (1-t)*d+t*(F(1,2)+m/4)+(F(1,2)-t)*k*(m-d)/4


def range_cap(data,lo,hi,t):
    den,coeff,sizes = data
    scale = 1000
    assert lo.denominator==hi.denominator==1
    assert max(abs(int(coeff.min())),abs(int(coeff.max())))*4000 < 2**61
    # Each selector gives a uniform bound on the interval by the larger of
    # its two endpoint values. Keep the strongest for each flag and pure tilt.
    vmax = np.maximum(scale*coeff[...,0]+lo*coeff[...,1],
                      scale*coeff[...,0]+hi*coeff[...,1]).min(axis=2)
    j = min(1,int(8*t))
    fraction = 8*t-j
    w,div = fraction.numerator,fraction.denominator
    assert int(np.abs(vmax).max())*div < 2**61
    blended = (div-w)*vmax[:,j]+w*vmax[:,j+1]
    left,right = F(lo,scale),F(hi,scale)
    caps = []
    # Omitted noncandidate bases have raw leader <=48/5. Signed exceptions
    # have off-anchor total <=14*(9/16), giving the same bound via this leader.
    raw = ((3-6*t)*F(48,5)+6+60*t-6*left)/48
    assert 14*F(9,16)+right <= F(48,5)
    for k in range(2,5):
        cap = F(int(blended[sizes==k].max()),scale*den*div)
        caps.append(min(max(raw,cap),max(trivial(x,t,k) for x in (left,right))))
    return max(moment_cap([trivial(m,t,0),trivial(m,t,1),*caps],F(1,2)) for m in (left,right))


if __name__=='__main__':
    data = build()
    best = F(0)
    for lo in range(708,816):
        # The tilt is constant within each interval. On each constituent flag
        # a tilt between j/8 and (j+1)/8 gives precisely their affine mixture.
        t = (F(0) if lo<744 else F(1,16) if lo<749 else F(7,64) if lo<754 else
             F(5,32) if lo<765 else F(3,16) if lo<783 else F(7,32) if lo<795 else F(1,4))
        cap = range_cap(data,lo,lo+1,t)
        assert cap <= F(81,125), (lo,t,cap,float(cap))
        best=max(best,cap)
    print('Dense unrounded score <=81/125 on [0.708,0.816], p >= 1/2; largest rational upper',best)
