"""Verify the sparse comparison with rearranged additive-triple counts."""

import gzip
import json
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path

import r25_flat_trade_verify as trade
import r26_flat_combined_verify as previous
import r26_inverse_sparse_verify as joint

TARGET = F(1261, 2000)
DATA = Path(__file__).with_name('r26_inverse_convolution_moments.json.gz')


@lru_cache(None)
def correlation(a, b, ambient=F(1)):
    """(Unnormalized convolution, measure) for initial binary segments a,b."""
    if a > b:
        return correlation(b, a, ambient)
    if a == 0 or b == ambient:
        return ((a, ambient),)
    half = ambient/2
    if b <= half:
        return ((0, half), *correlation(a, b, half))
    if a <= half:
        return ((a, half), *correlation(a, b-half, half))
    shifted = ((v+half, p) for v, p in correlation(a-half, b-half, half))
    return ((a+b-ambient, half), *shifted)


def comparisons(m, n, a, b, w, v, fano, outside):
    rows, rhs = joint.comparisons(m, n, a, b, w, v, fano, outside)
    lo, hi = F(w, joint.W), F(v, joint.W)
    al, ml = F(a, joint.D), F(m, joint.D)
    five = max(F(0), (7*ml-5)/2)

    def append(high, low, bound):
        row = [0]*23
        row[5:9], row[9:14] = [-high]*4, [-low]*5
        rows.append(row)
        rhs.append(-7*bound)

    def rearranged(high, u, z, offset=0):
        atoms = correlation(u, z)
        for t in sorted({x for x, mass in atoms if x}):
            clipped = sum(mass*min(x, t) for x, mass in atoms)
            append(high, t, al*clipped+offset)

    rearranged(2*hi, lo, lo)

    def residual(theta):
        # Remove five points from each of theta(16w-4) of the fibres.
        size = lambda z: z-theta*(5*z-F(5, 4))
        lower, upper = sorted((size(lo), size(hi)))
        cost = theta*(16*lo-4)*five/16
        return lower, upper, cost

    if lo >= F(1, 4):
        for theta in (F(1, 2), F(1)):
            lower, upper, cost = residual(theta)
            rearranged(2*upper, lower, lower, 2*lower*cost)
    if lo >= F(19, 64):
        t = F(1, 8)
        append(2*hi, t, al*(lo**2-(hi-t)/16))
        append(4, 1, al*(4*lo-F(5, 8)))
        append(F(22, 5), 1, al*(F(21, 5)*lo-F(5, 8)))
    if lo >= F(1, 4):
        for theta in (F(1, 2), F(1)):
            lower, upper, cost = residual(theta)
            rearranged(hi+upper, lower, lo, lo*cost)
    return rows, rhs


if __name__ == '__main__':
    print('Zero-high records', joint.verify_zero(), flush=True)
    fano, _, _ = trade.local_profiles()
    anchored = previous.line.local_profiles(previous.LOCAL, F(47, 5), 29650, True)
    with gzip.open(DATA, 'rt') as file:
        result = joint.verify_moments(fano, anchored, json.load(file), TARGET, comparisons)
    print('Sparse convolution comparison', TARGET, result)
