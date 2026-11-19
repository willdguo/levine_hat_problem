"""Verify the score rectangles using the unique physical type of a maximal two-high line."""
import gzip
import json
from fractions import Fraction as F
from functools import lru_cache
from math import ceil
from pathlib import Path

import r26_inverse_convolution as convolution
import r27_dense_sparse_transfer as transfer
import r27_sparse_marked_line as marked

D, W = transfer.D, transfer.W
STORE = Path(__file__).with_suffix('.json.gz')


def verify_region(profiles, interval, saved, *, small_prices=None):
    left, right, target, first, last, affine = interval
    target = F(target)
    assert 0 <= first < last <= (64 if affine else 40)
    assert not affine or first >= 32
    assert target >= F(5, 8)
    m0, n0 = left*D//10000, right*D//10000
    assert F(m0, D) == F(left, 10000) and F(n0, D) == F(right, 10000)
    assert F(7, 10) <= F(m0, D) <= F(n0, D) <= 1
    assert n0 <= 3*D//4 or m0 >= 3*D//4
    assert not affine or marked.sparse.previous.high_only_available(F(m0,D),target)
    seen = set()

    def visit(m, n, a, b, w, v):
        ml, mr, al, ar = [F(x, D) for x in (m, n, a, b)]
        ceiling = 1+3*mr/2-3*target if mr <= F(3, 4) else 2+mr-4*target
        if al > ceiling:
            return 1
        outside = profiles.old.exterior(m, n, a, b)
        if marked.sparse.previous.simple(m, n, a, w, v, outside, target,
                                         marked.sparse.ZERO_RANGE,
                                         circuit=not affine, affine_high=bool(affine)):
            return 1
        high_deficit = (max(0, al-1-mr/2+2*target)
                        if mr <= F(3, 4) or ar <= 3*ml/2-1 else 0)
        low_u = int(2*high_deficit*D)
        widths = [F(2*(n-m), D) if n-m > 1 else 0,
                  F(b-a, D) if b-a > 1 else 0,
                  F(2*(v-w), W) if v-w > 1 else 0]
        width, axis = max((size, i) for i, size in enumerate(widths))
        if width <= F(13, 100) and low_u > b:
            return 1
        key = '/'.join(map(str, (m, n, a, b, w, v)))
        if key in saved:
            assert low_u <= b
            if affine:
                rows, rhs = transfer.comparisons(m, n, a, b, w, v,
                                                 profiles.old.fano(m, n), outside,
                                                 high_only=True, target=target)
            else:
                rows, rhs = convolution.comparisons(m, n, a, b, w, v,
                                                    profiles.old.fano(m, n), outside)
            if high_deficit:
                rows.append([0]*5+[-1]*4+[0]*14)
                rhs.append(-7*F(w, W)*high_deficit)
            seen.add(key)

            def check(ul, ur, node):
                if node[0] == 'split':
                    assert len(node) == 3 and ur-ul >= 2
                    mid = (ul+ur)//2
                    return check(ul, mid, node[1]) + check(mid, ur, node[2])
                assert len(node) == 2 and node[0] == 'dual'
                local = profiles.bounds(m, n, a, b, ul, ur)[17]
                if small_prices is not None:
                    import r28_flat_small_prices as smaller
                    local = dict(local)
                    local.update(smaller.bounds(small_prices, m, n, a, b, ul, ur))
                combined, bounds = list(rows), list(rhs)
                for (j, price), lower in local.items():
                    row = [0]*23
                    row[14+j], row[17+j], row[20+j] = lower, -price, -1
                    combined.append(row)
                    bounds.append(0)
                for j in (1, 2):
                    row = [0]*23
                    row[14+j] = F(2*a-ur, D)
                    row[17+j], row[20+j] = -(2 if j == 1 else 1), -1
                    combined.append(row)
                    bounds.append(0)
                row = [0]*23
                row[16], row[19] = F(ul, D), -1
                combined.append(row)
                bounds.append(0)
                assert transfer.proves(combined, bounds, node[1], m, n, v, target), (key, ul, ur)
                return 1

            return check(low_u, b, saved[key])
        assert width > 0, key
        lower = [m, n, a, b, w, v]
        upper = lower.copy()
        i = 2*axis
        lower[i+1] = upper[i] = (lower[i]+lower[i+1])//2
        return visit(*lower) + visit(*upper)

    top = (1+F(3*n0, 2*D)-3*target if n0 <= 3*D//4 else 2+F(n0, D)-4*target)
    bound = ceil(top*D)
    count = sum(visit(m0, n0, 0, bound, i*W//128, (i+1)*W//128)
                for i in range(first, last))
    assert seen == set(saved)
    return count


CENTRAL = Path(__file__).with_name('r28_flat_typed_central.json.gz')
REQUIRED = {
    (7084, 7350, '1257/2000', 32, 64, 1),
    (7140, 7500, '1257/2000', 0, 40, 0),
    (7500, 8000, '1257/2000', 0, 40, 0),
    (8000, 9120, '1257/2000', 0, 40, 0),
    (7350, 7500, '63/100', 32, 48, 1),
    (7350, 7500, '63/100', 48, 56, 1),
    (7350, 7500, '63/100', 56, 63, 1),
    (7350, 7480, '63/100', 63, 64, 1),
    (7480, 7490, '63/100', 63, 64, 1),
}
CENTRAL_REQUIRED = {
    (7500, 8000, '63/100', 32, 45, 1),
    (8000, 8500, '63/100', 32, 38, 1),
    (8500, 9120, '63/100', 32, 35, 1),
}


def verify(profiles, source=STORE):
    with gzip.open(source, 'rt') as file:
        intervals = json.load(file)
    out = []
    for interval, witnesses in intervals:
        cells = verify_region(profiles, interval, witnesses)
        print('Verified', interval, 'in', cells, 'rational leaves.', flush=True)
        out.append(tuple(interval))
    expected = REQUIRED if source == STORE else CENTRAL_REQUIRED
    assert len(out) == len(expected) and set(out) == expected
    return out


@lru_cache(maxsize=1)
def dense_regions():
    profiles = marked.Profiles()
    import r28_flat_dense_prices as priced
    import r28_flat_small_prices as smaller
    regions = [region for source in (STORE, CENTRAL) for region in verify(profiles, source)
               if region[-1]]
    regions.extend(priced.verify(profiles, smaller.source_tables()))
    return regions


def dense_coverage(target, m, n):
    regions = [(F(l, 10000), F(r, 10000), F(i, 64), F(j, 64))
               for l, r, t, i, j, _ in dense_regions() if F(t) <= target]
    return transfer.density_intersections(regions, m, n)


if __name__ == '__main__':
    source_profiles = marked.Profiles()
    verify(source_profiles)
    verify(source_profiles, CENTRAL)
