"""Exclude a minimum-kernel line that fails the genuine physical triangle test."""
from fractions import Fraction as F
from math import ceil, floor

import r31_scalar_line as scalar
import r31_weighted_line as weighted
from r27_dense_sparse_transfer import D


def charged_prices(flags, m, n, a, b, u, v, eta):
    fee = F(eta*v, D)
    budget = max(F(0), F(a-eta*v, D))
    gap = min(fee, F(b, D)-budget)
    old = flags.old
    charged = weighted.correct(old.global_excess().bounds(m,n,a,b,u,v),
                               gap/2, 'excess', fee, gap)
    fixed = weighted.correct(old.fixed_difference().bounds(m,n,a,b,u,v),
                             gap/2, 'difference', fee, gap)
    for (j,g,t), value in fixed.items():
        charged[j,g,t,F(0)] = value
    for g,t,c in sorted({key[1:] for key in charged}):
        yield g,t,c,tuple(charged[j,g,t,c] for j in range(3))


def scalar_mask(flags, m, n, a, b, u, v, target, request, eta, tangents):
    """Use affine lower bounds on the surplus of high deficits over (p-1/2)T."""
    if not request:
        return 0
    ml, mr = F(m,D), F(n,D)
    gap = 3*ml/2-1
    budget = F(3,2)-ml/4-2*target
    ordinary = scalar.ordinary_prices(flags,m,n,a,b,u,v,eta)
    prices = [(F(1), t, F(0), tuple(ordinary[j,t] for j in range(3)))
              for t in sorted({key[1] for key in ordinary})]
    prices.extend(charged_prices(flags,m,n,a,b,u,v,eta))
    result = 0
    for g,t,c,(z0,z1,z2) in prices:
        if t>1:
            continue
        assert 0<=t<=1<=g and c>=0
        toll = 4*c*(3*mr/2-1+max(F(0),F(3,4)-ml))+2*(g-1)*budget
        for intercept,slope in tangents:
            left,right = 128,256
            for M in (ml,mr):
                offset = 4*(1-M/2-target)+(1-t)*gap+toll-2*(g-t)*intercept
                gradient = 2*(3*M/2-1)-2*(1-t)*gap-2*(g-t)*slope
                for base,rate in ((z0,z2-z0),(2*z1-z2,2*(z2-z1))):
                    value,derivative = offset-base,gradient-rate
                    if derivative>0:
                        right = min(right,floor(-256*value/derivative))
                    elif derivative<0:
                        left = max(left,ceil(-256*value/derivative))
                    elif value>0:
                        right = 0
                if left>=right:
                    break
            if left<right:
                result |= request & scalar.bits(left,right)
            if result==request:
                return result
    return result


def failure_mask(flags, m, n, a, b, u, v, target, request, eta=scalar.ETA):
    """Return density cells excluded under A_min >= M-1/2 at the other selector."""
    # With x=p-1/2, Z is at least coefficient*x/(1-x).
    coefficient = max(F(0), 2*target-1-F(n,4*D))
    tangents = []
    for knot in (F(1,2),F(3,4),F(9,10),F(1)):
        x = knot-F(1,2)
        slope = coefficient/(1-x)**2
        tangents.append((coefficient*x/(1-x)-slope*knot, slope))
    return scalar_mask(flags,m,n,a,b,u,v,target,request,eta,tangents)


def centered_failure_mask(flags, m, n, a, b, u, v, target, request, eta=scalar.ETA):
    """Use a weighted-line lower bound on the kernel deficits of singleton samples."""
    if not request:
        return 0
    ml, mr = F(m, D), F(n, D)
    gamma = min(1-mr, max(F(0), F(a-eta*v, D), F((1-eta)*u, D)))
    delta = (1-mr)/2
    budget = F(3, 2)-ml/4-2*target
    coefficient = max(F(0), 2*target-1-mr/4)
    tangents = []
    for knot in (F(1, 2), F(3, 4), F(9, 10), F(1)):
        x = knot-F(1, 2)
        slope = coefficient/(1-x)**2
        tangents.append((coefficient*x/(1-x)-slope*knot, slope))
    # Z is at least (2p-1)[p*delta+(1-p)*gamma-budget].
    # Use global tangents for a convex quadratic and a chord for a concave one.
    if delta >= gamma:
        for knot in (F(1, 2), F(3, 4), F(1)):
            left = knot*delta+(1-knot)*gamma-budget
            slope = 2*left+(2*knot-1)*(delta-gamma)
            tangents.append(((2*knot-1)*left-knot*slope, slope))
    else:
        low = F((request & -request).bit_length()-1, scalar.DEN)
        high = F(request.bit_length(), scalar.DEN)

        def floor_at(p):
            return (2*p-1)*(p*delta+(1-p)*gamma-budget)

        slope = (floor_at(high)-floor_at(low))/(high-low)
        tangents.append((floor_at(low)-low*slope, slope))
    return scalar_mask(flags, m, n, a, b, u, v, target, request, eta, tangents)


def verify(flags=None):
    if flags is None:
        flags = scalar.source_profiles()
    target = F(1257,2000)
    rows = []
    for m in range(7750,8400,25):
        n = m+25
        bits,_ = scalar.verify_grid(flags,m,n,160,248,target,15,mask_fn=failure_mask)
        assert bits==scalar.bits(160,248),(m,n,hex(bits))
        # Densities from 248/256 through one already force the triangle directly.
        assert (1-F(248,256))*(1-F(m,10000))<=4*target-F(5,2)
        rows.append((m,n,F(5,8),F(1)))
    return rows


if __name__=='__main__':
    print('Verified the minimum-line triangle reduction on',len(verify()),'coefficient slabs.')
