"""Projection hints for five-dimensional cuts, shared across a page of lifts.

A pivot is an edge e and a coordinate j where its column has a one.
Quotienting by that column contracts the corresponding edge. Parallel
edges can become zero columns, so the projected roster allows zero.
"""
from functools import lru_cache

import numpy as np

from full_walsh import possible


def coordinates(words, ss, page=0):
    """Affine low columns and fixed high bits in a four-coordinate page."""
    rank = len(words).bit_length() - 5
    assert (rank, len(ss)) in ((4, 3), (5, 4))
    assert 0 <= page < (1 << (4*(rank-4)))
    routes = {0: []}
    for j, s in enumerate(ss):
        routes.update({u ^ s: v + [j] for u, v in routes.items()})
    assert len(routes) == 1 << len(ss)
    extra = next((s for s in range(1, 16) if s not in routes), 0)
    base, upper, blocks = [], [], []
    for e in range(15):
        s = e + 1
        a = sum(((int(words[16 << j]) >> e) & 1) << j for j in range(rank))
        if s not in routes:
            s ^= extra
            a ^= 16
        if rank == 5:
            a ^= (sum((page >> j) & 1 for j in routes[s]) % 2) << 4
        base.append(a & 15)
        upper.append(bool(a & 16))
        blocks.append(routes[s])
    return extra, base, upper, blocks


def table(words, ss, pivots, page=0):
    extra, base, upper, blocks = coordinates(words, ss, page)
    return f"⟨{extra}, !{base}, !{str(upper).lower()}, !{blocks}, {list(pivots)}⟩"


def columns(words, ss, freqs):
    """One array per edge, in star_walsh.frequencies address order."""
    rank = len(words).bit_length() - 5
    assert (rank, len(ss)) in ((4, 3), (5, 4))
    assert len(freqs) == 1 << len(ss)
    labels = {int(row[0] & 15): row for row in freqs}
    extra = next((s for s in range(1, 16) if s not in labels), 0)
    out = []
    for e in range(15):
        s = e + 1
        a = sum(((int(words[16 << j]) >> e) & 1) << j for j in range(rank))
        if s not in labels:
            s ^= extra
            a ^= 16
        out.append((labels[s] >> 4) ^ a)
    return np.asarray(out, dtype=np.int32)


@lru_cache(None)
def projection(j):
    """Drop coordinate j after clearing it using the pivot column."""
    a = np.arange(32, dtype=np.int32)
    x = a[None, :] ^ (((a[None, :] >> j) & 1) * a[:, None])
    if j < 4:
        x ^= ((x >> 4) & 1) << j
    return 1 << (x & 15)


def obstructions(z, *, live=None):
    """Yield rejected lifts. Only the feasibility pass can skip earlier rejections.

    The pivot selection pass needs each full rejection set for its greedy cover.
    """
    # The fixed high coordinate gives the first eight pivots for rank four.
    for j in reversed(range(5)):
        rows = projection(j)
        for e, pivot in enumerate(z):
            if j < 4 and (pivot[0] >> 4):
                continue
            active = ((pivot >> j) & 1) != 0
            if live is not None:
                active &= live
            if not active.any():
                continue
            # A contraction with zero pivot bit has no effect. Project the
            # remaining columns once for each still eligible lift.
            mask = np.bitwise_or.reduce(rows[pivot[active, None], z.T[active]], axis=1)
            bad = np.zeros_like(active)
            bad[active] = ~possible()[mask & ~1]
            yield (e, j), bad


def permitted(words, ss, freqs):
    """Keep precisely the lifts passing each proposed contraction."""
    z = columns(words, ss, freqs)
    keep = np.all(z != 0, axis=0)
    for _, bad in obstructions(z, live=keep):
        keep &= ~bad
    return keep


def pivots(words, ss, freqs, active):
    """Use a deterministic greedy cover of the still-unpaid obstructions."""
    z = columns(words, ss, freqs)
    left = np.all(z != 0, axis=0) & np.asarray(active, dtype=bool)
    if not left.any():
        return []
    rows = [(p, int.from_bytes(np.packbits(bad, bitorder='little').tobytes(), 'little'))
            for p, bad in obstructions(z[:, left])]
    missing = (1 << int(left.sum())) - 1
    chosen = []
    while missing:
        gain, key, mask = max(((missing & mask).bit_count(), key, mask) for key, mask in rows)
        if gain == 0:
            break
        chosen.append(key)
        missing &= ~mask
    return chosen
