"""Exact affine-plane expectation on the unrounded dense hyperplane."""
from fractions import Fraction as F
from math import comb

from r25_dense_verify import REGIMES

BASE = ((1,-4,6,-4,0), (0,4,-12,12,0), (0,0,6,-12,0),
        (0,0,0,4,0), (0,0,0,0,0))
DIRECTION = (1,-4,6,-4,1)


def bernstein(poly, left, right):
    degree = 4
    shifted = [sum(poly[j]*comb(j,i)*left**(j-i) for j in range(i, degree+1))
               * (right-left)**i for i in range(degree+1)]
    return max(sum(shifted[i]*F(comb(k,i),comb(degree,i)) for i in range(k+1))
               for k in range(degree+1))


def certify(m, tilt, caps):
    d = 1-m/2
    b0 = (1-tilt)*d + tilt*(F(1,2)+m/4)
    b1 = b0+(F(1,2)-tilt)*(m-d)/4
    scores = (b0,b1,*caps)
    slope = sum(s*z for s,z in zip(scores,DIRECTION))
    const = [sum(s*p[i] for s,p in zip(scores,BASE)) for i in range(5)]
    envelopes = []
    # Each law is b_i(t)+d_i r, r=P(all four high).
    for poly,z in zip(BASE,DIRECTION):
        if z*slope <= 0:
            envelopes.append([v - slope*p/z for v,p in zip(const,poly)])
    if slope <= 0:
        bounds = ((0,0,0,0,1),)  # r >= t^4
    else:
        # r <= t^3; P(no highs) <= (1-t)^3 since three points are independent.
        bounds = ((0,0,0,1,0), (0,1,-3,3,0))
    for poly in bounds:
        envelopes.append([v+slope*p for v,p in zip(const,poly)])
    points = [F(5,8)+F(3*i,8*128) for i in range(129)]
    maximum = max(min(bernstein(p, a, b) for p in envelopes)
                  for a,b in zip(points,points[1:]))
    assert maximum <= F(13,20), (m, maximum)
    return maximum


if __name__=='__main__':
    for lo,hi,tilt,caps in REGIMES:
        for m in (lo,hi):
            bound = certify(m, tilt, caps)
            print(f'M={m}, tilt={tilt}, upper={bound}, margin={F(13,20)-bound}')
