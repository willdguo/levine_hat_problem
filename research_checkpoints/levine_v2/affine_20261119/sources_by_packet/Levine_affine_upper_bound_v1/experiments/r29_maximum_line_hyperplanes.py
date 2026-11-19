"""Cross the signed hyperplane supports with the marked maximizing two-high line."""
import gzip
import json
from fractions import Fraction as F
from functools import lru_cache
from math import ceil, floor
from pathlib import Path

import numpy as np

import r24_anchor_verify as anchor
import r26_dense_signed_marks as signed
import r27_dense_sparse_transfer as transfer
import r27_sparse_marked_line as marked
import r28_flat_small_prices as small


D, W = transfer.D, transfer.W
PRICES = tuple(F(i, 8) for i in range(4, 9))
STORE = Path(__file__).with_suffix('.json.gz')


def marked_flags(charts, index):
    group = anchor.linear_group()
    stabilizers = {}
    rotations = {}
    for kind, path in enumerate((signed.SIGNED, signed.CENTERED)):
        for label in json.loads(path.read_text()):
            syndrome, a, normal = label.split('/')
            basis = tuple(map(int, syndrome.split(',')))
            a, normal = int(a), int(normal)
            if basis not in stabilizers:
                stabilizers[basis] = anchor.stabilizer(group, basis)
            plane = [v for v in range(1, 16) if (normal & v).bit_count() % 2 == 0]
            for perm in stabilizers[basis]:
                key = (kind, basis, int(perm[a]))
                rotations.setdefault(key, set()).add(frozenset(map(int, perm[plane])))
    result = {}
    for j, part in enumerate(charts):
        for kind in (0, 1):
            ids = []
            for i in index[j][17]:
                basis, a, pairs, high, _ = part[i]
                planes = rotations.get((kind, basis, a), ())
                if any(all(pairs[k][0] not in plane for k in high) for plane in planes):
                    ids.append(i)
            result[j, kind] = np.asarray(ids, dtype=int)
    return result


