"""Joint ordinary-high and superhigh counts for the dense conditional sampler.

The kernel pair is fixed before the exterior base is sampled. Every such
kernel sees the same superhigh density. Up to three unrestricted exterior
points are independent, giving the mixed factorial-moment rows below.
"""
from collections import defaultdict
from fractions import Fraction as F
from math import comb

import numpy as np

from r26_conditional_verify import lower_integer, upper_integer
from r26_dense_four_central import CRITICAL_TILTS
from r26_lower_declare import SIGNED_TWO_TYPES, SIGNED_K2
from r26_wide_critical import ordinary_cap
from r27_superhigh_extra import MAX_MASS
from r27_superhigh_supports import caps

SHAPES = tuple((k,j) for k in range(1,5) for j in range(1,k+1))
TILTS = (F(0), F(2,15), F(1,6), F(1,4))


def threshold(level, n, p, target):
    """Return a fixed upper cutoff over the entire rectangle and its mass cap."""
    eta = target-F(5,8)
    assert eta >= 0
    first = max(F(1,3)+n/2, F(3,4)-4*eta)
    if level == 40:
        return first, F(3,8)
    assert level == 41 and p >= F(5,8)
    return max(first, F(1,2)+n/3-8*eta/3, -F(1,6)+7*n/6-16*eta/3), F(5,16)


def moment_rows(p, q, lower, upper):
    laws = []

    def add(fn, cap=F(0)):
        laws.append(([fn(k,j) for k,j in SHAPES], cap))

    for sign, density in ((1,q),(-1,p)):
        add(lambda k,j: sign*j*(k-1-3*density))
        add(lambda k,j: sign*comb(j,2)*(k-2-2*density))
    for sign, density in ((1,q*q),(-1,p*p)):
        add(lambda k,j: sign*j*((k-1)*(k-2)-6*density))
    add(lambda k,j: comb(j,2)-F(3,2)*(lower+upper)*j, -6*lower*upper)
    add(lambda k,j: comb(j,3)-F(2,3)*upper*comb(j,2))
    add(lambda k,j: F(2,3)*lower*comb(j,2)-comb(j,3))
    for a in [lower+(upper-lower)*F(i,4) for i in range(5)]:
        add(lambda k,j: 3*a*j-comb(j,2), 6*a*a)
        add(lambda k,j: 4*a*comb(j,2)/3-a*a*j-comb(j,3))
    return laws


def augment(system, intervals, m, n, p, q, cut, upper, lower=F(0), offset=0, *, extended=False):
    limit = F(19,20) if extended else F(8786,10000)
    assert F(3,4) <= m <= n <= limit
    assert 0 <= lower <= upper <= F(1,2) and cut >= F(1,2)+n/4
    # If a cutoff is above the available scores, lowering it to m would
    # invalidate the cap. Keeping the true cutoff in the raw bound is safe.
    g,b,blocks,tags,(cross,limits),aux = system
    laws = moment_rows(p,q,lower,upper)
    u0,u1 = F(1,2)+m/4,F(1,2)+n/4
    ordinary = ordinary_cap(m,n)
    updated, coupling = [], []
    for block,prior,iv,types in zip(blocks,cross,intervals,intervals.types):
        width = block.shape[1]
        cols = {key:width+i for i,key in enumerate(SHAPES)}
        lo,hi = iv[:2]
        structures = {2:width-offset-5,3:width-offset-4,4:20}
        rows = []

        def add(terms):
            row = np.zeros(width+11,dtype=np.int64)
            total = defaultdict(F)
            for i,x in terms:
                total[i] += x
            for i,x in total.items():
                row[i] = lower_integer(x)
            rows.append(row)

        counts = [(cols[k,j],j) for k,j in SHAPES]
        add(counts+[(k,-4*upper) for k in range(5)])
        if lower:
            add([(i,-x) for i,x in counts]+[(k,4*lower) for k in range(5)])
        for k in range(1,5):
            add([(cols[k,j],1) for j in range(1,k+1)]+[(k,-1)])
        add([(width+10,1),(cols[3,3],-1)] if 3855 in types else [(width+10,1)])

        for k in range(1,5):
            for tilt in TILTS:
                rate = F(1,2)-tilt
                elementary = [
                    hi/2+max(rate*(F(4-k,4)*(1-x/2)+F(k-j,4)*cut+F(j,4)*x)
                             +tilt*(F(1,2)+x/4) for x in (m,n))
                    for j in range(k+1)]
                load = min((1-x/2)/2+rate*(1-x/2+F(k,4)*(3*x/2-1))+
                           tilt*(F(1,2)+x/4) for x in (m,n))
                active = k >= 2 and lo+u0 > 2*ordinary
                for price in ((F(1,4),F(1,2)) if active else (F(0),)):
                    normal = ordinary
                    if k == 2 and SIGNED_TWO_TYPES.intersection(types):
                        normal = max(normal,SIGNED_K2)
                    has_extra = active and k == 3 and 3855 in types
                    if has_extra:
                        normal = max(normal,F(3,4)-m/8-price/16)
                    normal = (1-2*tilt)*normal+tilt*(hi+u1)
                    fallback = min(
                        ((1-2*tilt)/(1-2*z))*(a+max(s*m,s*n))+
                        (1-(1-2*tilt)/(1-2*z))*((hi+u1) if tilt >= z else (lo+u0))/2
                        for z,a,s in CRITICAL_TILTS)
                    if active:
                        marked,exception = caps(m,n,cut,lo,hi,tilt,price,k,tuple(sorted(types)))
                        marked = [min(fallback,v) for v in marked]
                        fees = (F(0),F(1,256),F(1,128),max(F(0),fallback-normal))
                    else:
                        fees = (F(0),)
                    ordinary_tilt = (1-2*tilt)*ordinary+tilt*(hi+u1)
                    for fee in fees:
                        extra_fees = (F(0),)
                        if has_extra:
                            extra_fees += (max(F(0),min(exception[3],normal)-ordinary_tilt),)
                        for extra_fee in extra_fees:
                            bounds = elementary
                            if active:
                                plain = [normal]*(k+1)
                                if has_extra:
                                    plain = [max(ordinary_tilt,min(normal,val)-
                                                 (extra_fee if j == 3 else 0))
                                             for j,val in enumerate(exception)]
                                bounds = [max(min(raw,npay),min(raw,spay)-fee)
                                          for raw,npay,spay in zip(elementary,plain,marked)]
                            terms = [(k,load-bounds[0]),(5+k,-F(1,6)),
                                     (10+k,-rate*(F(1,4)+price)),(15+k,-rate/4)]
                            terms.extend((cols[k,j],bounds[0]-bounds[j]) for j in range(1,k+1))
                            if fee:
                                terms.append((structures[k],-fee))
                            if extra_fee:
                                terms.append((width+10,-extra_fee))
                            add(terms)
        updated.append(np.vstack((np.pad(block,((0,0),(0,11))),*rows)))
        shared = np.zeros((len(laws)+1,width+11),dtype=np.int64)
        shared[:-1,width:width+10] = [[lower_integer(x) for x in row] for row,_ in laws]
        shared[-1,width+10] = lower_integer(1)
        coupling.append(np.vstack((np.pad(prior,((0,0),(0,11))),shared)))

    rainbow = min(MAX_MASS,4*upper**3)
    rhs = np.r_[limits,[upper_integer(v) for _,v in laws],upper_integer(rainbow)]
    return g,b,updated,tags,(coupling,rhs),aux+11
