"""Enumerate the four-high marked rank-four syndromes, without a leader cutoff."""

from itertools import combinations

import numpy as np

from r24_anchor_verify import linear_group
from r24_flat_verify import SIMPLEX, lift, span


POSITIONS = range(1, 16)
MATCHES = [sum(1 << (v-1) for v in (1, b, b+1)) for b in range(8, 16, 2)]


def image_word(word, permutation):
    return sum(1 << (int(permutation[v])-1) for v in POSITIONS if word & (1 << (v-1)))


def four_high_orbits():
    # High pairs lie in 8,...,15 and their matched lines all pass through 1.
    allowed = [s for s in range(2048) if all((lift(s) & line).bit_count() % 2 == 0
                                               for line in MATCHES)]
    ordered = [0]
    for s in allowed:
        if s not in ordered:
            ordered.extend([v ^ s for v in ordered])
    assert len(ordered) == len(allowed) == 128
    identify = {lift(s) ^ d:i for i,s in enumerate(ordered) for d in SIMPLEX}
    group = linear_group()
    subgroup = [g for g in group if g[1] == 1 and set(g[2:8]) == set(range(2,8))]
    assert len(subgroup) == 192
    actions = np.array([[identify[image_word(lift(s),g)] for s in ordered] for g in subgroup])

    def key(members):
        return sum(1 << int(i) for i in members)

    def orbit(members):
        return {key(row) for row in actions[:, members]}

    # The two orientation-sensitive flags have anchor 2 and normal 8 in their
    # original coordinates. Interchanging the first two bits sends the anchor to 1.
    switch = [(v & 12) | ((v & 1) << 1) | ((v & 2) >> 1) for v in range(16)]
    assert switch[2] == 1 and set(switch[8:]) == set(range(8,16))
    new_signed = set()
    for basis in [(3,5,88), (1,2,92)]:
        new_signed.update(orbit([identify[image_word(lift(s),switch)] for s in span(basis)]))

    # Verify explicit membership of the older two fixed flags in the respective
    # unmarked exceptional orbits. Their existing signed caps allow any anchor.
    old_signed = set()
    for original, marked in [((93,), (107,)), ((1,92), (1,106))]:
        target = set(lift(s) ^ d for s in span(marked) for d in SIMPLEX)
        assert len(original) == len(marked)
        assert any(all(image_word(lift(s),g) in target for s in original) for g in group)
        old_signed.update(orbit([ordered.index(s) for s in span(marked)]))
    assert not (old_signed & new_signed)

    seen = set()
    total = count = 0
    kinds = {'new-signed':0, 'old-signed':0, 'ordinary':0}
    for rank in range(8):
        for pivots in combinations(range(7),rank):
            free = [(j,c) for j,p in enumerate(pivots) for c in range(p) if c not in pivots]
            for mask in range(1 << len(free)):
                total += 1
                basis = [1 << p for p in pivots]
                for bit,(j,c) in enumerate(free):
                    if mask & (1 << bit):
                        basis[j] |= 1 << c
                members = span(basis)
                flag = key(members)
                if flag in seen:
                    continue
                seen.update(orbit(members))
                count += 1
                kind = 'new-signed' if flag in new_signed else 'old-signed' if flag in old_signed else 'ordinary'
                kinds[kind] += 1
                yield tuple(ordered[i] for i in basis), kind
    assert count == 902 and total == len(seen) == 29212
    assert kinds == {'old-signed':2, 'new-signed':2, 'ordinary':898}


if __name__ == '__main__':
    assert len(list(four_high_orbits())) == 902
    print('Verified 902 marked orbits covering all 29,212 matched syndrome spaces.')
