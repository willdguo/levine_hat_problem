"""Calibrate a common pair of physical signs on the maximizing line."""

import gzip
import json
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path

import numpy as np

import r26_dense_signed_marks as signed
import r27_sparse_marked_line as marked
from r29_flat_excess_line import D, W, UNIT, support_values

STORE = Path(__file__).with_suffix('.json.gz')
WEIGHT_DEN = 256
SCALE = 8*D*UNIT


def phase_indicator(chart):
    basis, a, pairs, _, inside = chart
    words = np.bitwise_xor.outer([marked.anchor.lift(s) for s in marked.anchor.span(basis)],
                                 marked.anchor.SIMPLEX)
    left, right, low = inside
    predicted = {x ^ y for x in pairs[left] for y in pairs[right]
                 if np.all(((words >> (x-1)) ^ (words >> (y-1))
                            ^ (words >> ((x ^ y)-1))) % 2 == 0)}
    assert len(predicted) == 1 and predicted <= set(pairs[low])
    h = predicted.pop()
    return (((words >> (a-1)) & 1) & (1-((words >> (h-1)) & 1))).astype(np.int64)


def phase_plane(chart, price, slope, record):
    half, full, dual = record
    assert all(isinstance(i, int) and 0 <= i <= 8*WEIGHT_DEN for i in (half, full))
    assert slope*marked.ZDEN == int(slope*marked.ZDEN)
    alpha, beta = F(half, WEIGHT_DEN), F(full, WEIGHT_DEN)
    objective = -int(slope*marked.ZDEN)*phase_indicator(chart)
    return marked.local_planes(chart, 2*(price-alpha/2-beta), [dual],
                               low_price=1-alpha-beta, word_objective=objective)[0]


def baseline(j, price, half, full):
    # H,L >= 0.  If j=0 the high deficit is identically zero.
    if j == 0:
        return np.maximum(half, full)
    assert 0 <= price <= F(1, 2)
    def mul(v, r):
        return (v//r.denominator)*r.numerator
    return np.maximum(mul(half,2*price),mul(full,price))


class Profiles:
    def __init__(self, source=None, charts=None, marks=None, path=STORE):
        import r29_maximum_line_hyperplanes as rotated
        if charts is None:
            _, index, charts = marked.types_and_charts()
        else:
            index = source.idx
        self.source = marked.Profiles() if source is None else source
        self.marks = rotated.marked_flags(charts, index) if marks is None else marks
        with gzip.open(path, 'rt') as f:
            records = json.load(f)
        self.parts = {}
        for label, record in records.items():
            jj, tt, ss = label.split(':')
            j, price, slope = int(jj), F(tt), F(ss)
            assert 0 <= j <= 2 and 0 < price <= F(1,2) and ((j < 2) == (slope > 0))
            slots = np.asarray(index[j][17], dtype=int)
            qmap = {int(i): k for k, i in enumerate(slots)}
            inc, planes, half, full = [], [], [], []
            for name, witnesses in record.items():
                i = int(name)
                assert i in qmap
                for witness in witnesses:
                    planes.append(phase_plane(charts[j][i], price, slope, witness))
                    inc.append(qmap[i])
                    half.append(witness[0])
                    full.append(witness[1])
            self.parts[j,price,slope] = (slots, np.asarray(inc, dtype=int),
                np.asarray(planes,dtype=np.int64).reshape(-1,4),
                np.asarray(half,dtype=np.int64),np.asarray(full,dtype=np.int64))

    @lru_cache(1024)
    def bounds(self, m, n, a, b, u, v):
        assert 0 <= m <= n <= D and 0 <= a <= b <= D and 0 <= u <= v <= b
        ml, nr = F(m,D), F(n,D)
        caps = (signed.SIGNED_CAP if signed.START <= ml <= nr <= signed.END else None,
                signed.centered_bound(ml,nr))
        calibrated = {}
        for (j, price), old in self.source.before_split(m,n,a,b).items():
            scores = old.copy()
            ix, planes = self.source.extra[j,price]
            np.maximum.at(scores, ix, 8*support_values(planes,m,n,a,b,u,v))
            if b < m-D//2:
                scores[self.source.pack[j,price][1]] = 2**62
            for k, cap in enumerate(caps):
                if cap is None:
                    continue
                lower = min(6*(1-x/2-cap)+F(3,4)*(j+2)*(3*x/2-1)
                            for x in (ml,nr))-F(b,D)+F(u,4*D)
                lower *= min(1,4*price/3)
                if j==2:
                    lower += max(0,price-F(3,4))*F(u,D)
                ids = self.marks[j,k]
                scores[ids] = np.maximum(scores[ids], (lower*SCALE).__floor__())
            calibrated[j,price] = np.minimum(scores, 8*SCALE)
        result = {}
        for (j,price,slope),(slots,ix,planes,alpha,beta) in self.parts.items():
            half, full = calibrated[j,F(1,2)], calibrated[j,F(1)]
            raw = baseline(j,price,half,full)
            shift = (min(0,slope)*(1-ml)/2*SCALE).__floor__()
            scores = raw[slots]+shift
            if len(ix):
                base = 8*support_values(planes,m,n,a,b,u,v)
                base += alpha*(half[slots[ix]]//WEIGHT_DEN)+beta*(full[slots[ix]]//WEIGHT_DEN)
                np.maximum.at(scores,ix,base)
            result[j,price,slope] = F(min(int(raw[-1])+shift,int(scores.min())),SCALE)
        return result


def append_rows(rows, rhs, data, m, n, w, v, target):
    from itertools import product
    assert W//4 <= w <= v <= W//2
    delta = (1-F(m,D))/2
    by_count = [[(price,slope,value) for (jj,price,slope),value in sorted(data.items())
                 if jj==j] for j in range(3)]
    for j, entries in enumerate(by_count):
        for price,slope,value in entries:
            row=[0]*23
            row[14+j],row[17+j],row[20+j] = value-max(0,slope)*delta,-price,-1
            rows.append(row)
            rhs.append(0)
    for triple in product(*by_count):
        row=[0]*23
        for j,(price,slope,value) in enumerate(triple):
            # Sum weights times the three local inequalities.  The phase
            # contribution cancels at the true relative exterior density.
            weights=[(F(4*x,W)-j)/slope for x in (w,v)]
            assert min(weights)>=0
            row[14+j]=min(z*value for z in weights)
            row[17+j],row[20+j]=-max(weights)*price,-max(weights)
        rows.append(row)
        rhs.append(0)


if __name__ == '__main__':
    profiles = Profiles()
    total = sum(len(parts[1]) for parts in profiles.parts.values())
    assert total > 0
    print('Reconstructed', total, 'common-sign supports at', len(profiles.parts), 'prices.')
