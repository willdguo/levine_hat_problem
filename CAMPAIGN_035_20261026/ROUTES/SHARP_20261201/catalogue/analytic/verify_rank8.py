"""Exact fixed-case Walsh tables for RANK_EIGHT.md. No external inputs."""


def parity(n):
    return n.bit_count() % 2


def packed(positions):
    return sum(1 << (v - 1) for v in positions)


CORE = packed([1, 2, 12, 13, 14, 15])
OUTSIDE = [3, 4, 5, 6, 7, 8, 9, 10, 11]
WALSH = [packed(v for v in range(1, 16) if parity(a & v)) for a in range(16)]
SPLIT = packed([1, 2, 13, 14])


def fourier(values):
    """Unnormalized Walsh transform in the supplied binary coordinates."""
    result = values.copy()
    step = 1
    while step < len(result):
        for i in range(0, len(result), 2 * step):
            for j in range(i, i + step):
                u, v = result[j], result[j + step]
                result[j], result[j + step] = u + v, u - v
        step *= 2
    return result


def table(cores, formal_generators, penalize):
    count = len(cores)
    width = count.bit_length() - 1
    assert count == (1 << width)
    values = []
    for x in range(512):
        outside = packed(v for i, v in enumerate(OUTSIDE) if (x >> i) & 1)
        for c in cores:
            def score(h):
                penalty = 2 if penalize and c == SPLIT and h & CORE == SPLIT else 0
                return (h & (c | outside)).bit_count() - penalty
            values.append(max(map(score, WALSH[1:])))
    coefficients = fourier(values)
    d = []
    for a in formal_generators:
        outside = sum(parity(a & v) << i for i, v in enumerate(OUTSIDE))
        d.append(cores.index(WALSH[a] & CORE) | (outside << width))
    groups = [[] for _ in range(1 << len(d))]
    for z in range(count, len(values)):  # nonzero exterior character
        syndrome = sum(parity(z & v) << i for i, v in enumerate(d))
        groups[syndrome].append(z)
    return coefficients, groups


def check_tetrahedron():
    core = [WALSH[a] & CORE for a in range(8)]
    assert len(set(core)) == 8
    f, groups = table(core, [1, 2, 4, 8], True)
    assert f[0] == 24138
    a_syndromes = [1, 2, 13, 14]
    k_syndromes = [3, 12, 15]
    for s in range(1, 16):
        for z in groups[s]:
            exterior = z >> 3
            if s in a_syndromes:
                bound = {1: 112, 511: 48}.get(exterior, 36)
            elif s in k_syndromes:
                bound = 50 if s == 3 else 46
            else:
                bound = 12
            assert f[z] <= bound
    expensive = [z for s in a_syndromes for z in groups[s] if z >> 3 == 1]
    assert len(expensive) == 4 and all(f[z] == 112 for z in expensive)
    exceptional = {13, 19, 193, 289, 510}
    assert not {x ^ y for x in exceptional for y in exceptional} & exceptional
    for c in expensive:
        for s, bound in zip(k_syndromes, [86, 82, 82]):
            for z in groups[s]:
                if (z ^ c) >> 3:
                    pair = f[z] + f[z ^ c]
                    assert pair <= bound
                    if pair > 60:
                        assert z >> 3 in exceptional
    assert max(112 + 6 * 50, 8 * 12 + 142 + 48 + 3 * 36,
               8 * 12 + 112 + 86 + 82 + 60) == 436
    assert f[0] + 436 < 6 * 4096
    print("tetrahedron", f[0], "plus at most 436 out of 4096")


def check_triangle():
    u = SPLIT
    v = packed([12, 13, 14, 15])
    core = [0, u, v, u ^ v]
    assert set(core) == {h & CORE for h in WALSH if (h & CORE).bit_count() % 2 == 0}
    f, groups = table(core, [3, 4, 8], False)
    assert f[0] == 12201
    for s in range(1, 8):
        for z in groups[s]:
            if s in [1, 6, 7]:
                bound = {1: -65, 510: 25, 511: 15}.get(z >> 2, 11)
            else:
                bound = 9
            assert f[z] <= bound
    assert 510 ^ 511 == 1 and 1 ^ 6 == 7
    assert f[0] + 4 * 9 + max(25 + 2 * 11, 25 + 15 - 65) == 6 * 2048 - 4
    print("doubled triangle", f[0], "plus at most 83 out of 2048")


if __name__ == "__main__":
    check_tetrahedron()
    check_triangle()