class Profiles:
    def __init__(self, source=None):
        self.source = marked.Profiles() if source is None else source
        _, index, charts = marked.types_and_charts()
        for j in range(3):
            assert np.array_equal(index[j][17], self.source.idx[j][17])
        self.marks = marked_flags(charts, index)
        self.small = small.build(charts[2], index[2][17])

    @lru_cache(1)
    def fixed_difference(self):
        import r29_flat_fixed_difference as fixed
        return fixed.Profiles(source=self.source)

    @lru_cache(1)
    def global_excess(self):
        import r29_flat_excess_line as excess
        return excess.Profiles(source=self.source)

    @lru_cache(1)
    def common_phase(self):
        import r29_flat_line_phase as phase
        return phase.Profiles(source=self.source, marks=self.marks)

    @lru_cache(1024)
    def bounds(self, m, n, a, b, ul, ur):
        assert 0 <= m <= n <= D and 0 <= a <= b <= D and 0 <= ul <= ur <= b
        source = self.source
        support = {}
        scale = 8*D*marked.UNIT
        for key, original in source.before_split(m, n, a, b).items():
            idx, planes = source.extra[key]
            assert 8*(D+n+b+ur)*int(np.abs(planes).max()) < 2**62
            vals = D*planes[:, 0] + np.minimum(m*planes[:, 1], n*planes[:, 1])
            vals += np.minimum(a*planes[:, 2], b*planes[:, 2])
            vals += np.minimum(ul*planes[:, 3], ur*planes[:, 3])
            scores = original.copy()
            np.maximum.at(scores, idx, 8*vals)
            if b < m-D//2:
                scores[source.pack[key][1]] = 2**62
            support[key] = scores

        ml, nr = F(m, D), F(n, D)
        caps = (signed.SIGNED_CAP if signed.START <= ml <= nr <= signed.END else None,
                signed.centered_bound(ml, nr))
        bounds = {}
        for j in range(3):
            half, full = support[j, F(1, 2)], support[j, F(1)]
            for t in PRICES:
                full_weight = int(4*(2*t-1))
                scores = (half//4)*(4-full_weight) + (full//4)*full_weight
                for kind, cap in enumerate(caps):
                    if cap is None:
                        continue
                    lower = min(6*(1-x/2-cap) + F(3, 4)*(j+2)*(3*x/2-1)
                                for x in (ml, nr)) - F(b, D) + F(ul, 4*D)
                    lower *= min(1, 4*t/3)
                    if j == 2:
                        lower += max(0, t-F(3, 4))*F(ul, D)
                    ids = self.marks[j, kind]
                    scores[ids] = np.maximum(scores[ids], floor(lower*scale))
                ordinary = int(scores[source.idx[j][17]].min())
                bounds[j, t] = F(min(int(scores[-1]), ordinary), scale)
        bounds.update(small.bounds(self.small, m, n, a, b, ul, ur))
        return bounds


def maximum_deficit(m, n, v, target):
    ml, nr = F(m, D), F(n, D)
    assert nr <= F(3, 4) or ml >= F(3, 4)
    if nr <= F(3, 4) and ml < F(3, 4):
        return ceil(D*(1+3*nr/2-3*target))
    assert target >= F(5, 8)
    upper = min(2+nr-4*target,
                max(3*x-2+(2-x-2*target)/F(v, W) for x in (ml, nr)))
    return ceil(D*upper)


def verify_rectangle(profiles, l, r, p, q, target, tree):
    assert F(5, 8) <= target <= 1 and F(1, 2) <= p < q <= 1
    assert 0 < l < r <= 10000 and (l >= 7500 or r <= 7500)
    m, n = floor(F(l*D, 10000)), ceil(F(r*D, 10000))
    w, v = floor(p*W/2), ceil(q*W/2)
    assert marked.sparse.previous.high_only_available(F(m,D),target) and w >= W//4
    top = maximum_deficit(m, n, v, target)
    if top < 0:
        assert tree == ['Amax']
        return 1
    previous = marked.sparse.previous
    old = profiles.source.old

    def visit(a, b, node):
        if isinstance(node, list) and node[0] == 'a':
            assert len(node) == 3 and b-a >= 2
            middle = (a+b)//2
            return visit(a, middle, node[1]) + visit(middle, b, node[2])
        outside = old.exterior(m, n, a, b)
        if node == 'simple':
            assert previous.simple(m, n, a, w, v, outside, target, marked.sparse.ZERO_RANGE,
                                   circuit=False, affine_high=True)
            return 1
        high = (max(0, F(a, D)-1-F(n, 2*D)+2*target)
                if n <= 3*D//4 or 2*b <= 3*m-2*D else 0)
        left = floor(2*high*D)
        if node == 'Umin':
            assert left > b
            return 1
        assert left <= b
        base, limits = transfer.comparisons(m, n, a, b, w, v, old.fano(m, n), outside,
                                            high_only=True, target=target)
        if high:
            base.append([0]*5 + [-1]*4 + [0]*14)
            limits.append(-7*F(w, W)*high)
        row = [0]*23
        row[9], row[13] = -3, 1
        base.append(row)
        limits.append(0)
        row = [0]*23
        row[9], row[22] = -16, 7
        base.append(row)
        limits.append(0)

        def check(ul, ur, part):
            if part[0] == 'u':
                assert len(part) == 3 and ur-ul >= 2
                middle = (ul+ur)//2
                return check(ul, middle, part[1]) + check(middle, ur, part[2])
            assert len(part) == 2 and part[0] in ('d', 'g', 'x', 'p', 'r')
            rows, rhs = list(base), list(limits)
            for (j, price), lower in sorted(profiles.bounds(m, n, a, b, ul, ur).items()):
                row = [0]*23
                row[14+j], row[17+j], row[20+j] = lower, -price, -1
                rows.append(row)
                rhs.append(0)
            for j in (1, 2):
                row = [0]*23
                row[14+j] = F(2*a-ur, D)
                row[17+j], row[20+j] = -(2 if j == 1 else 1), -1
                rows.append(row)
                rhs.append(0)
            row = [0]*23
            row[16], row[19] = F(ul, D), -1
            rows.append(row)
            rhs.append(0)
            if part[0] in ('g', 'x', 'p', 'r'):
                import r29_flat_fixed_difference as fixed
                fixed_bounds = profiles.fixed_difference().bounds(m, n, a, b, ul, ur)
                fixed.append_rows(rows, rhs, fixed_bounds, m, n, w, v, target)
            if part[0] in ('x', 'p', 'r'):
                import r29_flat_excess_line as excess
                excess_bounds = profiles.global_excess().bounds(m, n, a, b, ul, ur)
                excess.append_rows(rows, rhs, excess_bounds, m, n, w, v, target)
            if part[0] in ('p','r'):
                import r29_flat_line_phase as phase
                data = profiles.common_phase().bounds(m, n, a, b, ul, ur)
                phase.append_rows(rows, rhs, data, m, n, w, v, target)
            if part[0]=='r':
                from r29_rooted_fano_deficits import rooted_rows
                rooted_rows(rows, rhs, F(2*w,W), F(2*v,W), F(a,D), fixed_bounds, excess_bounds, F(m,D), F(n,D))
            assert transfer.proves(rows, rhs, part[1], m, n, v, target), (l, r, p, q, a, b, ul, ur)
            return 1

        return check(left, b, node)
    return visit(0, top, tree)


@lru_cache(1)
def profiles_and_records():
    with gzip.open(STORE, 'rt') as file:
        records = json.load(file)
    return Profiles(), records


def verify_saved(l, r, p, q, target):
    profiles, records = profiles_and_records()
    saved_target, tree = records['/'.join(map(str, (l, r, p, q)))]
    saved_target = F(saved_target)
    assert saved_target <= target
    return verify_rectangle(profiles, l, r, p, q, saved_target, tree)
