"""Exact certificate for S <= 1257/2000 and V_2 <= 11257/32000."""
import argparse
import gzip
import hashlib
import json
from collections import Counter
from fractions import Fraction as F
from functools import cached_property, lru_cache, partial
from pathlib import Path

import r26_high_moments as geometry
import r29_maximum_line_hyperplanes as marked
import r31_kernel_minimum as minimum
import r31_scalar_line as scalar
import r31_weighted_flags as weighted
import r32_kernel_fallback as fallback

TARGET = F(1257, 2000)
PROBABILITY = (5 + TARGET) / 16
SOURCE = Path(__file__).with_suffix('.json.gz')
DIGEST = 'd43f6c8514a1d15930d43c772607189efb30f969f2391620e49a76ea036a1b3f'
KINDS = ('typed', 'line', 'hinge', 'scalar', 'native', 'minimum', 'joint', 'cut')
DEN = 10**6


def archive():
    raw = SOURCE.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == DIGEST
    data = json.loads(gzip.decompress(raw))
    assert F(data['target']) == TARGET
    rows = [(geometry.rectangle(key), kind, record) for key, kind, record in data['rectangles']]
    assert len(rows) == len({row[0] for row in rows}) and {row[1] for row in rows} == set(KINDS)
    # The sparse-entry inequality forces M > .7084. A separate theorem covers M >= .84.
    assert F(7084, 10000) == F(12, 5) * (TARGET - F(1, 3))
    geometry.check_cover([rc for rc, _, _ in rows], TARGET, 7084, 8400, allow_overlaps=True)
    return rows, data['test_ranges']


def weighted_threshold(threshold, flags, m, n, a, b, u, v, t, need, eta):
    """Exclude the possibility that the weighted selector has value <= threshold."""
    from r27_dense_sparse_transfer import D
    if max(F(a - eta*v, D), F((1-eta)*u, D)) > threshold:
        return need
    return scalar.density_mask(flags, m, n, a, b, u, v, t, need, eta)


class Replay:
    def __init__(self, ranges):
        self.ranges = ranges

    @cached_property
    def flags(self):
        return scalar.source_profiles()

    @cached_property
    def kernel(self):
        profiles = minimum.Profiles(self.flags.old, low=True)
        profiles.kernel_weight = True
        return profiles

    @lru_cache(None)
    def scalar_bits(self, l, r, i, j, depth):
        return scalar.verify_grid(self.flags, l, r, i, j, TARGET, depth)[0]

    @lru_cache(None)
    def threshold_bits(self, label):
        kind, l, r, i, j, depth, premise, cutoff = self.ranges[label]
        t, value = F(premise), F(cutoff)
        assert F(5, 8) <= t <= TARGET and value >= 0
        if kind == 'surplus':
            test = partial(fallback.scalar_mask, tangents=((value, F(0)),))
        else:
            assert kind == 'weighted'
            test = partial(weighted_threshold, value)
        covered, _ = scalar.verify_grid(self.flags, l, r, i, j, t, depth, mask_fn=test)
        return l, r, kind, covered, value

    def parameter(self, label, kind, left, right, p, q):
        if label is None:
            return None
        l, r, tag, bits, value = self.threshold_bits(label)
        assert tag == kind and l <= left < right <= r
        i, j = 256*p, 256*q
        assert i.denominator == j.denominator == 1
        need = scalar.bits(int(i), int(j))
        assert bits & need == need, (kind, label, p, q)
        return value

    def verify_one(self, rect, kind, record):
        l, r, p, q = rect
        m, n = F(l, 10000), F(r, 10000)
        if kind == 'cut':
            import r31_four_hat_reciprocity as four
            import r32_star_four_heads as two
            # High physical mass <= 5/8 on every normal; all other exterior
            # pairs and every kernel pair contribute at most d = 1-M/2.
            assert record is None and F(3, 4) <= m and p >= F(1, 2)
            assert four.verify() == 24
            for form in two.FORMS:
                two.check(form)
            assert ((2-p)*(1-m/2) + F(5, 8))/2 <= TARGET
        elif kind == 'typed':
            import r28_flat_typed_line as typed
            assert record is None and any(a <= p < q <= b for a, b in typed.dense_coverage(TARGET, m, n))
        elif kind == 'line':
            assert marked.verify_rectangle(self.flags.old, l, r, p, q, TARGET, record) > 0
        elif kind == 'hinge':
            assert weighted.verify_tile(self.flags, l, r, p, q, TARGET, record) > 0
        elif kind == 'scalar':
            i, j, depth = record
            a, b = p*256, q*256
            assert a.denominator == b.denominator == 1 and i <= a < b <= j
            need = scalar.bits(int(a), int(b))
            assert self.scalar_bits(l, r, i, j, depth) & need == need
        else:
            assert kind in ('joint', 'minimum') and F(3, 4) <= m < n <= F(177, 200)
            # Both alternatives prove the strict inequality for the actual A.
            simple = (1-p)*(1-m) <= 4*TARGET-F(5, 2)
            assert simple or (7750 <= l < r <= 8400 and p >= F(5, 8))
            if kind == 'minimum':
                depth, cap = record
                assert isinstance(cap, bool)
                reject = None
            else:
                depth, sref, wref = record
                z = self.parameter(sref, 'surplus', l, r, p, q)
                gamma = self.parameter(wref, 'weighted', l, r, p, q)
                upper_u = None if z is None else 3*n/2 - 1 + z/(p-F(1, 2))
                cap = True

                def reject(u, v, lower_lam, upper_lam):
                    if upper_u is not None and F(u, DEN) > upper_u:
                        return True
                    return gamma is not None and F(upper_lam+(1-scalar.ETA)*v, DEN) <= gamma

            assert 0 <= depth <= 40
            ok, first = minimum.verify_rectangle(
                self.kernel, l*100, r*100, DEN, p, q, TARGET, depth=depth,
                assume_type17=True, upper_A=n-F(1, 2) if cap else None, excluded_box=reject)
            assert ok, (rect, kind, first)


