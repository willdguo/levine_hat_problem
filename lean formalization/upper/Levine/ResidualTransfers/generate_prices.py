"""Recompute the uncompressed witnesses used in the missing book price ledgers.

Run `python3 generate_prices.py ROW` using Python 3.11, NumPy and Numba.
The only input is BookPairCatalogue.lean. The JSON emitted on stdout lists the
prices, ceilings, split points and exceptional prefixes. Lean multiplies each JSON
ceiling by 128 to obtain the corresponding numerical ticket ceiling. Lean verifies the
packed records independently, including every proposed index and every price.
"""
import argparse
from functools import cache
import json
from pathlib import Path
import re
import numpy as np
from numba import njit
catalogue = Path(__file__).resolve().parents[1] / 'BookPairCatalogue.lean'
packets = [int(x, 16) for x in re.findall('0x[0-9a-f]+', catalogue.read_text())]

def fields(index):
    packet = packets[index // 16] >> (250 * (index % 16))

    def unpack(start, bits, count):
        mask = (1 << bits) - 1
        return [(packet >> (start + bits * j)) & mask for j in range(count)]

    left = unpack(6, 5, 16), unpack(86, 6, 7)
    right = unpack(128, 5, 16), unpack(208, 6, 7)
    return (packet & 15) + 1, (packet >> 4) & 3, left, right


char = np.array([[(-1) ** ((r & j).bit_count() % 2) for j in range(16)] for r in range(16)], dtype=np.int16)

def matrix(i):
    """Return the raw score of each hat at the 32 states and their eight signs."""
    n, a, left, right = fields(i)
    left_labels = np.arange(32) % 16
    right_labels = left_labels ^ (a + 1) * (np.arange(32) // 16)
    vals = np.zeros((32, n), np.int16)
    for label, vertices, weights in [(left_labels, *left), (right_labels, *right)]:
        for t, w in enumerate(weights, 1):
            direction = (t & 1) + 2 * (t & 6)
            for b in range(2):
                amt = w * char[label, direction ^ 6 * b]
                vals[:, vertices[1 - b]] += amt
                vals[:, vertices[2 * t + b]] -= amt
    slots = np.where(char[a + 1] == 1)[0]
    signs = char[np.ix_(left_labels, slots)] * np.where(left_labels == right_labels, 1, -1)[:, None]
    return (vals, signs)
unit = 8192
target = 1536 * unit

def endpoint_type(k, a, b):
    if a >= k and b >= k:
        return k, k + 1
    return min(a, k), min(b, k)

def endpoint_order(n):
    return [(a, b) for a in range(n + 1) for b in range(n + 2 if a == n else n + 1) if a != b]

@njit
def best_price(raw_scores, signs, terms, m):
    """Minimize the exact integral cap over integer prices from 2 to 128.

    The support is a maximum of affine functions of the price, hence convex.
    The sum for one word uses only the best score in each observed sign class.
    """
    core_word_count = len(raw_scores)
    pattern = signs.shape[0]
    offset = np.empty((1 << m, pattern), np.int16)
    for x in range(1 << m):
        for r in range(pattern):
            z = 0
            for t in range(len(terms)):
                u, i, j = terms[t]
                z += 96 * ((x >> i & 1) - (x >> j & 1)) * signs[r, t]
            offset[x, r] = z

    def at(p):
        total = 0
        for x in range(1 << m):
            b = p * int(raw_scores[x & (core_word_count - 1), 0]) + int(offset[x, 0])
            for s in range(1, pattern):
                b = max(b, p * int(raw_scores[x & core_word_count - 1, s]) + int(offset[x, s]))
            total += b
        return (5 * total - 1344 * p * (1 << m)) * 8192
    lo = 2
    hi = 128
    while lo + 1 < hi:
        mid = (lo + hi) // 2
        if at(mid) <= at(mid + 1):
            hi = mid
        else:
            lo = mid + 1
    a = at(lo)
    b = at(hi)
    return ((min(a, b) + (1 << m) - 1) // (1 << m), lo if a <= b else hi)

class Ledger:

    def __init__(self, j):
        self.index = j
        self.coef, self.state_signs = matrix(j)
        self.n = self.coef.shape[1]
        n = self.n
        x = np.arange(1 << n)[:, None] >> np.arange(n) & 1
        self.raw_scores = (x @ self.coef.T).astype(np.int16)
        self.tickets = {}
        self.next_slot = {}
        self.projections = {}

    def cap(self, g):
        g = tuple(g)
        if g not in self.tickets:
            slots = tuple((t[0] for t in g))
            if slots not in self.projections:
                s = self.state_signs[:, slots]
                signs, indices = np.unique(s, axis=0, return_inverse=True)
                vals = np.stack([self.raw_scores[:, indices == i].max(1) for i in range(len(signs))], 1)
                self.projections[slots] = (vals, np.ascontiguousarray(signs))
            m = max([self.n] + [1 + max(i, j) for u, i, j in g])
            self.tickets[g] = best_price(*self.projections[slots], np.array(g, dtype=np.int32), m)
        return self.tickets[g][0]

    def compute_singletons(self):
        n = self.n
        self.rank = []
        self.high = []
        for u in range(8):
            ranks = sorted(endpoint_order(n), key=lambda e: -self.cap(((u, *e),)))
            self.rank.append(ranks)
            self.high.append(self.cap(((u, *ranks[0]),)))
        return self.high

def steps(n):
    return [(a, b, max(n, a + 1, b + 1)) for a, b in endpoint_order(n)]

@cache
def expand(n, m, edge):
    return [(a, b, c) for a, b, c in steps(m) if endpoint_type(n, a, b) == edge]

class WitnessSearch(Ledger):
    """Optimize disjoint pair budgets, then visit only the unresolved prefixes."""

    def joint_bound(self, group, single):
        if max((max(a, b) for _, a, b in group)) >= 16:
            return single
        return max(-2097152, self.cap(group))

    def build(self):
        n = self.n
        self.compute_singletons()
        high = self.high
        self.pair = {}
        for u in range(8):
            for v in range(u + 1, 8):
                best = -10 ** 15
                for e in self.rank[u]:
                    cu = self.cap(((u, *e),))
                    if cu + high[v] <= best:
                        break
                    for f in self.rank[v]:
                        cheap = cu + self.cap(((v, *f),))
                        if cheap <= best:
                            break
                        for a, b, m in expand(n, n, e):
                            for c, d, _ in expand(n, m, f):
                                group = ((u, a, b), (v, c, d))
                                best = max(best, min(self.joint_bound(group, cheap), cheap))
                self.pair[u, v] = best

        @cache
        def tail(mask):
            if not mask:
                return (0, [])
            u = (mask & -mask).bit_length() - 1
            rest = mask ^ (1 << u)
            singleton_cap, singleton_plan = tail(rest)
            candidates = [(high[u] + singleton_cap, [u + 1] + singleton_plan)]
            for v in range(u + 1, 8):
                if mask >> v & 1:
                    sub = tail(rest ^ (1 << v))
                    candidates.append((self.pair[u, v] + sub[0], [9 + 8 * u + v] + sub[1]))
            return min(candidates)
        self.tails = [tail(i) for i in range(256)]
        needed = {g for g in self.tickets if len(g) == 1}
        direct = tail(255)[0] <= target
        pairs = {divmod(b - 9, 8) for _, blocks in self.tails for b in blocks if b > 8}
        if direct:
            pairs = {divmod(b - 9, 8) for b in tail(255)[1] if b > 8}
        for g in self.tickets:
            if len(g) != 2:
                continue
            (u, a, b), (v, i, j) = g
            single_u = self.cap(((u, *endpoint_type(n, a, b)),))
            single_v = self.cap(((v, *endpoint_type(n, i, j)),))
            if (u, v) in pairs and single_u + single_v > self.pair[u, v]:
                needed.add(g)
        self.pairs = pairs

        def visit(pre, remain, spent, m):
            if spent + tail(remain)[0] <= target:
                return
            assert remain, (self.index, pre, 'over', spent)
            choice = []
            for u in range(8):
                if not remain >> u & 1:
                    continue
                rest = remain ^ 1 << u
                threshold = target - tail(rest)[0] - spent
                options = [e for e in self.rank[u] if self.cap(((u, *e),)) > threshold]
                choice.append((len(options), -threshold, u, rest, options))
            _, _, u, rest, opts = min(choice)
            self.next_slot[pre] = u
            for e in opts:
                for a, b, c in expand(n, m, e):
                    g = pre + ((u, a, b),)
                    if c > 16:
                        raise ValueError(('too wide', c, pre))
                    cap = self.cap(g)
                    needed.add(g)
                    visit(g, rest, cap, c)
        if not direct:
            visit((), 255, 0, n)
        self.tickets = {g: (max(-2097152, c), p) for g, (c, p) in self.tickets.items() if g in needed}
        return self

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('row', type=int, help='a diagram index with a generated ResidualTransfers ledger')
    index = parser.parse_args().row
    if not (catalogue.parent / 'ResidualTransfers' / f'Data{index:04d}.lean').is_file():
        parser.error('no generated ledger for this index')
    result = WitnessSearch(index).build()
    tails = list(result.tails)
    if tails[255][0] <= target:
        for mask in range(255):
            slots = [u for u in range(8) if mask >> u & 1]
            tails[mask] = (sum((result.high[u] for u in slots)), [u + 1 for u in slots])
    out = {
        'row': index,
        'count': result.n,
        'root': result.next_slot.get((), 0),
        'high': result.high,
        'pairs': [(u, v, result.pair[u, v]) for u, v in sorted(result.pairs)],
        'tails': tails,
        'tickets': [(g, c, p, result.next_slot.get(g, 0))
                    for g, (c, p) in result.tickets.items()],
    }
    print(json.dumps(out, separators=(',', ':')))
if __name__ == '__main__':
    main()
