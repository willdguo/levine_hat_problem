#!/usr/bin/env python3
"""Plan symmetry savings on the regenerated book ledgers.

This diagnostic is independent of Lean and does not establish any inequalities.
It conservatively retains all length-two tickets for the pair table. A redirect
records the exact permutation of the named hats and the slots, together with a
state map, needed to replace an expensive child by a solved sibling. The Lean
transport rule and a concrete example are in BookPairDiagramSymmetry.lean and
handoff/book_symmetry_smoke.lean.
"""
import argparse
from collections import defaultdict
from functools import cache
import json
from pathlib import Path
import re
from typing import NamedTuple

LEAN = Path(__file__).resolve().parents[1] / "Levine"
TARGET = 1536 * 8192


def unpack(word, offset, bits, length):
    return tuple((word >> (offset + bits * i)) % (1 << bits) for i in range(length))


def character(i, j):
    return (-1) ** ((i & j).bit_count() % 2)


@cache
def catalogue():
    text = (LEAN / "BookPairCatalogue.lean").read_text()
    return [int(x, 16) for x in re.findall("0x[0-9a-f]+", text)]


def columns(row):
    """Coefficients of the 32 raw score forms and the eight slot signs."""
    packet = catalogue()[row // 16] >> (250 * (row % 16))
    n = (packet & 15) + 1
    axis = ((packet >> 4) & 3) + 1
    slots = [j for j in range(16) if character(axis, j) == 1]
    hats, signs = [], []
    for i in range(32):
        x = [0] * n
        left = i % 16
        right = left ^ (axis * (i // 16))
        for label, offset in [(left, 6), (right, 128)]:
            vertices = unpack(packet, offset, 5, 16)
            weights = unpack(packet, offset + 80, 6, 7)
            for t, weight in enumerate(weights, 1):
                direction = (t & 1) + 2 * (t & 6)
                for b in range(2):
                    value = weight * character(label, direction ^ (6 * b))
                    x[vertices[1 - b]] += value
                    x[vertices[2 * t + b]] -= value
        hats.append(x)
        signs.append([character(left, j) * (-1) ** (i // 16) for j in slots])
    return list(zip(*hats)), list(zip(*signs))


class Action(NamedTuple):
    hats: tuple
    slots: tuple
    states: tuple


def actions(row):
    """Enumerate all exact column permutations admitting a state bijection.

    Partition the states by the columns already matched. The next two columns
    must split each matched class into equal multiplicities of every value.
    """
    hats, slots = columns(row)
    n = len(hats)
    coeffs = hats + slots

    def levels(col):
        parts = defaultdict(int)
        for i, value in enumerate(col):
            parts[value] |= 1 << i
        return tuple(parts[k] for k in sorted(parts))

    signatures = [sorted(col) for col in coeffs]
    masks = [levels(col) for col in coeffs]
    possible = [[j for j, s in enumerate(signatures) if (j < n) == (i < n) and s == sig]
                for i, sig in enumerate(signatures)]
    order = sorted(range(n + 8), key=lambda i: len(possible[i]))
    matched = [-1] * (n + 8)

    def split(groups, i, j):
        result = []
        for a, b in groups:
            for x, y in zip(masks[i], masks[j]):
                left, right = a & x, b & y
                if left.bit_count() != right.bit_count():
                    return None
                if left:
                    result.append((left, right))
        return result

    def walk(k, used, groups):
        if k == n + 8:
            states = [-1] * 32
            for a, b in groups:
                while a:
                    states[(a & -a).bit_length() - 1] = (b & -b).bit_length() - 1
                    a &= a - 1
                    b &= b - 1
            assert all(x[i] == coeffs[j][states[i]] for x, j in zip(coeffs, matched)
                       for i in range(32))
            yield Action(tuple(matched[:n]), tuple(j - n for j in matched[n:]), tuple(states))
            return
        i = order[k]
        for j in possible[i]:
            if (1 << j) & used:
                continue
            next_groups = split(groups, i, j)
            if next_groups is not None:
                matched[i] = j
                yield from walk(k + 1, used | (1 << j), next_groups)

    full = (1 << 32) - 1
    return sorted(walk(0, 0, [(full, full)]))


def endpoints(n):
    return [(a, b) for a in range(n + 1) for b in range(n + 1 + (a == n)) if a != b]


@cache
def expand(n, m, edge):
    def name(a, b):
        return (n, n + 1) if min(a, b) >= n else (min(a, n), min(b, n))
    return [(a, b, max(m, a + 1, b + 1)) for a, b in endpoints(m) if name(a, b) == edge]


def ledger(row, *, raw_tickets=False):
    text = (LEAN / "ResidualTransfers" / f"Data{row:04d}.lean").read_text()

    def field(name):
        return int(re.search(rf"{name} := ([0-9]+)", text)[1])

    def array(name, bits, per_word, size):
        section = text.split(name, 1)[1].split("#[", 1)[1].split("]", 1)[0]
        packed = [int(x, 16) for x in re.findall("0x[0-9a-f]+", section)]
        assert len(packed) == (size + per_word - 1) // per_word
        return [z for x in packed for z in unpack(x, 0, bits, per_word)][:size]

    def price(z):
        return (z % (1 << 24)) - (1 << 21), (z >> 32) % 8

    n, root = field("last") + 1, field("rootSlot")
    edges = endpoints(n)
    singles = array("private def singles", 36, 32, 8 * len(edges))
    fees = [sorted(((price(singles[u * len(edges) + i]), edge)
                    for i, edge in enumerate(edges)), reverse=True) for u in range(8)]
    tails = [(z % (1 << 32)) - (1 << 25) for z in array("suffixes :=", 88, 16, 256)]
    count = field("jointCount")
    cells = {}
    last = 0
    for match in re.finditer(r"\.leaf (0x[0-9a-f]+)", text):
        if len(cells) == count:
            break
        for z in unpack(int(match[1], 16), 0, 128, min(16, count - len(cells))):
            key = z >> 35
            assert last < key
            last = key
            cells[key] = z % (1 << 32) if raw_tickets else price(z)
    assert len(cells) == count
    if raw_tickets:
        return n, [z % (1 << 32) for z in singles], cells
    return n, root, fees, tails, cells


def plan(row, output):
    n, root, fees, tails, cells = ledger(row)
    group = actions(row)
    assert group and len(group[0].hats) == n
    pairs = {key for key in cells if key < 2048 ** 3}
    visited = set()

    @cache
    def image(index, a, b):
        hats = group[index].hats
        return hats[a] if a < n else a, hats[b] if b < n else b

    def descend(u, todo, spent, m, prefix, power, stabilizer):
        if spent + tails[todo] <= TARGET:
            return [], []
        assert todo & (1 << u)
        rest = todo ^ (1 << u)
        cutoff = TARGET - tails[rest] - spent
        fixed = [i for i in stabilizer if group[i].slots[u] == u]
        orbits = defaultdict(list)
        for (cost, slot), name in fees[u]:
            if cost <= cutoff:
                break
            for a, b, count in expand(n, m, name):
                key = prefix + power * (2047 + 256 * u + 16 * a + b)
                assert max(a, b) < 16
                if power == 1:
                    cap, nxt = cost, slot
                else:
                    cap, nxt = cells[key]
                    visited.add(key)
                images = [image(i, a, b) for i in fixed]
                keep = [i for i, t in zip(fixed, images) if t == (a, b)]
                tickets, redirects = descend(nxt, rest, cap, count, key, power * 2048, keep)
                if power > 2048:
                    tickets.append(key)
                orbits[min(images)].append((tickets, redirects, key, (a, b)))

        tickets = []
        redirects = []
        for members in orbits.values():
            chosen = min(members, key=lambda t: (len(t[0]), len(t[1]), t[2]))
            tickets.extend(chosen[0])
            redirects.extend(chosen[1])
            for _, _, key, edge in members:
                if key != chosen[2]:
                    i = next(i for i in fixed if image(i, *edge) == chosen[3])
                    redirects.append((key, chosen[2], i))
        return tickets, redirects

    selected, redirects = descend(root, 255, 0, n, 1, 1, range(len(group)))
    assert pairs | visited == set(cells)
    selected = pairs.union(selected)
    used = sorted({i for _, _, i in redirects})
    print(f"{row:4d}  {len(group):4d} {len(pairs):7d} {len(cells):8d} {len(selected):8d}"
          f" {len(redirects):8d} {len(used):6d} {100 * (1 - len(selected)/len(cells)):5.1f}%",
          flush=True)
    if output is not None:
        output.mkdir(parents=True, exist_ok=True)
        data = {"row": row, "actions": {i: group[i]._asdict() for i in used},
                "joint_indices": [j for j, key in enumerate(cells) if key in selected],
                "redirects": sorted(redirects)}
        (output / f"symmetry{row:04d}.json").write_text(json.dumps(data) + "\n")
    return len(cells), len(selected)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("rows", type=int, nargs="+")
    parser.add_argument("--output", type=Path, help="optional directory for proposed plans")
    args = parser.parse_args()
    print(" row  group  pairs    joint retained redirects   used  saved")
    before, after = map(sum, zip(*(plan(row, args.output) for row in args.rows)))
    print(f"{before} joint entries, {after} retained, {before - after} saved")


if __name__ == "__main__":
    main()
