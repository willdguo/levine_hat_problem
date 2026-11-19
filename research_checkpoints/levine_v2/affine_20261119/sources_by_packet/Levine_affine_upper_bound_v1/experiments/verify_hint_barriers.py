"""Independent exact verification of the balanced-hint lower barriers.

This verifies LOWER bounds for a hinted game's optimum. It does not prove
an upper bound for the original Levine game. All calculations are rational.

The S5 map is from Bouquet et al., arXiv:2508.01737v2, Theorem 14.
Patterns are lexicographic tuples, with the first coordinate most significant.
"""
from fractions import Fraction as Q
from itertools import product
from math import comb
import json


S5 = (2,3,2,3,5,5,5,5,4,3,2,3,5,5,5,5,
      1,3,1,3,1,5,1,1,1,3,1,3,1,4,1,5)


def scores(table):
    h = (len(table)-1).bit_length()
    patterns = list(product((0,1), repeat=h))
    ds, by_weight = [], [Q(0)] * (h+1)
    for x in patterns:
        row = [sum(Q(x[table[i]-1]*(2*y[j]-1), 2**(h+1))
                   for i,y in enumerate(patterns) if 0 < sum(y) < h)
               for j in range(h)]
        d = max(row)
        ds.append(d)
        by_weight[sum(x)] += d
    return ds, by_weight


def hint_value(m, table):
    h = (len(table)-1).bit_length()
    assert m % 2 == 0 and m >= h
    ds, by_weight = scores(table)
    r = Q(2, 2**h)
    assert ds[0] == ds[-1] == 0
    assert min(ds[1:-1]) > r * max(ds)
    def prob(k):
        return Q(comb(m-h, m//2-k), comb(m,m//2)) if 0 <= m//2-k <= m-h else Q(0)
    a = 2 * prob(0)
    ed = sum(v * prob(k) for k,v in enumerate(by_weight))
    return Q(1,4) + ed / (1-a*r)


def verify():
    ds, sums = scores(S5)
    assert sums == [Q(0),Q(15,32),Q(19,16),Q(9,8),Q(13,32),Q(0)]
    assert min(ds[1:-1]) == Q(1,32)
    assert max(ds) == Q(5,32)
    # Independent fair blocks yield a best-response value exactly7/20.
    assert Q(1,4) + sum(ds)/32/(1-Q(1,16)**2) == Q(7,20)
    values = []
    for m in range(6,202,2):
        v = hint_value(m,S5)
        closed = Q(3*(119*m*m-442*m+240),20*(51*m*m-202*m+144))
        assert v == closed
        assert v-Q(7,20) == Q(2*(11*m-36),5*(51*m*m-202*m+144))
        if m in (6,8,10,12,14,16,18,20,32,64):
            values.append(dict(m=m,s5_lower=str(v),decimal=float(v),
                               s3_lower=str(Q(7*m-4,20*m-16))))
    assert hint_value(8,S5) == Q(81,224)
    assert hint_value(16,S5) == Q(633,1780) > Q(71,200)
    assert hint_value(18,S5) < Q(71,200)
    return dict(status='all exact assertions passed',
                meaning='lower barriers for finite matrix hints, not original-game upper bounds',
                s5_weight_score_sums=list(map(str,sums)), values=values)


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
