"""Rational interval verification of the unrestricted affine comparison."""
from fractions import Fraction as F

import numpy as np

import r25_dense_deficit_verify as averaged
import r25_dense_signed_moments as dense
import r25_flat_trade_verify as trade
from r25_inverse_dense_four import REGIMES as middle
from r25_signed_dense_upper import BOUND, REGIMES as upper


SCALE = dense.SCALE
REGIMES = tuple(middle)+tuple((*row, BOUND) for row in upper)


def setup():
    raw = averaged.base.build()
    marked = trade.local_profiles()[0]
    return raw, sharpen_trade(marked)


def sharpen_trade(marked):
    # The last flag is the catalogue complement. Its raw parity sum is <=19/2.
    assert 14*F(9,16)+1 < F(19,2)
    for (k,i),flags in marked.items():
        flags[-1,1,0] = int(trade.TILTS[i]*(F(7-k)-F(19,4))*trade.SCALE)
    return marked


def build_local(raw, marked, left, right):
    den,coeff,sizes = raw
    m,n = F(left,SCALE),F(right,SCALE)
    local = dense.local_caps(raw,left,right,REGIMES)
    assert max(abs(int(coeff.max())),abs(int(coeff.min())))*4*SCALE < 2**61
    pure = np.maximum(SCALE*coeff[...,0]+left*coeff[...,1],
                      SCALE*coeff[...,0]+right*coeff[...,1]).min(axis=2)
    for t in averaged.TILTS:
        j = min(1,int(8*t))
        part = 8*t-j
        assert int(np.abs(pure).max())*part.denominator < 2**61
        blend = (part.denominator-part.numerator)*pure[:,j]+part.numerator*pure[:,j+1]
        omitted = ((3-6*t)*F(19,2)+6+60*t-6*m)/48
        for k in (2,3,4):
            cap = F(int(blend[sizes==k].max()),SCALE*int(den)*part.denominator)
            local[t,k] = min(local[t,k],max(omitted,cap))
    assert trade.DEN % SCALE == 0
    step = trade.DEN//SCALE
    deficits = trade.interval_bounds(marked,left*step,right*step)
    return local,deficits


def system(m,n,p,q,local,deficits,passive):
    tilts = sorted({F(0)}|{t for t,k in local if k==4})
    rows,rhs = averaged.lp(m,n,p,q,local,direct_tilts=tilts)
    # For fixed x the assigned Y edge crosses with probability 1/2.
    # With alpha=P(A crosses) and c=P(both cross), q=4c-2alpha
    # and n_x<=c. Thus every signed score is at least -4.
    d = 1-m/2
    for k in range(5):
        for j,cap in ((5+k,3*(d+4)),(10+k,(4-k)*(d+4)),(15+k,k*(n+4))):
            row = [0]*averaged.N
            row[j],row[k] = 1,-cap
            rows.append(row)
            rhs.append(0)
    for (k,i),bound in deficits.items():
        row = [0]*averaged.N
        row[k] = bound
        row[5+k] = row[10+k] = -1
        row[15+k] = -trade.TILTS[i]
        rows.append(row)
        rhs.append(0)
    for lam,cap in passive:
        row = [0]*averaged.N
        row[20] = 1
        row[10:15] = [-lam/2]*5
        rows.append(row)
        rhs.append(cap)
    return rows,rhs
