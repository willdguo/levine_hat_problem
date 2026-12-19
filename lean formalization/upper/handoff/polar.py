"""Generate parity witnesses consumed by Levine.LocalDoublePolarSum.

All searches run in Python with integers. Lean independently checks
each chosen equation, each parity loss and disjointness of the groups.
The Gaussian elimination and choice of basis affect only discovery.
"""

from collections import defaultdict
from functools import cache
from itertools import combinations, product

if __package__:
    from . import middle_rows as m
else:
    import middle_rows as m

SQUARES = [sum(1 << (v - 1) for v in c) for c in combinations(range(1, 16), 4)
           if c[0] ^ c[1] ^ c[2] ^ c[3] == 0]


def standard(cuts):
    """Return independent cut rows and a basis of the annihilator."""
    basis, pivots = [], []
    for v in cuts:
        assert 0 <= v < 32768
        for b, e in zip(basis, pivots, strict=True):
            if v >> e & 1:
                v ^= b
        if not v:
            continue
        e = (v & -v).bit_length() - 1
        basis = [x ^ v if x >> e & 1 else x for x in basis]
        basis.append(v)
        pivots.append(e)
    cycles = [1 << e | sum(1 << p for p, v in zip(pivots, basis, strict=True) if v >> e & 1)
              for e in range(15) if e not in pivots]
    return basis, cycles


def reduce(x, pool):
    """Leave bit zero, the constant, untouched even for a contradiction."""
    y, proof = 0, 0
    while x > 1:
        b = x.bit_length() - 1
        row = pool.get(b)
        if row is None:
            y |= 1 << b
            x ^= 1 << b
        else:
            x ^= row[0]
            proof ^= row[1]
    return y | x, proof


def equations(basis, cycles):
    # One endpoint variable per edge and basis row, plus the constant bit.
    coeff, pool = [], {}
    for i, j in combinations(range(len(basis)), 2):
        for mask in cycles:
            a, b = basis[i], basis[j]
            t = ((mask & a & b).bit_count() % 2
                 | (mask & b) << (1 + 15 * i) | (mask & a) << (1 + 15 * j))
            idx = len(coeff)
            coeff.append((i, j, mask, t))
            y, prior = reduce(t, pool)
            if y == 1:
                return None, coeff
            if y:
                pool[y.bit_length() - 1] = y, (1 << idx) ^ prior
    return pool, coeff


def term(v, mask):
    return sum(mask << (1 + 15 * i) for i in range(v.bit_length()) if v >> i & 1)


@cache
def penalties(c):
    """Find sets on which every character has even parity and every
    near-maximizer contains all four edges. Return the guaranteed losses.
    """
    hits = [c & t for t in m.SIMPLEX]
    peak = max(v.bit_count() for v in hits)
    forced = c
    for v in hits:
        if v.bit_count() == peak:
            forced &= v
    options = []
    if forced.bit_count() >= 4:
        for d in SQUARES:
            if forced & d == d:
                loss = min(2, peak - max(v.bit_count() for v in hits if v & d != d))
                options.append((d, loss))
    return peak - 6, options


def candidates(basis, cycles, cuts, triples=True):
    pool, _ = equations(basis, cycles)
    if pool is None:
        return None
    terms = defaultdict(list)
    for a, w in enumerate(cuts):
        for d, loss in penalties(w)[1]:
            signature, _ = reduce(term(a, d), pool)
            terms[signature].append((a, d, loss))

    def combos():
        # The sum of the reduced terms must be the constant one.
        for x in terms:
            if x & 1 and x ^ 1 in terms:
                yield from product(terms[x], terms[x ^ 1])
        if triples:
            for x, y in combinations(terms, 2):
                z = x ^ y ^ 1
                if z >= x or z >= y or z not in terms:
                    continue
                for a, b, c in product(terms[x], terms[y], terms[z]):
                    if a[0] ^ b[0] ^ c[0] and len({a[0], b[0], c[0]}) == 3:
                        yield a, b, c

    used, proofs = set(), []
    for group in combos():
        if any(a in used for a, _, _ in group):
            continue
        loss = min(x[2] for x in group)
        used.update(x[0] for x in group)
        proofs.append((loss, [(cuts[a], d) for a, d, _ in group]))
    return proofs


def probe(cuts, triples=False):
    """Return the unpaid excess over six per cut and conflict groups.
    The chart passes if the first component is nonpositive. None denotes
    an inconsistency of the endpoint equations (nongraphic).
    """
    basis, cycles = standard(cuts)
    words = m.span(basis)
    goal = sum(penalties(w)[0] for w in words)
    if goal <= 0:
        return goal, []
    offers = candidates(basis, cycles, words, triples)
    if offers is None:
        return None
    selected = []
    for loss, terms in sorted(offers, key=lambda t: -t[0]):
        goal -= loss
        selected.append((loss, terms))
        if goal <= 0:
            break
    return goal, selected


def cert(rows, goals, cycles):
    pool, coeff = equations(rows, cycles)
    target = sum(d << (1 + 15 * i) for i, d in enumerate(goals))
    if pool is None:
        return None
    residual, proof = reduce(target, pool)
    if residual != 1:
        return None
    matrices = defaultdict(int)
    for idx, (i, j, mask, _) in enumerate(coeff):
        if proof >> idx & 1:
            matrices[i, j] ^= mask
    out = [(i, j, v) for (i, j), v in sorted(matrices.items()) if v]
    assert out
    return out


def compress(cuts, group):
    """Try to remove auxiliary rows, recomputing the contradiction
    in terms of the actual critical cuts rather than their coordinates.
    """
    basis, cycles = standard(cuts)
    active = [c for c, _ in group]
    targets = [d for _, d in group]
    extra = [c for c in basis if c not in active]
    trial = cert(active, targets, cycles)
    if trial:
        return active, trial
    for c in extra:
        trial = cert(active + [c], targets, cycles)
        if trial:
            return active + [c], trial
    for c in list(extra):
        if cert(active + [v for v in extra if c != v], targets, cycles):
            extra.remove(c)
    rows = active + extra
    eq = cert(rows, targets, cycles)
    assert eq
    return rows, eq


def groups(words, mask, selected=None):
    """Lean list literal for the given physical membership mask, or None.
    The full chart words must be in Lean address order. Supply selected
    groups from a previous probe to avoid repeating the search.
    """
    address = {int(w): i for i, w in enumerate(words) if mask >> i & 1}
    if selected is None:
        report = probe(address)
        if report and report[0] > 0:
            report = probe(address, True)
        if report is None or report[0] > 0:
            return None
        selected = report[1]
    out = []
    for loss, group in selected:
        rows, eq = compress(address, group)
        ids = [address[c] for c in rows]
        targets = [d for _, d in group] + [0] * (len(rows) - len(group))
        support = sum(1 << i for i in set(ids[:len(group)]))
        eqs = ", ".join(f"⟨{a}, {b}, {h}⟩" for a, b, h in eq)
        out.append(f"⟨{len(rows)}, !{ids}, !{targets}, [{eqs}], {loss}, {hex(support)}⟩")
    return "[" + ",\n    ".join(out) + "]"
