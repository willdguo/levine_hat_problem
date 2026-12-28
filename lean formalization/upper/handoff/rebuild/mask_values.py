"""Propose rank-five page masks. Lean checks every proposed value.

The Walsh arithmetic and graph obstructions match the page definitions in
ChartWalshFiveMasks. Only the Lean theorems establishing the individual
mask equalities are used by the final proof.
"""
import ast
import re
from functools import lru_cache, reduce
from operator import or_, xor
from pathlib import Path

N = 1 << 16
ALL = (1 << N) - 1


def union(xs):
    return reduce(or_, xs, 0)


@lru_cache(maxsize=16)
def lanes(s):
    """Byte positions in the lookup table for each 32-bit address lane."""
    blocks = [4 * j for j in range(4) if (s >> j) & 1]
    low = bytes(reduce(xor, (x >> b for b in blocks), 0) & 15 for x in range(N))
    result = bytearray(4 * N)
    for b in range(4):
        result[b::4] = low.translate(bytes(4 * j + b for j in range(16)) + bytes(240))
    return bytes(result)


@lru_cache(maxsize=512)
def spectrum(mass, table):
    """Walsh transform of the 512 values of the certificate's profit."""
    f = [16 * mass - 5 * ((table >> (32 * j)) & 0xffffffff) for j in range(512)]
    for i in range(9):
        k = 1 << i
        for j in range(0, 512, 2 * k):
            for a in range(j, j + k):
                b = a + k
                f[a], f[b] = f[a] + f[b], f[a] - f[b]
    if min(f) < -(1 << 27) or max(f) >= 1 << 27:
        raise ValueError('Coefficient out of range')
    return f


def paid(y, certificate):
    """Evaluate all 65536 addresses on page y using packed integer arithmetic."""
    f = spectrum(*certificate)
    words = 0
    # Each of sixteen sections contributes a 28-bit word per address.
    # Their sum fits in 32 bits. The sixteen offsets add up to bit 31.
    for s in range(16):
        high = 256 * ((s & y).bit_count() & 1)
        lookup = b''.join((f[high + 16 * j + s] + (1 << 27)).to_bytes(4, 'little')
                          for j in range(16))
        words += int.from_bytes(lanes(s).translate(lookup + bytes(192)), 'little')
    # Read bit 31 of each sum and compress the bits in address order.
    top = words.to_bytes(4 * N, 'little')[3::4]
    return union(int.from_bytes(top[i::8].translate(bytes(128) + bytes([1 << i]) * 128), 'little')
                 for i in range(8))


def certificates(text, dimension=4):
    """The plan appends the stars indexed by the image dimension."""
    normal, stars = [], []
    for line in text.splitlines():
        m = re.fullmatch(r'  ⟨(0x[\da-f]+), (0x[\da-f]+)⟩.*', line)
        if m:
            weights = int(m[1], 16)
            mass = sum((weights >> (16 * i)) & 65535 for i in range(15))
            normal.append((mass, int(m[2], 16)))
        m = re.fullmatch(rf'  ⟨{dimension}, ⟨⟨[^⟩]+⟩, ⟨80, (0x[\da-f]+)⟩⟩⟩.*', line)
        if m:
            stars.append((80, int(m[1], 16)))
    return normal + stars


@lru_cache(maxsize=1)
def holes():
    """Use the same list of forbidden labels that the Lean roster checks."""
    rows = Path('Levine/LocalDoubleRosterSparse.lean').read_text()
    body = rows.split('private def rows : List (List (Fin 16)) := [', 1)[1].split(']]', 1)[0]
    return ast.literal_eval('[' + body + ']]')


@lru_cache(maxsize=16)
def coordinate(j):
    """The bit mask of all addresses whose j-th bit is one."""
    stride = 1 << j
    return (ALL // ((1 << stride) + 1)) << stride


def columns(base, y):
    """Each edge column has four varying low bits and one fixed page bit."""
    v = []
    for s, a in enumerate(base, 1):
        row = []
        for j in range(4):
            vj = ALL if (a >> j) & 1 else 0
            for b in range(4):
                if (s >> b) & 1:
                    vj ^= coordinate(4 * b + j)
            row.append(vj)
        row.append(ALL if (a >> 4) ^ ((y & s).bit_count() & 1) else 0)
        v.append(row)
    return v


def loops(v):
    return union(ALL ^ union(row) for row in v)


def reject(v, p):
    """Project along the pivot, then test the occupied edge labels."""
    e, h = p
    u = [4 if a == h else a for a in range(4)]
    occupied = [0] * 16
    for row in v:
        projected = [row[a] ^ (row[h] & v[e][a]) for a in u]
        values = [ALL]
        for b in projected:
            values = [x & (ALL ^ b) for x in values] + [x & b for x in values]
        for i, x in enumerate(values):
            occupied[i] |= x
    ok = union(ALL ^ union(occupied[k] for k in xs) for xs in holes())
    return v[e][h] & (ALL ^ ok)


def basis(text):
    marker = 'def columns : LocalDoubleCut.Full.Table 5 20 := ⟨!'
    return ast.literal_eval(text.split(marker, 1)[1].split(', ![', 1)[0])
