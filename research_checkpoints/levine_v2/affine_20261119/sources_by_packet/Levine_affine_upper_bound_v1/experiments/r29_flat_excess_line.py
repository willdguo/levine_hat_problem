"""Fixed-line prices using the excess bound at all four distinguished lifts."""

from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path
import gzip
import json

import numpy as np

import r27_sparse_marked_line as marked
import r29_flat_fixed_difference as fixed

D, W, UNIT = marked.D, marked.W, marked.UNIT
STORE = Path(__file__).with_suffix('.json.gz')


def secondary_lines(chart):
    basis, a, pairs, high, inside = chart
    four = tuple(v for i in inside[:2] for v in pairs[i])
    head = {a, *four, *pairs[inside[2]]}
    sieve = tuple(marked.anchor.lift(b) for b in basis)
    lines = []
    for t in four:
        for x in range(1, 16):
            if x in head or x >= (x ^ t):
                continue
            triple = t, x, x ^ t
            mask = sum(1 << (v-1) for v in triple)
            if all((mask & s).bit_count() % 2 == 0 for s in sieve):
                lines.append(triple)
    return four, tuple(lines)


def price_plane(chart, inner, gamma, price, charge, witness):
    original, tolls = witness
    four, lines = secondary_lines(chart)
    den = marked.ZDEN
    assert charge*den/2 == int(charge*den/2)
    raw = np.zeros(15, dtype=np.int64)
    for v in four:
        raw[v-1] += int(charge*den/2)
    total = F(0)
    seen = set()
    for i, weight in tolls:
        # The stored weight measures half the hinge multiplier.
        assert 0 <= i < len(lines) and i not in seen and 0 < 2*weight <= charge*den
        seen.add(i)
        total += F(2*weight, den)
        for v in lines[i]:
            raw[v-1] -= weight
    return marked.local_planes(chart, 2*price, [original], kernel_pairs=inner,
                               kernel_price=gamma, raw_objective=raw,
                               constant_shift=-total, coefficient_shift=2*charge)[0]


def support_values(rows, m, n, a, b, u, v):
    assert 8*(D+n+b+v)*int(np.abs(rows).max(initial=0)) < 2**62
    return (D*rows[:, 0] + np.minimum(m*rows[:, 1], n*rows[:, 1])
            + np.minimum(a*rows[:, 2], b*rows[:, 2])
            + np.minimum(u*rows[:, 3], v*rows[:, 3]))


class Profiles:
    def __init__(self, source=None, charts=None, path=STORE):
        if charts is None:
            _, idx, charts = marked.types_and_charts()
        else:
            idx = source.idx
        self.source = marked.Profiles() if source is None else source
        with gzip.open(path, 'rt') as f:
            records = json.load(f)
        self.prices = tuple(tuple(map(F, label.split(':'))) for label in records)
        self.parts = {}
        for (gamma, price, charge), rec in zip(self.prices, records.values()):
            assert gamma >= 1 and F(0) < price <= 1 and charge > 0
            used = set()
            for j in range(3):
                flags = []
                for i in idx[j][17]:
                    chart = charts[j][i]
                    if gamma == 1:
                        flags.append((int(i), 0, ()))
                    else:
                        flags.extend((int(i), normal, pair) for normal, pair in fixed.admissible_normals(chart))
                slots, indices, planes = [], [], []
                for k, (i, normal, inner) in enumerate(flags):
                    slots.append(i)
                    key = f'{j}/{i}/{normal}'
                    if key not in rec:
                        continue
                    used.add(key)
                    for witness in rec[key]:
                        planes.append(price_plane(charts[j][i], inner, gamma, price, charge, witness))
                        indices.append(k)
                self.parts[j,gamma,price,charge] = (np.array(slots,dtype=int),
                    np.array(indices,dtype=int), np.asarray(planes,dtype=np.int64).reshape(-1,4))
            assert used == set(rec)

    @lru_cache(256)
    def original(self,m,n,a,b,u,v):
        src=self.source
        all_scores={}
        for key,s in src.before_split(m,n,a,b).items():
            scores=s.copy()
            idx,planes=src.extra[key]
            np.maximum.at(scores,idx,8*support_values(planes,m,n,a,b,u,v))
            if b < m-D//2:
                scores[src.pack[key][1]]=2**62
            all_scores[key]=scores
        return all_scores

    @lru_cache(1024)
    def bounds(self,m,n,a,b,u,v):
        assert 0 < m <= n <= D and 0 <= a <= b <= D and 0 <= u <= v <= b
        regular=self.original(m,n,a,b,u,v)
        result={}
        scale=8*D*UNIT
        for (j,gamma,price,charge),(slots,idx,planes) in self.parts.items():
            # Every original weighted deficit is a lower bound after adding
            # a nonnegative hinge charge and increasing the kernel weight.
            if price in (F(1,2),F(1)):
                baseline=regular[j,price].copy()
            else:
                assert F(1,2)<price<1
                rate=2*price-1
                left=regular[j,F(1,2)].clip(max=64*scale)//rate.denominator
                right=regular[j,F(1)].clip(max=64*scale)//rate.denominator
                baseline=(rate.denominator-rate.numerator)*left+rate.numerator*right
            if j and price>=4*charge and gamma>=2*j*charge:
                intercept=charge*(4*j*(F(3*m,2*D)-1)-(2*j-1)*F(v,D))
                for old in (F(1,2),F(1)):
                    rate=min(1,(price-4*charge)/old,gamma-2*j*charge)
                    if rate<0:continue
                    assert rate.denominator<=4096
                    raw=regular[j,old].clip(max=64*scale)//rate.denominator
                    extra=(intercept*scale).__floor__()+rate.numerator*raw
                    baseline=np.maximum(baseline,extra)
            scores=baseline[slots]
            if len(idx):
                np.maximum.at(scores,idx,8*support_values(planes,m,n,a,b,u,v))
            result[j,gamma,price,charge]=F(min(int(scores.min()),int(baseline[-1])),scale)
        return result


def append_rows(rows, rhs, bounds, m,n,w,v,target):
    assert 2*m*m >= D*D and m <= n <= D and W//4<=w<=v<=W//2 and target>=F(5,8)
    rates=sorted({(g,t,c) for j,g,t,c in bounds})
    ml,nr,p0=F(m,D),F(n,D),F(w,W)
    for gamma,price,charge in rates:
        row=[0]*23
        for j in range(3):
            row[14+j],row[17+j],row[20+j]=bounds[j,gamma,price,charge],-price,-1
        cap=4*charge*(3*nr/2-1+max(0,F(3,4)-ml))
        if gamma>1:
            for i in range(5,14):
                row[i]-=4*(gamma-1)/7
            cap+=2*(gamma-1)*(3*ml/2-1)*(F(1,2)-2*p0)
        rows.append(row)
        rhs.append(cap)


if __name__ == '__main__':
    profiles = Profiles()
    count = sum(len(indices) for _, indices, _ in profiles.parts.values())
    print('Reconstructed', count, 'rational supports for', len(profiles.prices),
          'four-lift excess prices.')
