"""Exact continuous-domain verification of the separated triangle balance."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from math import isqrt

ZERO = F(0)
ONE = F(1)
ETA_MAX = F(3, 80)
A_VALUES = tuple(range(4, 10))
UNIT = 1 << 24
LN2_UPPER = F(693148, 1000000)
INV_E_LN2_UPPER = F(8, 15)


def ceiling(x):
    return -(-x.numerator // x.denominator)


def round_up(x):
    return F(ceiling(x * UNIT), UNIT)


def threshold(eta):
    return min(ETA_MAX - eta, F(13, 640) - eta/4)


def numerator(eta):
    return F(39, 400) + F(7, 20)*eta - eta*eta


def log_mantissa_upper(z):
    y = (z-1)/(z+1)
    y2 = y*y
    tail = y**11/(11*(1-y2))
    return 2*(sum(y**i/i for i in range(1, 11, 2)) + tail)


@lru_cache(None)
def entropy_cost(u):
    """Upper bound for u(1+ln(1/(4u))), including u=0 by continuity."""
    if not u:
        return ZERO
    z = 1/(4*u)
    k = z.numerator.bit_length() - z.denominator.bit_length()
    if F(1 << k) > z:
        k -= 1
    z /= 1 << k
    assert 1 <= z <= 2
    return round_up(u*(1 + k*LN2_UPPER + log_mantissa_upper(z)))


def root_log_constants():
    assert log_mantissa_upper(F(2)) < LN2_UPPER
    # e > sum_{k=0}^5 1/k! = 163/60 and ln2 > 2(1/3+1/81).
    assert F(163, 60) * F(56, 81) > 1/INV_E_LN2_UPPER
    result = {}
    for a in A_VALUES:
        # ln(1+x) <= x-x^2/2+x^3/3, while the first five positive
        # terms of 2*atanh(1/3) lower-bound ln2.
        x = F(1, 1 << a)
        ln2_lower = 2*sum(F(1, i*3**i) for i in range(1, 11, 2))
        result[a] = round_up((x-x*x/2+x**3/3)/ln2_lower)
    return result


LOG_FACTOR = root_log_constants()


@lru_cache(None)
def power_mantissa_upper(i):
    """Dyadic upper for 2**(i/64), via its defining integer power."""
    if i == 0:
        return ONE
    target = (UNIT**64) << i
    lo, hi = UNIT, 2*UNIT
    while hi-lo > 1:
        mid = (lo+hi)//2
        if mid**64 < target:
            lo = mid
        else:
            hi = mid
    return F(hi, UNIT)


def power_upper(x):
    if x <= -30:
        return F(1, 1 << 30)
    n = ceiling(64*x)
    k, i = divmod(n, 64)
    return F(2)**k * power_mantissa_upper(i)


def sqrt_upper(x):
    n = x.numerator*UNIT**2//x.denominator
    return F(isqrt(n)+1, UNIT)


def hinge_upper(x, variance):
    return (x+sqrt_upper(x*x+variance))/2


def cap_lower(elo, ehi, ulo, uhi, rlo, rhi):
    assert 0 <= ulo <= uhi and 0 <= rlo <= rhi
    x = rhi/2 - F(1, 16)
    variance = uhi*rhi/4
    return (2*(rlo+elo)-16*hinge_upper(x+ehi,variance)
            -4*hinge_upper(x,variance))


def residual(eta, u):
    den = F(1,4) - entropy_cost(u)
    assert den > 0
    return numerator(eta)/den


def choose_cutoff(elo, ehi):
    s = threshold(elo)
    return max(F(1, 20), min(a*s + residual(ehi,ZERO)*LOG_FACTOR[a]
                              for a in A_VALUES) + F(1,8192))


def box_proves(elo, ehi, ulo, uhi, cut):
    s = threshold(elo)
    rr = residual(ehi,uhi)
    endpoints = [(cut-uhi, cut-ulo), (cut,cut)]
    caps = [cap_lower(elo,ehi,ulo,uhi,lo,hi) for lo,hi in endpoints]
    if min(caps) <= 0:
        return False
    for a in A_VALUES:
        H = a*s + rr*LOG_FACTOR[a]
        passed = True
        for (rlo,_), cap in zip(endpoints,caps):
            delta = H-rlo
            if delta > 0 and not ulo:
                passed = False
                break
            # For negative numerators the greatest quotient uses the
            # greatest denominator. For positive ones use the least.
            exponent = delta/(uhi if delta <= 0 else ulo)
            if exponent > 12:
                passed = False
                break
            rhs = F(32,13)*uhi*INV_E_LN2_UPPER/a*power_upper(exponent)
            if rhs > cap:
                passed = False
                break
        if passed:
            return a
    return False


def verify(slabs=512):
    counts = Counter()
    depth_max = 0
    for i in range(slabs):
        elo, ehi = ETA_MAX*i/slabs, ETA_MAX*(i+1)/slabs
        cut = choose_cutoff(elo,ehi)
        su = threshold(elo)
        assert cut >= su and cut+ehi <= F(1,8)
        # For unselected lights, the minimum of J at fixed eta and
        # u=s occurs at r=0 or cut. The first is exactly 2*eta.
        assert ehi < F(1,16)
        assert cap_lower(elo,ehi,ZERO,su,cut,cut) >= 0, ('no lights',i)
        pending=[(ZERO,su,0)]
        while pending:
            ulo,uhi,depth=pending.pop()
            a=box_proves(elo,ehi,ulo,uhi,cut)
            if a:
                depth_max=max(depth_max,depth)
                counts[a]+=1
            else:
                if depth>=24:
                    raise AssertionError(('uncovered', i, float(elo), float(ehi),
                                          float(ulo), float(uhi), float(cut)))
                mid=(ulo+uhi)/2
                pending.extend([(ulo,mid,depth+1),(mid,uhi,depth+1)])
    print('eta slabs',slabs,'verified (eta,u) boxes',sum(counts.values()),
          'largest depth',depth_max,'prices',dict(sorted(counts.items())))


if __name__ == '__main__':
    verify()
