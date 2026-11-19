"""Exact scalar certificate and seven-position code audit for the affine pair bound."""

from fractions import Fraction as F
from itertools import combinations

U = F(3, 1000)
J = F(2, 3) - U
SCALE = 10**9


def down(x):
    return F(x.numerator * SCALE // x.denominator, SCALE)


def syndrome(mask):
    parity = 0
    total = 0
    for i in range(1, 8):
        if mask & (1 << (i - 1)):
            parity ^= 1
            total ^= i
    return 8 * parity + total


def check_code():
    words = range(128)
    syn = [syndrome(w) for w in words]
    minimum_weight = {}
    for s in range(16):
        distances = [w.bit_count() for w in words if syn[w] == s]
        minimum_weight[s] = min(distances)
        assert minimum_weight[s] == (3 if s == 8 else 1 if s & 8 else 2 if s else 0)
    # Check all possible images of the four-bit syndrome map.
    spaces = {frozenset({0})}
    for s in range(1, 16):
        spaces.update([space | {v ^ s for v in space} for space in spaces])
    assert len(spaces) == 67
    for space in spaces:
        lines = sum(all((v & (8 | u)).bit_count() % 2 == 0 for v in space)
                    for u in range(1, 8))
        assert lines in (0, 1, 2, 3, 4, 7)
        total = 7 - 2 * sum(F(minimum_weight[v], len(space)) for v in space)
        assert total == 4 + F(lines, 2) - F(all(v < 8 for v in space), 2)
        if lines == 2:
            assert len(space) == 4 and sum(v >= 8 for v in space) == 2 and 8 not in space
        if lines == 3:
            assert len(space) == 2 and all(v < 8 for v in space)
    for i, k in combinations(range(1, 8), 2):
        singles = (1 << (i - 1)) | (1 << (k - 1))
        assert [min(w.bit_count() + 2 * (w & singles).bit_count()
                    for w in words if syn[w] == s)
                for s in (0, 8+i, 8+k, i^k)] == [0, 3, 3, 2]
    for i in range(1, 8):
        for w in words:
            if syn[w] in (0, i):
                at_i = (w >> (i-1)) & 1
                assert w.bit_count() - 2*at_i >= 2*(syn[w] == i)


def check_flat():
    # Uniform upper and lower enclosures on closed intervals of M.
    end = F(2, 3) + 2*U
    for i in range(128):
        low = J + (end-J)*i/128
        high = J + (end-J)*(i+1)/128
        deficit = high-J
        c = min((7*low-4)/4, (7*low-F(9,2))/3, (11*low-7)/6, 5*low-3)
        assert c > 0
        t = F(4,7) - deficit/c
        assert t > 0
        q = F(2,3) - U/t
        v = low - 1 - (1-q)/2 + 2*q*q/(1+q)
        assert v > 0
        assert 2*deficit < t*v + (1-high)*t*t/8


def check_localization():
    end = F(1,12)+2*U
    for i in range(128):
        xl = U + (end-U)*i/128
        xh = U + (end-U)*(i+1)/128
        delta = F(1,6)-xh
        assert xl/16 + 5*delta**2/(32*(1-delta)) > U
    assert F(1,2)-8*(F(1,12)-2*U) < 0
    assert F(11,16)-(F(1,12)-2*U)/2 < J
    assert F(1,24) > 4*U


def certify_box(box):
    (xl, xh), (pl, ph), (sl, sh) = box
    mh = F(2,3)+2*xh
    dl, dh = F(1,6)-xh, F(1,6)-xl       # Anchor error delta.
    dl_score, dh_score = F(1,2)+dl, F(1,2)+dh
    gh = 1-dl
    sh = min(sh, mh)
    h = dh_score + 2*(J-dh_score)/ph
    for _ in range(6):
        collision = pl*h**4/(3*gh**3)
        improvement = 3*dl-1 + h*h/gh + dl*min(F(1,2), 2*collision)
        mu = down(2*J-dh_score + pl*max(0, improvement)/2)
        h = max(h, down(dh_score + (mu-dh_score)/ph))
        if h > sh:
            return True
    sl = max(sl, h)
    if sl > sh:
        return True
    ell = gh-mu
    if not (2*mu > mh+dh_score and 2*ell < F(1,2)-dh
            and F(5,8)-dl/4+ell/2 < mu and F(3,4)-dl/2 < mu):
        return False
    alpha = dh + pl*(gh-h)/(2*pl-1)
    if 1+2*ell-sl > dl_score:
        threshold = max(dh_score, 1+2*ell-sl)
        if h <= threshold:
            return False
        p_min = pl*(h-threshold)/(sh-threshold)
        if p_min <= F(1,2):
            return False
        alpha = max(alpha, dh + p_min*(gh-sl)/(2*p_min-1))
    if alpha < F(1,4):
        return True
    chord = max(F(5,8), alpha + F(3,8)*alpha*(1-4*dl)/(alpha-dl))
    small = min(3*mh/4 + alpha/4, chord)
    large = min(5*mh/8 + alpha/2, (5*mh+alpha)/6, chord)
    return max(small, large) < J


def cover():
    box = ((U, F(1,12)+2*U), (F(5,8), F(1)), (F(1,2), F(7,8)))
    # Refine every undischarged box. The width weights only choose split order.
    pending = [(box, 0)]
    leaves, longest = 0, 0
    while pending:
        box, depth = pending.pop()
        if certify_box(box):
            leaves += 1
            longest = max(longest, depth)
            continue
        if depth >= 54:
            raise AssertionError(f"Uncertified box: {box}")
        axis = max(range(3), key=lambda k: (7,1,6)[k]*(box[k][1]-box[k][0]))
        a, b = box[axis]
        mid = (a+b)/2
        for interval in ((a,mid), (mid,b)):
            pending.append((box[:axis]+(interval,)+box[axis+1:], depth+1))
    return leaves, longest


if __name__ == "__main__":
    check_code()
    check_flat()
    check_localization()
    leaves, depth = cover()
    print(f"Exact cover passed: {leaves} leaves, maximum depth {depth}.")
    print(f"Parity <= {J}. Win probability <= {(5+J)/16}.")
