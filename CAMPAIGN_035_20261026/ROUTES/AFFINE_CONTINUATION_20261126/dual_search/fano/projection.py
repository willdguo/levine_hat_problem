"""Exact linear cuts in the native (P,R,L,A) coordinates from the Fano and fixed-line samplers."""

from fractions import Fraction as F
from itertools import product


def project_row(fano, mass, high, kernel, low, rhs, *, density, coefficient,
                high_pair_floor=0, prices=None, retain_overlap=False):
    """Return (row, rhs) for one global native inequality, valid on a closed parameter band.

    fano is in archive order P0..P4,H1..H4,L0..L4. The remaining four triples
    are the coefficients of fixed-line count mass, high deficit, kernel deficit
    and exterior-low deficit. The input is a <= inequality. All inputs are exact.
    """
    if len(fano) != 14 or any(len(s) != 3 for s in (mass, high, kernel, low)):
        raise ValueError("unexpected row dimension")
    p, q = map(F, density)
    m, n = map(F, coefficient)
    if not F(1, 2) <= p <= q <= 1 or not 0 <= m <= n <= 1:
        raise ValueError("invalid parameter interval")
    if high_pair_floor < 0:
        raise ValueError("a lower bound for the pair deficit must be nonnegative")
    if prices is None:
        prices = (min(high[1:]), min(kernel), min(low[:2]))
    th, tk, tl = map(F, prices)
    cap_high, cap_low = 4 + n, 5 - m / 2
    b = list(map(F, mass))
    for j in range(3):
        dh, dk, dl = high[j]-th, kernel[j]-tk, low[j]-tl
        b[j] += min(0, dh)*j*cap_high
        if j == 2:
            b[j] += max(0, dh)*high_pair_floor
        b[j] += min(0, dk)*2*cap_low + min(0, dl)*(2-j)*cap_low
    overlap = b[0]-2*b[1]+b[2]
    fano = list(map(F, fano))
    row = [F(0)]*20
    for j in range(5):
        row[j] = 7*fano[j]/8 + j*(b[1]-b[0])/2
        row[5+j] = 7*fano[9+j]/8 + 7*fano[9]/24 + 2*tk/3
        row[10+j] = 7*fano[9+j]/8 + tl/2
        row[15+j] = 7*(fano[4+j] if j else F(0))/8 + th/2
    retained = tuple(row), F(rhs)-fano[0]/8-b[0], overlap
    return retained if retain_overlap else eliminate_overlap(*retained)


def eliminate_overlap(row, rhs, overlap):
    # The true p equals sum kP_k/4, and 2p-1 <= tau <= p. Substitute a lower
    # bound for overlap*tau, so the resulting <= comparison remains valid.
    native = list(row)
    for j in range(5):
        native[j] += overlap*j/(2 if overlap >= 0 else 4)
    return tuple(native), rhs+max(0,overlap)


def cancel_opposite_overlaps(lines):
    """Fourier--Motzkin elimination for source rows on the very same selected line."""
    lines = sorted(set(lines))
    for line in lines:
        yield eliminate_overlap(*line)
    positives = [line for line in lines if line[2] > 0]
    negatives = [line for line in lines if line[2] < 0]
    for (upper,b,u),(lower,c,v) in product(positives,negatives):
        w = -v/(u-v)
        yield tuple(w*x+(1-w)*y for x,y in zip(upper,lower)), w*b+(1-w)*c


def archived_row(row, rhs, **params):
    """An archived 'low' coefficient charges both the kernel and the exterior low."""
    return project_row(row[:14], row[14:17], row[17:20], row[20:23],
                       row[20:23], rhs, **params)


def support_rows(bank, *, density, coefficient, high_pair_floor=0, max_prices=None,
                 retain_overlap=False):
    """Eliminate fixed-line variables for common kernel prices and per-count high prices.

    bank[(j,gamma,t)] lower-bounds tH + gamma K + L conditional on count j.
    Values from different U,A subboxes must not be mixed unless all bounds used
    have first been minimized across those subboxes.
    """
    zero = [F(0)]*14
    for gamma in sorted({key[1] for key in bank}):
        options = sorted(set.intersection(*({t for jj,g,t in bank if (jj,g)==(j,gamma)}
                                           for j in range(3))))
        if max_prices is not None:
            options = [t for t in options if t in max_prices]
        if not options:
            continue
        # There are no high deficits on count zero, so the strongest price there is free.
        b0 = max(bank[0,gamma,t] for t in options)
        for t1, t2 in product(options, repeat=2):
            bound = [b0, bank[1,gamma,t1], bank[2,gamma,t2]]
            yield project_row(zero, bound, [0,-t1,-t2], [-gamma]*3, [-1]*3, 0,
                              density=density, coefficient=coefficient,
                              high_pair_floor=high_pair_floor,retain_overlap=retain_overlap)
        # Count two has no exterior low. The uncharged branches must not be
        # assigned the same exterior-low price as branch two.
        for t in options:
            yield project_row(zero, [0,0,bank[2,gamma,t]], [0,0,-t], [0,0,-gamma],
                              [0,0,-1], 0, density=density, coefficient=coefficient,
                              retain_overlap=retain_overlap)


def pair_rows(a):
    """Price every high pair in the actual four-sample by the line-deficit floor a."""
    from math import comb
    for j in (2,3,4):
        row = [F(0)]*20
        row[j] = comb(j,2)*F(a)
        row[5+j] = -max(1,j-2)
        row[15+j] = -(j-1)
        yield tuple(row), F(0)


def append_global(system, cuts):
    import numpy as np
    from r26_conditional_verify import lower_integer, upper_integer
    g,b,*rest=system
    unique = sorted(set(cuts))
    if not unique:
        return system
    extra = np.zeros((len(unique),g.shape[1]),dtype=np.int64)
    limits = np.zeros(len(unique),dtype=np.int64)
    for i,(row,rhs) in enumerate(unique):
        extra[i,:20] = [lower_integer(v) for v in row]
        limits[i] = upper_integer(rhs)
    return (np.vstack((g,extra)),np.r_[b,limits],*rest)
