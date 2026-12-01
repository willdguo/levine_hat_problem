"""Orientation-normalized support pricing for the original type-17 marked-line duals.

The source constraints/price ordering below are copied verbatim from Git
51b697fce5d26401c8dc0ab347434a75cc94a484, r27_sparse_marked_line.local_planes.
Only the residual support evaluation and its line-dependent coefficients change.
"""
from fractions import Fraction as F
from itertools import combinations,product
from unittest.mock import patch
import numpy as np

def local_planes(chart,tilt,witnesses,*,kernel_pairs=(),kernel_price=F(1),
                 raw_objective=None, constant_shift=F(0), coefficient_shift=F(0),
                 word_objective=None, low_price=F(1)):
    from r27_sparse_marked_line import anchor, UNIT, ZDEN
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
        # The old constraints are unchanged. Add support planes for a normalized
        # orientation and the two exactly shared signed line deficits.
        c,m,aa,ul,ur=(F(int(v),2*ZDEN) for v in z@np.asarray(params))
        left,right,ker=inside
        arrs=[signs[:,:,x-1]+signs[:,:,y-1] for x,y in pairs]
        for halves in (0,1,2):
            reduced=2*rest.copy()
            for k in inside:reduced[k]=(2-halves)*rest[k]
            neg=[k for k in range(7) if reduced[k]<0]
            base=4*payoff.copy()
            for k in range(7):
                if reduced[k]>0:base+=int(reduced[k])*arrs[k]
            bound=4*int(np.abs(payoff).max())+2*sum(abs(int(v)) for v in reduced)
            assert bound*len(cuts)<2**62
            candidate=[]
            if len(neg)<=3:
                masks=[tuple(k for k,use in zip(neg,bits) if use) for bits in product((False,True),repeat=len(neg))]
            else:
                masks=[(),tuple(neg),tuple(k for k in neg if k in high),tuple(k for k in neg if k not in high)]
            for subset in set(masks):
                values=base.copy()
                for k in subset:values+=int(reduced[k])*arrs[k]
                candidate.append(int(values.max(1).sum()))
            sup=F(min(candidate),4*len(cuts)*ZDEN)+F(sum(-int(reduced[k]) for k in neg),ZDEN)
            a1,a2,a3=[F(halves*int(rest[k]),2*ZDEN) for k in (left,right,ker)]
            plane=(low_weight-sup-c+constant_shift-a3,
                   F(j*tilt,2)-F(low_weight,2)-m+coefficient_shift-a1-a2+a3/2,
                   -aa+a3,-(ul+ur)-a3+min(a1,a2))
            out.append([int(v*UNIT//1) for v in plane])
    return out


def profiles():
    import r27_sparse_marked_line as marked
    import r29_flat_fixed_difference as fixed
    with patch.object(marked,'local_planes',local_planes):
        return fixed.Profiles(source=marked.Profiles())
