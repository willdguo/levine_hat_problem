"""Refine the maximal two-high line by its physical triangle relations."""

import gzip
import json
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, product

import numpy as np

import r24_anchor_verify as anchor
import r26_flat_combined_verify as sparse
import r26_flat_line_verify as line


@lru_cache(None)
def packings(high,triples,failed,chosen,t):
    """All quarter-integral packings of the remaining maximal-line inequalities."""
    inside = set(triples[chosen])
    outside = sorted(set(range(7))-inside)
    selected = [j for j in range(len(triples)) if j!=chosen]
    if not selected:
        return [(0,0,0)]
    incidence = np.array([[int(i in triples[j]) for i in range(7)] for j in selected])
    weights = np.asarray(list(product(range(5),repeat=len(selected))),dtype=np.int64)
    load = weights@incidence
    caps = np.asarray([int(4*t) if i in high else 4 for i in outside])
    feasible = (load[:,outside]<=caps).all(1)
    weights, load = weights[feasible], load[feasible]
    alpha = weights@np.asarray([int(failed[j]) for j in selected])
    gamma = weights.sum(1)-alpha-load[:,sorted(inside)].max(1)
    # The bound is alpha*(M-1/2)/4 + gamma*A/4.
    best = {}
    for a,g in zip(alpha,gamma):
        best[int(a)] = max(best.get(int(a),-100),int(g))
    kept, greatest = [], None
    for a,g in sorted(best.items(),reverse=True):
        if greatest is None or g>greatest:
            kept.append((-a,2*a,2*g))
            greatest = g
    return kept


def profiles(raw=None):
    if raw is None:
        raw = line.local_profiles(sparse.LOCAL,F(47,5),29650,True)
    certificates = json.loads(gzip.decompress(sparse.LOCAL.read_bytes()))
    order = json.loads((anchor.ROOT/'r24_flat_certificates.json').read_text())
    wide = json.loads((anchor.ROOT/'r25_signed_entry_certificates.json').read_text())
    order.update({k:v for k,v in wide.items() if k not in order})
    present = {key.split('/')[0] for key in certificates}
    group = anchor.linear_group()
    metadata = {key:[] for key in raw}
    seen = set()
    for label in order:
        if label not in present:
            continue
        basis = tuple(map(int,label.split(',')))
        lifted = [anchor.lift(s) for s in basis]
        for a,pairs,high in anchor.flags(basis,group):
            triples, failed = [], []
            for u,v in combinations(high,2):
                h = pairs[u][0]^pairs[v][0]
                other = next(i for i,e in enumerate(pairs) if h in e)
                triples.append((u,v,other))
                tests = [sum(1<<(x-1) for x in (b,c,b^c)) for b in pairs[u] for c in pairs[v]]
                failed.append(not any(all((s&w).bit_count()%2==0 for s in lifted) for w in tests))
            for j,triple in enumerate(triples):
                for t in line.TILTS:
                    key = '/'.join((label,str(a),','.join(map(str,high)),','.join(map(str,triple)),
                                    '1' if t==1 else '0.5'))
                    seen.add(key)
                    prices = [0] + [sum(z for i,z in row if 31<=i<31+len(triples) and failed[i-31])
                                    for row in certificates[key]]
                    packed = packings(tuple(high),tuple(triples),tuple(failed),j,t)
                    metadata[len(high)-2,t].append((failed[j],prices,packed))
    assert seen==set(certificates)
    output = {}
    for key,arr in raw.items():
        records = metadata[key]+[(False,[0],[(0,0,0)])]
        assert len(records)==len(arr)
        reject = np.asarray([x[0] for x in records])
        bonus = np.zeros(arr.shape[:-1],dtype=np.int64)
        packed = np.zeros((len(arr),max(len(x[2]) for x in records),3),dtype=np.int64)
        for i,(_,prices,pack) in enumerate(records):
            bonus[i,:len(prices)] = prices
            packed[i,:len(pack)] = pack
        output[key] = arr,reject,bonus,packed
    return output


def rectangle_deficits(data,m,n,a,b):
    """Exact simultaneous lower bounds for outside deficits, on the usual integer grid."""
    unit = line.COEFFICIENT_SCALE
    assert 0<=m<=n<=line.GRID and 0<=a<=b<=30*line.GRID
    boost = max(0,m-line.GRID//2-b)
    assert unit%line.MULTIPLIER_SCALE==0
    out = {}
    for key,(arr,reject,bonus,packed) in data.items():
        assert (line.GRID*int(np.abs(arr[:,:,0]).max())+n*int(np.abs(arr[:,:,1]).max())
                +b*int(np.abs(arr[:,:,2]).max())
                +boost*(unit//line.MULTIPLIER_SCALE)*int(bonus.max()))*8<2**62
        value = line.GRID*arr[:,:,0]+np.minimum(m*arr[:,:,1],n*arr[:,:,1])
        value += np.minimum(a*arr[:,:,2],b*arr[:,:,2])+bonus*boost*(unit//line.MULTIPLIER_SCALE)
        assert unit*int(np.abs(packed).max())*(line.GRID+n+b)<2**62
        add = line.GRID*packed[:,:,0]+np.minimum(m*packed[:,:,1],n*packed[:,:,1])
        add += np.minimum(a*packed[:,:,2],b*packed[:,:,2])
        keep = ~reject if b<m-line.GRID//2 else np.ones(len(arr),dtype=bool)
        lower = np.maximum(8*value.max(1),unit*add.max(1))
        out[key] = F(int(lower[keep].min()),8*line.GRID*unit)
    return out
