"""Search for signed losses using just three auxiliary cuts.

A linear section on the whole physical space restricts to each of its
subspaces. The target equations may therefore use a short list of
cuts, even when they do not span the whole space. Every cycle used
in those equations must still annihilate the entire physical space.
"""

from random import Random

import polar


def _triples(cuts):
    """Try the smallest nonzero chart word first, then vary the span."""
    n = len(cuts)
    if n < 8:
        return
    # Addresses in increasing order list a binary subspace in basis order.
    for i in range(1, n.bit_length() - 2):
        yield [cuts[1], cuts[1 << i], cuts[2 << i]]
    if n == 8:
        return
    rng = Random(0)
    for trial in range(24):
        a = 1 if trial < 12 else rng.randrange(1, n)
        b, c = rng.sample(range(1, n), 2)
        if a not in (b, c, b ^ c):
            yield [cuts[a], cuts[b], cuts[c]]


def _groups(basis, cycles, need):
    pool, coeff = polar.equations(basis, cycles)
    if pool is None:
        return None
    words = polar.m.span(basis)
    choices = [(loss, i, d) for i, w in enumerate(words)
               for d, loss in polar.penalties(w)[1]]
    choices.sort(reverse=True)
    groups = []
    while need > 0:
        # Row proofs have two parts. The low bits index product equations.
        # A 15-bit block for each cut records its remaining target edges.
        pivots = pool.copy()
        for loss, i, d in choices:
            row, proof = polar.reduce(polar.term(i, d), pivots)
            proof ^= d << (len(coeff) + 15 * i)
            if row == 1:
                targets = proof >> len(coeff)
                points = [(v, a, e) for a, v in enumerate(words)
                          if (e := (targets >> (15 * a)) & 32767)]
                assert points
                equations = {}
                for j, (a, b, h, _) in enumerate(coeff):
                    if (proof >> j) & 1:
                        equations[a, b] = equations.get((a, b), 0) ^ h
                groups.append((loss, points, equations))
                # Losses can be added only on disjoint sets of target cuts.
                used = {a for _, a, _ in points}
                choices = [q for q in choices if q[1] not in used]
                need -= loss
                break
            if row:
                pivots[row.bit_length() - 1] = row, proof
        else:
            return None
    return groups


def search(address):
    """Return a uniform-price packet record or leave the usual search to run."""
    cuts = list(address)
    need = sum(polar.penalties(w)[0] for w in cuts)
    if need <= 0 or need > 6:
        return None
    _, cycles = polar.standard(cuts)
    best = result = None
    for basis in _triples(cuts):
        groups = _groups(basis, cycles, need)
        if groups is None:
            continue
        size = len(groups), sum(len(points) for _, points, _ in groups)
        if best is not None and size >= best:
            continue
        best = size
        groups.sort(key=lambda g: (-g[0], -len(g[1])))
        # Each edge participates in eight simplex characters.
        losses = tuple(8 * loss for loss, _, _ in groups)
        targets = [[(address[w], a, d) for w, a, d in points]
                   for _, points, _ in groups]
        equations = [eqs for _, _, eqs in groups]
        result = losses, [address[w] for w in basis], targets, equations, (1,) * 15
        if size <= ((need + 1) // 2, need + 1):
            break
    return result
