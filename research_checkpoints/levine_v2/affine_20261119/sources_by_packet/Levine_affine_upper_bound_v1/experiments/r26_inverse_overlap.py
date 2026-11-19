"""Verify that at most twelve of the fourteen affine planes have an exceptional flag."""

from functools import lru_cache

from r24_anchor_verify import linear_group
from r24_flat_verify import lift, SIMPLEX, span


EXCEPTIONS = ((15,), (1, 14), (1, 490), (1, 2, 12),
              (1, 2, 1640), (1, 10, 1636))


def canonical_space(rows):
    basis = []
    for value in rows:
        for pivot in basis:
            value = min(value, value ^ pivot)
        if value:
            basis.append(value)
            basis.sort(reverse=True)
    for k, pivot in enumerate(basis):
        for j in range(k):
            basis[j] = min(basis[j], basis[j] ^ pivot)
    return tuple(basis)


def permute_word(word, permutation):
    return sum(1 << (int(permutation[i])-1)
               for i in range(1, 16) if word & (1 << (i-1)))


def local_spaces():
    group = [g for g in linear_group() if g[1] == 1 and
             all(int(g[v]) >> 3 == v >> 3 for v in range(16))]
    assert len(group) == 192
    spaces = []
    counts = []
    for basis in EXCEPTIONS:
        rows = [lift(v) for v in basis] + [SIMPLEX[i] for i in (1, 2, 4, 8)]
        orbit = sorted({canonical_space(permute_word(row, g) for row in rows)
                        for g in group})
        spaces.extend(orbit)
        counts.append(len(orbit))
    assert counts == [12, 24, 12, 12, 24, 12]
    assert len(set(spaces)) == len(spaces) == 96
    return spaces


def plane_embeddings():
    # The five bits are the anchor, three kernel generators, and an exterior
    # generator. Each exterior affine plane in the eight-point affine cube
    # yields its four-dimensional span together with the anchor.
    planes = []
    for normal in range(1, 8):
        kernel = [2*v for v in range(8) if not (normal & v).bit_count() % 2]
        offset = next(2*v for v in range(8) if (normal & v).bit_count() % 2)
        for translation in (0, offset):
            planes.append(span((1, kernel[1], kernel[2], 16+translation)))
    assert len({tuple(sorted(p)) for p in planes}) == 14
    assert all(len(set(p)) == 16 for p in planes)
    return planes


def compatibility(planes, spaces):
    @lru_cache(None)
    def restricted(i, points):
        return canonical_space(
            sum(((word >> (x-1)) & 1) << j for j, x in enumerate(points))
            for word in spaces[i])

    table = [[None] * len(planes) for _ in planes]
    for i, plane in enumerate(planes):
        for j, other in enumerate(planes[:i]):
            common = sorted((set(plane) & set(other)) - {0})
            assert len(common) == 7
            left = tuple(plane.index(v) for v in common)
            right = tuple(other.index(v) for v in common)
            u = [restricted(k, left) for k in range(len(spaces))]
            v = [restricted(k, right) for k in range(len(spaces))]
            table[i][j] = [sum(1 << l for l, y in enumerate(v) if y == x) for x in u]
            table[j][i] = [sum(1 << l for l, x in enumerate(u) if x == y) for y in v]
    return table


def consistent(domains, pending, table):
    if not pending:
        return True
    i = min(pending, key=lambda j: domains[j].bit_count())
    remaining = pending - {i}
    options = domains[i]
    while options:
        bit = options & -options
        k = bit.bit_length()-1
        options ^= bit
        nxt = domains.copy()
        for j in remaining:
            nxt[j] &= table[i][j][k]
        if all(nxt[j] for j in remaining) and consistent(nxt, remaining, table):
            return True
    return False


def verify():
    spaces = local_spaces()
    for space in spaces:
        def relation(a, b, c):
            assert a ^ b ^ c == 0
            mask = sum(1 << (v-1) for v in (a, b, c))
            return all(not (mask & word).bit_count() % 2 for word in space)

        counts = [sum(relation(8, 8 ^ h ^ lift_bit, h ^ lift_bit)
                      for lift_bit in (0, 1)) for h in (2, 4, 6)]
        assert sorted(counts) == [0, 1, 1]
    planes = plane_embeddings()
    table = compatibility(planes, spaces)
    all_planes = set(range(14))
    domains = [(1 << len(spaces))-1] * 14
    for omitted in range(14):
        assert not consistent(domains, all_planes-{omitted}, table)
    through_base = {i for i, plane in enumerate(planes) if 16 in plane}
    assert through_base == set(range(0, 14, 2))
    assert not consistent(domains, through_base, table)
    return 12


if __name__ == "__main__":
    print("Certified at most", verify(), "exceptional restrictions among fourteen planes.")