def verify_native(rows):
    import r26_adaptive_dense as adaptive
    import r26_conditional_verify as base
    import r26_dense_asymmetric as asymmetric

    saved = {'/'.join(map(str, rect)): record for rect, kind, record in rows}
    assert all(kind == 'native' for _, kind, _ in rows) and len(rows) == len(saved)
    raw, marks = base.global_lp.setup()
    count, upper = adaptive.run(
        raw, marks, base.outer.profiles(), base.conditional.profiles(extended=True),
        asymmetric.profiles(), False, saved, limit=TARGET, premise=TARGET, check_geometry=False)
    assert count == len(rows) and upper <= TARGET


def verify_east():
    import r28_signed_farwing as far
    import r29_signed_middle_wing as top
    import r31_signed_upper_wing as upper
    import r31_signed_middle_upper as middle
    for module in (middle, upper, top):
        assert module.TARGET == TARGET and module.verify()[1] <= TARGET
    assert far.verify() == 201 and far.upper(far.START) <= TARGET and far.dense()[1] <= TARGET


def verify_sparse():
    import r27_sparse_marked_line as definitions
    import r28_flat_sparse_six as sparse
    assert F(313, 500) <= TARGET and sparse.verify(definitions.Profiles()) > 0


def run(components, shard=0, shards=1):
    rows, ranges = archive()
    assert 0 <= shard < shards and components
    checker = Replay(ranges)
    selected = [row for row in rows if row[1] in components]
    selected = sorted(selected, key=lambda row: row[0])[shard::shards]
    if 'fallback' in components:
        assert len(fallback.verify(checker.flags)) == 26
    if 'sparse' in components:
        verify_sparse()
    if 'east' in components:
        verify_east()
    native = [row for row in selected if row[1] == 'native']
    if native:
        verify_native(native)
    for rect, kind, record in selected:
        if kind != 'native':
            checker.verify_one(rect, kind, record)
    print('Verified', dict(Counter(kind for _, kind, _ in selected)),
          'on shard', shard+1, 'of', shards, flush=True)
    if set(components) == set(KINDS) | {'east', 'fallback', 'sparse'} and shards == 1:
        print('All parameter ranges covered. Signed upper', TARGET,
              'and unrestricted probability upper', PROBABILITY, flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--part', nargs='+', choices=(*KINDS, 'fallback', 'east', 'sparse'))
    parser.add_argument('--shard', nargs=2, type=int, default=(0, 1), metavar=('INDEX', 'COUNT'))
    options = parser.parse_args()
    run(options.part or (*KINDS, 'fallback', 'east', 'sparse'), *options.shard)
