"""Signed four-high certificates for the two exceptional dense flags."""

from fractions import Fraction as F
from math import lcm
from pathlib import Path
import json

import numpy as np

from r24_anchor_verify import linear_group, stabilizer
from r24_flat_verify import lift, span, SIMPLEX
from r24_signed_rank4 import graphs, root_patterns


ROOT = Path(__file__).resolve().parent
POSITIONS = range(1, 16)
BITS = 1 << np.arange(15, dtype=np.int32)
ANCHOR = 2
KERNEL = 8
CASES = {(3, 5, 88): (1237, 145), (1, 2, 92): (1271, 420)}
REGIMES = (
    (F(5,16), F(39,50), F(81,100), F(16,25)),
    (F(11,32), F(4,5), F(863,1000), F(16,25)),
    (F(1,4), F(31,40), F(173,200), F(641,1000)),
    (F(3,8), F(31,40), F(173,200), F(641,1000)),
)


def constraints(lower, upper, anchor_position=ANCHOR, kernel=KERNEL):
    units = np.eye(15, dtype=np.int64)
    anchor = units[anchor_position-1]
    normals = [*list(units - anchor), -anchor, anchor]
    rhs = [F(0)]*15 + [-lower, upper]
    pairs = [(v, v ^ anchor_position) for v in POSITIONS if v < (v ^ anchor_position)]
    for j, (v, w) in enumerate(pairs):
        sign = -1 if (v & kernel).bit_count() % 2 else 1
        normals.append(sign*(anchor + units[v-1] + units[w-1]))
        rhs.append(2*sign)
    return np.array(normals), rhs


def orientation_classes():
    gauges = np.array(SIMPLEX + [32767 ^ w for w in SIMPLEX], dtype=np.int32)
    classes = np.full(32768, -1, dtype=np.int32)
    reps = []
    for w in range(32768):
        if classes[w] == -1:
            classes[w ^ gauges] = len(reps)
            reps.append(w)
    assert len(reps) == 1024
    return np.array(reps, dtype=np.int32), classes


def graph_representatives(basis, words, word_index, group, *, anchor=ANCHOR, kernel=KERNEL, expected=None):
    fixed = [g for g in stabilizer(group, basis) if g[anchor] == anchor and
             all((int(g[v]) & kernel).bit_count() % 2 == (v & kernel).bit_count() % 2
                 for v in POSITIONS)]
    action = np.array([[sum(1 << (int(g[v])-1) for v in POSITIONS if w & (1 << (v-1)))
                        for w in words] for g in fixed], dtype=np.int32)
    seen = set()
    total = classes = 0
    for edges in graphs(basis):
        total += 1
        n = max(max(e) for e in edges) + 1
        stars = [sum(1 << i for i,e in enumerate(edges) if v in e) for v in range(n)]
        key = tuple(sorted(stars))
        if key in seen:
            continue
        images = action[:, [word_index[w] for w in stars]]
        images.sort(axis=1)
        seen.update(map(tuple, images.tolist()))
        classes += 1
        yield edges
    assert (total, classes) == (CASES[basis] if expected is None else expected) and len(seen) == total


def signed_supports(words, reps, tilt, lower, upper, duals, *, anchor=ANCHOR, kernel=KERNEL):
    # One root-pattern table per absolute linear cut and orientation gauge.
    masks = (np.array(words)[:,None] >> np.arange(15)) & 1
    walsh = 1 - 2*((np.array(SIMPLEX)[:,None] >> np.arange(15)) & 1)
    roots = root_patterns().astype(np.int64)
    abs_roots = np.abs(roots)
    matches = [np.all(1-2*abs_roots == row, axis=1) for row in walsh]
    assert all(np.any(m) for m in matches)
    orientations = 1-2*((reps[:,None] >> np.arange(15)) & 1)
    weights = [3-6*tilt if (v & kernel).bit_count() % 2 else F(4) for v in POSITIONS]
    objective = list(weights)
    weights[anchor-1] = F(0)  # the auxiliary anchor has no signed penalty
    objective[anchor-1] = 12*tilt
    scale = lcm(*(w.denominator for w in weights))
    int_weights = np.array([int(scale*w) for w in weights], dtype=np.int64)
    minimum = np.empty((len(words), len(reps), 16), dtype=np.int64)
    for i, cut in enumerate(masks):
        weighted_cut = cut*int_weights
        # Twice the weighted negative-product count is the absolute overlap
        # minus the signed inner product between the two roots.
        both = abs_roots @ weighted_cut
        signed = (orientations*weighted_cut) @ roots.T
        assert np.all((both-signed) % 2 == 0)
        negative = (both-signed)//2
        for j, same_mask in enumerate(matches):
            minimum[i,:,j] = negative[:,same_mask].min(axis=1)
    parity = (1-2*masks[:,None,:])*walsh[None,:,:]
    normals, rhs = constraints(lower,upper,anchor,kernel)
    tables = []
    for sparse in duals:
        dual = [F(0)]*len(rhs)
        for i,z in sparse.items():
            dual[int(i)] = F(z)
        assert min(dual) >= 0
        vector = objective - np.array(dual, dtype=object) @ normals
        den = lcm(scale, *(v.denominator for v in vector))
        ints = np.array([int(den*v) for v in vector], dtype=np.int64)
        assert den*1000 + sum(abs(int(x)) for x in ints) < 2**42
        table = ((parity @ ints)[:,None,:] - 8*(den//scale)*minimum).max(axis=2)
        offset = 24*tilt + sum(z*b for z,b in zip(dual,rhs))
        tables.append((table, den, offset))
    return tables


def verify_regimes(regimes, cert):
    group = linear_group()
    reps, orientations = orientation_classes()
    for basis, counts in CASES.items():
        words = sorted(lift(k)^d for k in span(basis) for d in SIMPLEX)
        word_index = {w:i for i,w in enumerate(words)}
        key = ','.join(map(str,basis))
        tables = [(bound, signed_supports(words,reps,tilt,lo,hi,cert[key][str(tilt)]))
                  for tilt,lo,hi,bound in regimes]
        for edges in graph_representatives(basis,words,word_index,group):
            n = max(max(e) for e in edges) + 1
            # Global sign negation of Y is absorbed by swapping the root endpoints.
            y = (np.arange(1 << (n-1))[:,None] >> (np.arange(n)-1).clip(min=0)) & 1
            y[:,0] = 0
            e = np.array(edges)
            cut = y[:,e[:,0]] ^ y[:,e[:,1]]
            cut_ids = np.array([word_index[int(w)] for w in cut @ BITS])
            initial_orientation = (cut * y[:,e[:,0]]) @ BITS
            gauge = orientations[initial_orientation[:,None] ^ reps[None,:]]
            for bound, family in tables:
                passed = np.zeros(len(reps),dtype=bool)
                for table,den,offset in family:
                    # For each orientation, a single dual covers the complete M interval.
                    limit = (48*bound - offset)*den*len(y)
                    total = table[cut_ids[:,None],gauge].sum(axis=0, dtype=np.int64)
                    passed |= total <= limit.numerator // limit.denominator
                assert np.all(passed), (basis, edges, bound, np.flatnonzero(~passed))
        print(f'Checked {counts[0]} physical covers in {counts[1]} classes for {basis}.')


def main():
    cert = json.loads((ROOT / 'r25_signed_dense_certificates.json').read_text())
    verify_regimes(REGIMES, cert)
    print('Four-high signed bounds verified at both fixed tilts and rectangle endpoints.')


if __name__ == '__main__':
    main()
