"""Physical triangle matches and tagged unsigned deficits on an affine square."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product

import numpy as np

import r26_conditional_verify as base
from r26_dense_four_central import CRITICAL_TILTS
from r26_wide_critical import ordinary_cap
from r27_pair_graph_catalogue import SHAPES, cases, features, packing


@lru_cache(None)
def shape_cap(m, n, lo, hi, types, k, word, slope, price):
    """Bound T-price*L+slope*K at this graph and inner restriction."""
    half = F(1, 2)
    ordinary = ordinary_cap(m, n)
    umin = half+m/4
    load = max((1+slope)*(1-x/2)+F(k, 4)*(3*x/2-1) for x in (m, n))
    by_packing = load-packing(k, word, 4*slope/3)*(m-half)/4
    unpriced = max(1-x/2+F(k, 4)*(3*x/2-1) for x in (m, n))+slope*hi
    elementary = min(unpriced, by_packing)

    def kernel_term(coefficient):
        return max((slope-coefficient)*x for x in (lo, hi))

    clipped = elementary
    if lo > 2*ordinary-umin or lo == 2*ordinary-umin and lo > -4:
        clipped = min(clipped, 2*ordinary+kernel_term(1))
    # Unlisted two- and three-high charts have raw leader at most 19/2,
    # including the two old orientation-sensitive exceptions.
    bounds = [] if k == 4 else [min(elementary, (F(19, 2)-m)/8+kernel_term(F(3, 4)))]
    for case in cases(types, k, word):
        if case == 'critical':
            cap = min((b+max(s*m, s*n)-t*umin)/(half-t)+kernel_term(half/(half-t))
                      for t, b, s in CRITICAL_TILTS)
        elif case == 'signed' and k != 4:
            cap = 2*max(F(121, 192), F(23, 32)-m/8)+kernel_term(1)
        elif case == 'extra':
            assert k == 3 and price == F(1, 4)
            cap = F(3, 2)-m/4-price/8+kernel_term(1)
        else:
            cap = clipped
        bounds.append(min(cap, elementary))
    return max(bounds) if bounds else None


def integer_row(width, coefficients):
    row = np.zeros(width, dtype=np.int64)
    for column, coefficient in coefficients.items():
        row[column] = base.lower_integer(coefficient)
    return row


def extend(matrix, columns, rows):
    return np.vstack((np.pad(matrix, ((0, 0), (0, columns))), *rows))


def add_shapes(system, intervals, m, n, p, q, free_shapes=False):
    global_rows, rhs, blocks, tags, (previous, limits), auxiliary = system
    start = blocks[0].shape[1]
    position = {shape: start+j for j, shape in enumerate(SHAPES)}
    width = start+len(SHAPES)
    common = []
    upper = []

    def moment(fn, bound):
        terms = {position[k, h]: fn(k, h, *features(k, h)[:4]) for k, h in SHAPES}
        common.append(integer_row(width, terms))
        upper.append(base.upper_integer(bound))

    moment(lambda k, h, e, j, w, t: e*(k-2-2*q), 0)
    moment(lambda k, h, e, j, w, t: e*(2*p+2-k), 0)
    moment(lambda k, h, e, j, w, t: 4*p*e/6-F(3, 4)*t, 2*q**3)
    for v in (F(0), F(1, 4), F(1, 2), F(3, 4), F(1)):
        moment(lambda k, h, e, j, w, t: 2*v*e/6-F(j, 3), v*v)
        moment(lambda k, h, e, j, w, t: 2*v*e/6-F(w, 12), v*v*q)
    for s, t in product((F(-1), F(-1, 2), F(1, 2), F(1), F(3, 2)),
                        (F(-1, 2), F(-1, 4), F(0), F(1, 4), F(1, 2))):
        moment(lambda k, h, e, j, w, tr: -F(j, 3)+(s*F(e, 3)-s*s if k == 4 else 0)+t*F(e, 3),
               max(2*s*t*r*r+t*t for r in (p, q)))
    moment(lambda k, h, e, j, w, t: e*(int(k == 4)-q), 0)
    moment(lambda k, h, e, j, w, t: e*(2*p-1-int(k == 4)), 0)

    local_blocks = []
    cross_blocks = []
    for block, prior, (lo, hi, _, _), types in zip(blocks, previous, intervals, intervals.types):
        local = []

        def add(terms):
            local.append(integer_row(width, terms))

        types = tuple(types)
        for k in (2, 3, 4):
            shapes = [key for key in SHAPES if key[0] == k]
            total = {position[key]: 1 for key in shapes}
            total[k] = -1
            add(total)
            add({i: -v for i, v in total.items()})
            for _, h in shapes:
                if not free_shapes and k == 4 and not cases(types, k, h):
                    add({position[k, h]: 1})
            if k == 4:
                add({20: 1, position[4, 30]: -1})
            for rho in (F(1, 4), F(1, 2), F(3, 4), F(1), F(3, 2), F(2), F(3)):
                charge = {position[key]: packing(*key, rho)*(m-F(1, 2)) for key in shapes}
                add({15+k: -1, 5+k: -rho, **charge})
            for slope in (F(1, 2), F(3, 4), F(1), F(3, 2), F(2)):
                price = F(0) if k == 4 else F(1, 4)
                terms = {5+k: -slope/3, 10+k: -F(1, 4)-price, 15+k: -F(1, 4)}
                load = min((1+slope)*(1-x/2)+F(k, 4)*(3*x/2-1) for x in (m, n))
                for key in shapes:
                    cap = None if free_shapes else shape_cap(m, n, lo, hi, types, *key, slope, price)
                    if cap is not None:
                        terms[position[key]] = load-cap
                add(terms)
        local_blocks.append(extend(block, len(SHAPES), local))
        cross_blocks.append(extend(prior, len(SHAPES), common))
    return global_rows, rhs, local_blocks, tags, (cross_blocks, np.r_[limits, upper]), auxiliary+len(SHAPES)


@lru_cache(None)
def missing_degrees(k, h):
    absent = features(k, h)[4]
    high = [sum(i in pair for pair in absent) for i in range(k)]
    kernel = [sum(i ^ j == r for i, j in absent) for r in (1, 2, 3)]
    return high, kernel


def augment(original, intervals, m, n, p, q, target, free_shapes=False):
    from r26_wide_critical import START, END
    assert START <= m <= n <= END and 2*m*m >= 1 and target >= F(5, 8) and F(1, 2) <= p <= q <= 1
    assert free_shapes or F(893, 1250) <= m <= n <= F(19, 20)
    global_rows, rhs, blocks, tags, (previous, limits), auxiliary = add_shapes(original, intervals, m, n, p, q, free_shapes)
    start = blocks[0].shape[1]
    width = start+10
    position = {shape: start-len(SHAPES)+j for j, shape in enumerate(SHAPES)}
    tagged = {(k, side): start+2*(k-2)+side for k in (2, 3, 4) for side in (0, 1)}
    unsigned = {k: start+5+k for k in range(1, 5)}
    max_high = 3*n/2-1
    min_high = 3*m/2-1
    max_deficit = max(F(0), F(3, 2)-m/4-2*target)
    max_missing = q*q
    local_blocks = []
    cross_blocks = []
    extra_limits = [0]*13
    extra_limits[5] = base.upper_integer(2*max_deficit*max_missing)

    def row(terms):
        return integer_row(width, terms)

    # These local comparisons involve only the rectangle endpoints. Every
    # kernel group has the same rows before the final type-specific tie.
    local = []
    for k in unsigned:
        local.append(row({unsigned[k]: 2, 15+k: -1}))
        local.append(row({unsigned[k]: 2, k: -k*max_high}))
    amin = max(F(0), 4*(p-F(1, 2))*min_high)
    amax = 4*max(2*(1-x/2)+q*(3*x/2-1)-2*target for x in (m, n))
    local.append(row({**{j: amin for j in range(5)}, **{x: -2 for x in unsigned.values()}}))
    local.append(row({**{j: -amax for j in range(5)}, **{x: 2 for x in unsigned.values()}}))
    for k in (2, 3, 4):
        shapes = [key for key in SHAPES if key[0] == k]
        load = {position[key]: len(features(*key)[4])*(m-F(1, 2)) for key in shapes}
        local.append(row({**load, tagged[k, 0]: -60, tagged[k, 1]: -30}))
        for side, col, unit, cap, scale in ((0, unsigned[k], 60, max_high, 2), (1, 5+k, 30, F(5), 1)):
            for j in range(4-side):
                above = {position[key]: -cap*sum(max(0, v-j) for v in missing_degrees(*key)[side]) for key in shapes}
                below = {position[key]: -cap*sum(max(0, j-v) for v in missing_degrees(*key)[side]) for key in shapes}
                local.append(row({**above, tagged[k, side]: unit, col: -scale*j}))
                local.append(row({**below, tagged[k, side]: -unit, col: scale*j}))

    def cross_at(lo, hi):
        cross = []
        for side in (0, 1):
            for sign, density in ((1, q), (-1, p)):
                cross.append(row({tagged[k, side]: sign*(k-2-2*density) for k in (2, 3, 4)}))
        kernel_low = max(F(0), 1-n/2-hi)
        kernel_high = max(F(0), 1-m/2-lo)

        def covariance(sign, kernel, missing_price, deficit_price):
            terms = {position[key]: (-sign*3*kernel+missing_price)*F(len(features(*key)[4]), 6) for key in SHAPES}
            terms.update({tagged[k, 1]: 5*sign for k in (2, 3, 4)})
            terms.update({5+k: deficit_price/3 for k in range(5)})
            return row(terms)

        cross.extend((covariance(1, kernel_high, F(0), F(0)),
                      covariance(1, kernel_high, 2*max_deficit, 2*max_missing),
                      covariance(-1, kernel_low, -2*max_deficit, F(0)),
                      covariance(-1, kernel_low, F(0), -2*max_missing)))
        cross.append(row({**{tagged[k, 0]: 10 for k in (2, 3, 4)}, **{15+k: -q/2 for k in range(5)}}))
        for order in (1, 2):
            for sign, density in ((1, q), (-1, p)):
                cross.append(row({unsigned[k]: sign*((k-1)-3*density if order == 1 else
                                  (k-1)*(k-2)-6*density*density) for k in unsigned}))
        return cross

    cross_by_interval = {}
    for block, prior, (lo, hi, _, _), types in zip(blocks, previous, intervals, intervals.types):
        if (lo, hi) not in cross_by_interval:
            cross_by_interval[lo, hi] = cross_at(lo, hi)
        extra = local
        if not free_shapes and 3855 in types and not cases(tuple(types), 4, 30)-{'critical'}:
            extra = [*local, row({position[4, 30]: 1, 20: -1})]
        local_blocks.append(extend(block, 10, extra))
        cross_blocks.append(extend(prior, 10, cross_by_interval[lo, hi]))
    return global_rows, rhs, local_blocks, tags, (cross_blocks, np.r_[limits, extra_limits]), auxiliary+10


def charge_failed_squares(system, m, failure_floor):
    """Charge a nonzero four-high physical frequency sum to the four unsigned deficits."""
    global_rows, rhs, blocks, tags, (previous, limits), auxiliary = system
    old_width = blocks[0].shape[1]
    first_shape = old_width-27
    unsigned_four = old_width-1
    width = old_width+1
    assert auxiliary >= 28 and F(0) <= failure_floor <= 1
    forced = {}
    all_four = {}
    for i, (k, word) in enumerate(SHAPES):
        if k == 4:
            edges, parallel = features(k, word)[:2]
            all_four[first_shape+i] = -1
            if edges != 2*parallel:
                forced[first_shape+i] = 1
    local = [integer_row(width, {**forced, old_width: -1}),
             integer_row(width, {**all_four, old_width: 1}),
             integer_row(width, {old_width: 1, 20: 1, 4: -1}),
             integer_row(width, {old_width: 2*(3*m/2-1), unsigned_four: -2})]
    cross = [integer_row(width, {old_width: -1})]
    return (global_rows, rhs, [extend(block, 1, local) for block in blocks], tags,
            ([extend(block, 1, cross) for block in previous], np.r_[limits, base.upper_integer(-failure_floor)]),
            auxiliary+1)


def verify_identities():
    """Exhaust all high sets and symmetric graphs, including loops, on four points."""
    from itertools import combinations, combinations_with_replacement
    points = range(4)
    pairs = tuple(combinations(points, 2))
    graph_indices = {pair: i for i, pair in enumerate(combinations_with_replacement(points, 2))}
    words = np.arange(1 << len(graph_indices))[:, None]
    samples = np.array([(b, b ^ v, b ^ w, b ^ v ^ w) for b, v, w in product(points, repeat=3)])
    directions = np.array([(v, w, v ^ w) for b, v, w in product(points, repeat=3)])
    kernel = np.array([2, 4, 1, 3])
    x = np.array([3, 1, 2, 4])
    kernel_sum = kernel[directions].sum(1)
    endpoints = [(samples[:, i], samples[:, j]) for i, j in pairs]
    adjacency = np.stack([((words >> [graph_indices[tuple(sorted((a, b)))] for a, b in zip(first, second)]) & 1)
                          for first, second in endpoints], axis=2)
    for mask in range(16):
        high = (mask >> np.arange(4)) & 1
        count = high[samples].sum(1)
        size = high.sum()
        relevant = np.stack([high[first]*high[second] for first, second in endpoints], axis=1)
        present = adjacency*relevant
        failed = relevant-present
        edges = present.sum(2)
        absent = failed.sum(2)
        high_tag = sum(failed[:, :, i]*(x[first]+x[second]) for i, (first, second) in enumerate(endpoints))
        kernel_tag = sum(failed[:, :, i]*kernel[first ^ second] for i, (first, second) in enumerate(endpoints))
        for weight in (edges, high_tag, kernel_tag):
            assert np.array_equal(4*((count-2)*weight).sum(1), 2*size*weight.sum(1))
        assert np.array_equal(4*kernel_tag.sum(1), 4*(absent*kernel_sum).sum(1)-2*kernel.sum()*absent.sum(1))
        xsum = (x[samples]*high[samples]).sum(1)
        assert 4*((count-1)*xsum).sum() == 3*size*xsum.sum()
        assert 16*((count-1)*(count-2)*xsum).sum() == 6*size*size*xsum.sum()
        matched = []
        overlap = []
        for h in points:
            keys = [graph_indices[tuple(sorted((i, i ^ h)))] for i in points]
            both = high*high[np.arange(4) ^ h]
            matched.append((((words >> keys) & 1)*both).sum(1))
            overlap.append(both.sum())
        matched = np.stack(matched, axis=1)
        assert np.array_equal((edges*(count == 4)).sum(1), 6*(matched*overlap).sum(1))
        parallel = sum(present[:, :, i]*present[:, :, j] for i, j in combinations(range(6), 2)
                       if set(pairs[i]).isdisjoint(pairs[j]))
        assert np.array_equal(parallel.sum(1), 3*(matched*matched).sum(1))
    from r26_inverse_overlap import local_spaces
    representatives = sum(1 << (i-1) for i in (8, 10, 12, 14))
    spaces = local_spaces()
    assert len(spaces) == 96
    assert all(all((row & representatives).bit_count() % 2 == 0 for row in space) for space in spaces)
    return len(words)*16


if __name__ == '__main__':
    print('Checked graph and tagged-deficit moments on', verify_identities(), 'finite inputs.')
