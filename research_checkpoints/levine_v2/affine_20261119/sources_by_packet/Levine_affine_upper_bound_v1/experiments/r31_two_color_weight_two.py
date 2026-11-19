"""Exact conditional-head comparison for two high thirds at a weight-two normal."""
import itertools
import json
from fractions import Fraction as F
from pathlib import Path

ARCHIVE = Path(__file__).with_suffix(".json")
V = F(163, 400)
TARGET = F(13, 32)  # W=13/32 is S=5/8.


def plus(left, right, weight=1):
    result = dict(left)
    for key, value in right.items():
        new = result.get(key, 0) + weight * value
        if new:
            result[key] = new
        elif key in result:
            del result[key]
    return result


def system(labels, phase, density, endpoint, residual):
    """Two strong sectors among L,T,LT. Each literal head's first bit is zero."""
    size = max(labels) + 1
    nx = 1 << (size - 1)
    xs, ys = range(nx), range(8)
    edges = list(itertools.combinations(range(size), 2))
    head = list(itertools.combinations(range(4), 2))
    outside = len(edges)

    def cut(mask, edge):
        i, j = edge
        return (((mask << 1) >> i) ^ ((mask << 1) >> j)) & 1

    def conditional(mask, edge, known):
        return cut(mask, known[edge]) if edge < len(known) else F(1, 2)

    rows = []

    def inequality(values, rhs):
        rows.append((values, F(rhs)))

    def probability(keys):
        values = dict.fromkeys(keys, 1)
        inequality(values, 1)
        inequality({k: -v for k, v in values.items()}, -1)

    for y in ys:
        probability(('f', y, i) for i in range(outside + 1))
    for x in xs:
        probability(('g', x, i) for i in range(7))
    signed = [{}, {}]
    objective = {}
    for x in xs:
        sector = x & 1
        for y in ys:
            w = ('w', x, y)
            objective[w] = F(1, 8 * nx)
            rf = {('f', y, i): conditional(x, i, edges) for i in range(outside + 1)}
            rg = {('g', x, i): conditional(y, i, head) for i in range(7)}
            inequality(plus({w: 1}, rf, -1), 0)
            inequality(plus({w: 1}, rg, -1), 0)
            signed[sector][w] = F(1, nx)
            signed[sector] = plus(signed[sector], rf, -F(1, 2 * nx))
    inequality({('w', 0, 0): 1}, V)
    inequality(signed[0], F(5, 8))
    # All highs in the selected two classes have one endpoint of each kind.
    known = [i for i, (j, k) in enumerate(head) if j < 2 <= k]
    inequality({('g', x, i): -F(2, nx) for x in xs if x & 1 for i in known}, -density)

    shift = sum(1 << (l - 1) for l in set(labels[1:]) if l >= 2)
    failure = {('f', y, i): F(1, 8) for y in ys for i, edge in enumerate(edges)
               if cut(shift, edge) != y & 1}
    inequality(failure, F(1, 8))

    # In the 00 sector the row normal is the only nonzero constant on C.
    p = endpoint
    e = 1 - p
    beta_sum = {('f', 0, 0): -F(1, 8), ('f', 6, 0): (2 * p - 1) / 8}
    constant = e / 4 + F(1, 8)  # one of L,T,LT is weak
    for j, label in enumerate(labels):
        if label < 0:
            continue
        jbit, tbit = divmod(j + 1, 2)
        beta = {}
        for y in ys:
            if (y & 1) != jbit or (((y >> 1) ^ (y >> 2)) & 1) != tbit:
                continue
            sign = (-1) ** (((y >> 1) & 1) ^ phase[j])
            beta['f', y, edges.index((0, label))] = F(sign, 8)
            beta['f', y, edges.index((1, label))] = -F(sign, 8)
        inequality(plus({}, beta, -1), -F(1, 8))
        beta_sum = plus(beta_sum, beta, 2 * p - 1)
        constant += e / 4
    inequality(plus(signed[1], beta_sum, -1), constant + residual * e)
    return objective, rows


def families():
    patterns = [(-1, 2, 2), (-1, 2, 3), (2, -1, 3), (2, 3, -1)]
    for labels in patterns:
        choices = [[0] if l < 0 else [0, 1] for l in labels]
        for phase in itertools.product(*choices):
            for density, residual in ((F(97, 100), F(5, 8)), (F(991, 1000), F(1))):
                for endpoint in (density, F(1)):
                    key = repr((labels, phase, str(density), str(endpoint)))
                    yield key, system(labels, phase, density, endpoint, residual)


def proof_dual(obj, rows):
    from scipy.optimize import linprog
    import numpy as np
    keys = sorted(set(obj).union(*(row for row, _ in rows)))
    ix = {key: i for i, key in enumerate(keys)}
    table = np.zeros((len(rows), len(ix)))
    for i, (row, _) in enumerate(rows):
        for v, q in row.items():
            table[i, ix[v]] = float(q)
    res = linprog([-float(obj.get(v, 0)) for v in keys], A_ub=table,
                  b_ub=[float(q) for _, q in rows],
                  bounds=[(-1, 1) if v[0] == 'w' else (0, 1) for v in keys])
    assert res.success
    return [[i, str(F(-float(q)).limit_denominator(100000))]
            for i, q in enumerate(res.ineqlin.marginals) if q < -1e-10]


def verify(obj, rows, dual):
    rem = dict(obj)
    upper = F(0)
    for i, value in dual:
        q = F(value)
        assert 0 <= i < len(rows) and q >= 0
        row, rhs = rows[i]
        rem = plus(rem, row, -q)
        upper += q * rhs
    # Frequencies are in [0,1]; each signed conditional W is in [-1,1].
    upper += sum(abs(q) if key[0] == 'w' else max(0, q) for key, q in rem.items())
    assert upper <= TARGET, (upper, TARGET)
    return upper


if __name__ == '__main__':
    import sys
    renew = '--generate' in sys.argv
    stored = {} if renew else json.loads(ARCHIVE.read_text())
    seen, bounds = set(), []
    for key, (objective, rows) in families():
        if renew:
            stored[key] = proof_dual(objective, rows)
        bounds.append(verify(objective, rows, stored[key]))
        seen.add(key)
    assert seen == set(stored)
    if renew:
        ARCHIVE.write_text(json.dumps(stored, separators=(',', ':')) + '\n')
    print(f"Verified {len(bounds)} exact two-color head bounds; maximum W = {max(bounds)}.")
