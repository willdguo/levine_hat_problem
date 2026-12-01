from fractions import Fraction as F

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
