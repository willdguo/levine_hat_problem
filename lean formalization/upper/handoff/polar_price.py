"""Propose weighted linear-section parity proofs for individual masks."""

from functools import cache

if __package__:
    from . import middle_rows as m, polar, polar_linear
    from .signed_hints import SIGNED
else:
    import middle_rows as m
    import polar
    import polar_linear
    from signed_hints import SIGNED


# A small set of prices sufficient for the remaining parity exceptions.
PRICES = [
    (1, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 1, 1),
    (1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0),
    (1, 0, 1, 0, 1, 0, 1, 1, 0, 1, 0, 1, 0, 1, 0),
    (1, 0, 1, 1, 0, 1, 0, 0, 1, 0, 1, 1, 0, 1, 0),
    (1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0),
    (1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1),
    (6, 3, 3, 1, 3, 6, 0, 2, 0, 3, 1, 3, 3, 0, 0),
    (36, 6, 7, 0, 27, 17, 21, 21, 17, 27, 0, 7, 0, 0, 0),
]


@cache
def edges(weights):
    assert len(weights) == 15 and all(0 <= w < 65536 for w in weights)
    costs = [sum(w for w, v in zip(weights, m.SIMPLEX[1:], strict=True) if v >> j & 1)
             for j in range(15)]
    scores = [0]
    for cost in costs:
        scores += [v + cost for v in scores]
    return costs, scores


@cache
def losses(weights, word):
    costs, scores = edges(weights)
    hits = [word & t for t in m.SIMPLEX]
    top = max(scores[h] for h in hits)
    forced = word
    for h in hits:
        if scores[h] == top:
            forced &= h
    options = []
    for d in polar.SQUARES:
        if forced & d != d:
            continue
        omission = top - max(scores[h] for h in hits if h & d != d)
        wrong = min(2 * costs[j] for j in range(15) if d >> j & 1)
        if wrong > 0:
            options.append((d, min(omission, wrong)))
    return top, options


def ticket(words, mask):
    """Return Lean literals for a weighted certificate and linear groups."""
    standard = _ticket(words, mask, PRICES)
    if standard is not None:
        return standard
    # For chart 4/307, fixing a collection of disjoint parity
    # contradictions makes the search for helpful prices linear. The
    # resulting integers are just hints. Check the actual losses again.
    found = _ticket(words, mask, [(19, 4, 6, 4, 6, 19, 13, 0, 8, 6, 0, 12, 0, 6, 0)])
    if found is not None:
        return found
    # Relabeling the edge coordinates transports the prices. Choosing
    # the basis among cuts missing the first edge first also changes
    # which disjoint groups the greedy elimination finds.
    mirror = (19, 6, 0, 12, 0, 19, 13, 0, 8, 4, 6, 4, 6, 6, 0)
    found = _ticket(words, mask, [mirror], even_first=True)
    if found is not None:
        return found
    # The final exception in chart 4/194 admits this price. Recompute
    # the disjoint parity groups and the score for the supplied mask.
    found = _ticket(words, mask, [(0, 4, 1, 4, 1, 1, 0, 1, 0, 4, 1, 4, 1, 1, 0)])
    if found is not None:
        return found
    basis, _ = polar.standard([int(w) for i, w in enumerate(words) if mask >> i & 1])
    hint = SIGNED.get(tuple(basis))
    if hint is None:
        return None
    weights, order = hint
    return _ticket(words, mask, [weights], first=[basis[i] for i in order])


def _ticket(words, mask, candidates, even_first=False, first=()):
    words = list(map(int, words))
    subset = [w for i, w in enumerate(words) if mask >> i & 1]
    if even_first:
        subset.sort(key=lambda w: w & 1)
    if first:
        # Only the elimination order changes. Keep every cut exactly once.
        assert len(set(first)) == len(first) and set(first) <= set(subset)
        subset = list(first) + [w for w in subset if w not in first]
    best = None
    for weights in candidates:
        def penalty(w):
            return losses(weights, w)
        excess = 5 * sum(penalty(w)[0] for w in subset) - 16 * sum(weights) * len(subset)
        answer = polar_linear.extend(subset, [], (excess + 4) // 5, penalty)
        if answer is None or answer[0] > 0:
            continue
        groups = polar_linear.group_entries(words, mask, answer[1])
        if best is not None and len(",\n    ".join(best[1])) <= len(",\n    ".join(groups)):
            continue
        upper = [penalty(w)[0] for w in words]
        assert all(0 <= a < 1 << 31 for a in upper)
        prices = sum(w << (16 * i) for i, w in enumerate(weights))
        packed = sum(z << (32 * i) for i, z in enumerate(upper))
        best = f"⟨{hex(prices)}, {hex(packed)}⟩", groups
    return best
