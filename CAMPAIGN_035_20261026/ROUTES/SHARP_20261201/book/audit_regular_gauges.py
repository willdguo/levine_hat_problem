"""Independently test uniqueness of every directed old regular-book chart and phase."""
from itertools import permutations
from pathlib import Path
import sys

BASE = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(BASE / "RELEASE_SHARP_BUILD/contributions/books"))
import all_books

K = (1, 4, 5, 8, 9, 12, 13)


def parity(x, y):
    return (x & y).bit_count() % 2


def verify():
    seen = {}
    tested = 0
    phases = [(b, t, [b ^ parity(t, j) for j in range(1, 8)])
              for b in range(2) for t in range(8)]
    for name in all_books.NAMES:
        model = all_books.prototype(name)
        edges = dict(zip([v for j in K for v in (j, j ^ 6)],
                         all_books.price_data(model)[0], strict=True))
        edges[6] = (0, 1)
        for a in range(1, 16):
            kind = 1 if not parity(a, 6) else 2 if a == 2 else 3
            old = [v for v in range(1,16) if not parity(a, v)]
            for x, y, z in permutations(old, 3):
                if x ^ y == z:
                    continue
                order = (x, y, x ^ y, z, x ^ z, y ^ z, x ^ y ^ z)
                old_edges = [edges[j] for j in order]
                central = order.index(6) + 1 if 6 in order else 0
                plane = tuple(j for j, v in enumerate(order, 1) if v in K)
                for b, t, flips in phases:
                    hats = {}
                    observed = []
                    for reverse, p in zip(flips, old_edges):
                        pair = p[::-1] if reverse else p
                        observed.append(tuple(hats.setdefault(i,len(hats)) for i in pair))
                    feature = (kind, hats.get(0), hats.get(1), central, plane, b, t)
                    assert seen.setdefault(tuple(observed), feature) == feature
                    tested += 1
    assert tested == 241920 and len(seen) == 14016
    print(tested, "old charts and phases,", len(seen), "distinct observed signatures; zero conflicts.")


if __name__ == "__main__":
    verify()
