"""High-pair triangle graphs in the unrestricted four-point affine sampler."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, permutations, product
from pathlib import Path
import json

from r24_flat_verify import lift, physical
from r25_signed_dense_four_catalogue import four_high_orbits
from r26_dense_four_central import CRITICAL
from r26_dense_kernel_type import inner_type
from r26_half_anchor_declare import tasks

STORE = Path(__file__).with_suffix('.json')
PAIRS = {k: tuple(combinations(range(k), 2)) for k in (2, 3, 4)}


def canonical(k, edges):
    return min(sum(1 << bit for bit, (i, j) in enumerate(PAIRS[k])
                   if tuple(sorted((order[i], order[j]))) in edges)
               for order in permutations(range(k)))


SHAPES = tuple((k, word) for k in PAIRS for word in sorted({
    canonical(k, {edge for bit, edge in enumerate(PAIRS[k]) if word >> bit & 1})
    for word in range(1 << len(PAIRS[k]))}))
assert len(SHAPES) == 17


@lru_cache(None)
def features(k, word):
    edges = {edge for bit, edge in enumerate(PAIRS[k]) if word >> bit & 1}
    missing = set(PAIRS[k])-edges
    degrees = [sum(i in edge for edge in edges) for i in range(k)]
    triangles = sum(all(edge in edges for edge in combinations(triple, 2))
                    for triple in combinations(range(k), 3))
    parallel = sum(set(a).isdisjoint(b) for a, b in combinations(edges, 2))
    wedges = sum(d*(d-1)//2 for d in degrees)
    return len(edges), parallel, wedges, triangles, missing


def shape(basis, pairs, chosen):
    edges = set()
    lifted = [lift(x) for x in basis]
    for i, j in PAIRS[len(chosen)]:
        for x, y in product(pairs[chosen[i]], pairs[chosen[j]]):
            relation = sum(1 << (z-1) for z in (x, y, x ^ y))
            if all((word & relation).bit_count() % 2 == 0 for word in lifted):
                edges.add((i, j))
                break
    return canonical(len(chosen), edges)


@lru_cache(None)
def packing(k, word, kernel_budget):
    """Quarter-integral packings of failed pairs with unit budget at each high."""
    failed = sorted(features(k, word)[4])
    best = 0
    for weights in product(range(5), repeat=len(failed)):
        total = sum(weights)
        if total <= best:
            continue
        if any(sum(w for w, e in zip(weights, failed) if i in e) > 4 for i in range(k)):
            continue
        if any(sum(w for w, (i, j) in zip(weights, failed) if i ^ j == r) > 4*kernel_budget
               for r in (1, 2, 3)):
            continue
        best = total
    return F(best, 4)


@lru_cache(None)
def catalogue():
    out = {}
    for kernel, k, word, case, _ in json.loads(STORE.read_text()):
        out.setdefault((kernel, k, word), set()).add(case)
    return out


@lru_cache(None)
def cases(types, k, word):
    return set().union(*(catalogue().get((kind, k, word), set()) for kind in types))


def verify():
    counts = Counter()
    for basis, anchor, normal, pairs, high, _, case in tasks():
        counts[inner_type(basis, anchor, normal), len(high), shape(basis, pairs, high), case] += 1
    pairs = [(v, v+1) for v in range(2, 16, 2)]
    for basis, case in four_high_orbits():
        if physical(basis):
            counts[inner_type(basis, 1, 8), 4, shape(basis, pairs, (3, 4, 5, 6)),
                   'critical' if basis in CRITICAL else case] += 1
    assert [[*key, value] for key, value in sorted(counts.items())] == json.loads(STORE.read_text())
    assert [sum(n for key, n in counts.items() if key[1] == k) for k in (2, 3, 4)] == [2230, 497, 819]
    assert cases((3855,), 4, 30) == {'critical'}
    assert all(word == 30 for (_, k, word, cls) in counts if k == 4 and cls == 'critical')
    return sum(counts.values())


if __name__ == '__main__':
    print('Verified', verify(), 'physical and marked graph records.')
