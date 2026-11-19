"""Rational head comparisons for the arbitrary-palette, weight-two exterior."""
import itertools
import json
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path

from r31_two_color_weight_two import plus, proof_dual

V = F(163, 400)
ARCHIVE = Path(__file__).with_suffix(".json")
THRESHOLDS = [F(2, 3)] + [F(m, 1000) for m in (668, 670, 672, 673, 675, 680, 685, 690, 695, 700)]
FORMS = [(1, 0), (1, 2), (1, 3), (3, 1)]


def system(t, forms, high_only=False):
    """Row right sides have two coefficients, for one and epsilon=1-p."""
    b = 2 * t - F(1, 2)
    e = list(itertools.combinations(range(4), 2))
    c_types = [1, 3, 5, 7]

    def cut(x, r):
        i, j = e[r]
        return (((x << 1) >> i) ^ ((x << 1) >> j)) & 1

    def effective_cut(x, r):
        return cut(x, r) if r < 6 else F(1, 2)

    def bit(u, mask):
        return (u & mask).bit_count() & 1

    trial = {x: e.index((bit(x >> 1, forms[0]), 2 + bit(x >> 1, forms[1])))
             for x in c_types}
    shift = next(2 * z for z in range(4) if bit(z, forms[0]) and not bit(z, forms[1]))
    rows = []

    def ub(row, intercept, slope=0):
        rows.append((row, F(intercept), F(slope)))

    def mass(keys):
        row = dict.fromkeys(keys, 1)
        ub(row, 1)
        ub(plus({}, row, -1), -1)

    pairs = [(y, y ^ 6) for y in range(4)]
    marginals = [[{} for _ in range(8)] for _ in range(8)]
    fail, exterior = {}, {}
    for y, z in pairs:
        mass(('f', y, r, s) for r in range(8) for s in range(8))
        for r, s in itertools.product(range(8), repeat=2):
            key = ('f', y, r, s)
            marginals[y][r][key] = 1
            marginals[z][s][key] = 1
            agreement, comparison = [], []
            for state, root in ((y, r), (z, s)):
                parity = cut(shift, root) if root < 6 else root - 6
                agreement.append(parity == state & 1)
                if root < 6:
                    differences = {cut(x, root) ^ cut(state, trial[x]) for x in c_types}
                    comparison.append(1 if differences == {0} else -1 if differences == {1} else 0)
                else:
                    comparison.append(0)
            fail[key] = F(2 - sum(agreement), 8)
            correct = comparison.count(1)
            pair_bound = 1 if correct == 2 else F(1, 2) if correct == 1 else 2 * (1 - b)
            if set(comparison) == {-1, 1} or (r == s and r < 6):
                pair_bound = 0
            term = {1: 1, -1: 1 - 2 * b, 0: 2 * (1 - b)}
            literal_bound = sum(term[v] for v, ok in zip(comparison, agreement) if ok) / F(2)
            exterior[key] = min(pair_bound, literal_bound) / F(4)
    ub(fail, F(3, 20))  # M >= 7/10.
    for x in range(8):
        mass(('g', x, j) for j in range(7))
    objective, signed = {}, {}
    for x in range(8):
        score = {}
        for y in range(8):
            w = ('w', x, y)
            objective[w] = F(1, 64)
            row = {}
            for r in range(8):
                row = plus(row, marginals[y][r], effective_cut(x, r))
            ub(plus({w: 1}, row, -1), 0)
            g = {('g', x, j): effective_cut(y, j) for j in range(7)}
            ub(plus({w: 1}, g, -1), 0)
            score[w] = F(1, 2)
            score = plus(score, row, -F(1, 4))
        signed[x] = score
    ub({('w', 0, 0): 1}, V)
    for x in range(0, 8, 2):
        if x < (x ^ shift):
            ub(plus(signed[x], signed[x ^ shift]), F(13, 10))
    u = {}
    for x in c_types:
        u = plus(u, signed[x], F(1, 4))
    ub({('g', x, trial[x]): -F(1, 4) for x in c_types}, -b, 1)
    ub(plus(u, exterior, -1), 0, F(13, 20))
    ub(plus({}, u, -1), -t, F(33, 20) if high_only else -F(1, 2))
    return objective, rows


def exact_line(obj, rows, dual):
    residual = dict(obj)
    constant, slope = F(0), F(0)
    for i, q in dual:
        q = F(q)
        assert 0 <= i < len(rows) and q >= 0
        row, a, b = rows[i]
        residual = plus(residual, row, -q)
        constant += q * a
        slope += q * b
    constant += sum(abs(q) if v[0] == 'w' else max(q, 0) for v, q in residual.items())
    return constant, slope


@lru_cache(maxsize=2)
def verified_lines(high_only=False):
    path = ARCHIVE.with_name("r31_star_palette_high_only.json") if high_only else ARCHIVE
    archive = json.loads(path.read_text())
    result, seen = {}, set()
    for t in THRESHOLDS:
        result[t] = []
        for forms in FORMS:
            k = repr((str(t), forms))
            obj, rows = system(t, forms, high_only)
            proof = archive[k]
            lines = [exact_line(obj, rows, dual) for dual in proof]
            assert all(z >= 0 for a, z in lines)
            assert min(a for a, z in lines) < F(3257, 8000)
            result[t].append(lines)
            seen.add(k)
    assert set(archive) == seen
    return result


def _cap(m, p, target, high_only):
    assert F(7, 10) <= m <= 1 and 0 <= p <= 1
    epsilon = 1 - p
    if target >= F(5, 8):
        return F(5, 8) + (1 - m / 2) * epsilon
    for t, shapes in verified_lines(high_only).items():
        hull = max(min(a + z * epsilon for a, z in lines) for lines in shapes)
        if 4 * hull - 1 <= target:
            return t + (1 - m / 2) * epsilon
    return None


def mean_cap(m, p, target):
    """Signed exterior mean ceiling if S > target, M >= m, high density >= p."""
    return _cap(m, p, target, False)


def high_only_cap(m, p, target):
    """Ceiling after assigning d at every low and retaining the signed highs."""
    return _cap(m, p, target, True)


if __name__ == '__main__':
    import sys
    if '--generate' in sys.argv:
        high_only = '--high-only' in sys.argv
        archive = {}
        for t in THRESHOLDS:
            for forms in FORMS:
                obj, rows = system(t, forms, high_only)
                # Keep only distinct price vectors for the two test densities.
                duals = []
                for epsilon in (F(0), F(1, 40)):
                    frozen = [(row, a + epsilon * z) for row, a, z in rows]
                    dual = proof_dual(obj, frozen)
                    if dual not in duals:
                        duals.append(dual)
                archive[repr((str(t), forms))] = duals
        path = ARCHIVE.with_name('r31_star_palette_high_only.json') if high_only else ARCHIVE
        path.write_text(json.dumps(archive, separators=(',', ':')) + '\n')
    lines = verified_lines()
    verified_lines(True)
    from r32_star_four_heads import FORMS as HEAD_FORMS, check as check_head
    for form in HEAD_FORMS:
        check_head(form)
    for t, shapes in lines.items():
        print(t, "W intercept", max(min(a for a, z in l) for l in shapes))
    for p in (F(1), F(99, 100), F(49, 50), F(19, 20), F(23, 25)):
        print("Density", p, "mean cap", mean_cap(F(4, 5), p, F(1257, 2000)),
              "high-only cap", high_only_cap(F(4, 5), p, F(1257, 2000)))
