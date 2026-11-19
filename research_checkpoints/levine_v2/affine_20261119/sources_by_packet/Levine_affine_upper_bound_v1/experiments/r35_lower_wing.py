"""Verify S <= 251/400 for the dense affine case with maximum coefficient at most 17/20."""
import argparse
import gzip
import hashlib
import json
from collections import Counter
from fractions import Fraction as F
from functools import cached_property, lru_cache
from pathlib import Path

import r26_high_moments as geometry
import r28_flat_typed_line as typed
import r29_maximum_line_hyperplanes as marked
import r31_kernel_minimum as minimum
import r31_scalar_line as scalar
import r32_kernel_fallback as fallback
import r34_kernel_phase_atlas as phase


TARGET = F(251, 400)
SOURCE = Path(__file__).with_suffix('.json.gz')
DIGEST = '076c51b13d24ad38910ee5414cb78c353bbb934ec2282492b117e769f8d3a701'
KINDS = ('typed', 'line', 'paid', 'phase-fall')


def archive():
    raw = SOURCE.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == DIGEST
    rows = [(geometry.rectangle(key), kind, rec) for key, kind, rec in json.loads(gzip.decompress(raw))]
    assert len(rows) == len({rect for rect, _, _ in rows}) == 454
    assert {kind for _, kind, _ in rows} == set(KINDS)
    # The sparse-entry inequality forces M > 353/500 under the score premise.
    assert F(12, 5)*(TARGET-F(1, 3)) == F(353, 500)
    geometry.check_cover([rect for rect, _, _ in rows], TARGET, 7060, 8500, allow_overlaps=True)
    return rows


class Replay:
    @cached_property
    def flags(self):
        return scalar.source_profiles()

    @cached_property
    def phase_profiles(self):
        return phase.prepare(minimum.Profiles(self.flags.old, low=True))

    @lru_cache(None)
    def phase_row(self, row):
        ok, detail = phase.rectangle(self.phase_profiles, *row)
        assert ok, (row, detail)

    @lru_cache(None)
    def fall_bits(self, l, r, i, j, t, depth):
        return scalar.verify_grid(self.flags, l, r, i, j, t, depth, mask_fn=fallback.centered_failure_mask)[0]

    def check(self, rect, kind, rec):
        l, r, p, q = rect
        if kind == 'typed':
            assert (64*p).denominator == (64*q).denominator == 1
            spec = (l, r, str(TARGET), int(64*p), int(64*q), 1)
            assert typed.verify_region(self.flags.old.source, spec, rec) > 0
        elif kind == 'line':
            premise, witness = rec
            assert F(5, 8) <= F(premise) <= TARGET
            assert marked.verify_rectangle(self.flags.old, l, r, p, q, F(premise), witness) > 0
        elif kind == 'paid':
            assert rec is None and l >= 7500
            # B+(1-p)delta <= 5/8, and the kernel mean is at most d.
            assert 1-F(l, 20000)+F(5, 8)+(1-p)/2 <= 2*TARGET
        else:
            assert kind == 'phase-fall' and 7500 <= l < r <= 8500
            i, j, premise, depth = rec
            assert F(5, 8) <= F(premise) <= TARGET and 0 <= depth <= 40
            assert (256*p).denominator == (256*q).denominator == 1
            assert i <= 256*p < 256*q <= j
            need = scalar.bits(int(256*p), int(256*q))
            assert self.fall_bits(l, r, i, j, F(premise), depth) & need == need, rect
            rows = phase.choose(l, r, p, q, TARGET)
            assert rows, rect
            for row in rows:
                self.phase_row(row)


def run(parts=KINDS, index=0, count=1):
    rows = [row for row in archive() if row[1] in parts]
    assert 0 <= index < count and rows
    selected = rows[index::count]
    replay = Replay()
    for rect, kind, rec in selected:
        replay.check(rect, kind, rec)
    print('Verified', dict(Counter(k for _, k, _ in selected)), 'on shard', index+1, 'of', count, flush=True)
    if count == 1 and set(parts) == set(KINDS):
        print('Every dense affine case with M <= 17/20 has signed mean at most', TARGET, flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--part', choices=KINDS, nargs='+')
    parser.add_argument('--shard', type=int, nargs=2, default=(0, 1), metavar=('INDEX', 'COUNT'))
    args = parser.parse_args()
    run(args.part or KINDS, *args.shard)
