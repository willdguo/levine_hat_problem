"""Exact eight-coordinate binary-subspace check for the one-odd-cycle theorem."""
from fractions import Fraction
from itertools import combinations


def subspace_generators(dimension, rank):
    """Enumerate every subspace once via its reduced row echelon matrix."""
    for pivots in combinations(range(dimension), rank):
        rows = [1 << j for j in pivots]
        entries = [(i, 1 << k) for i, j in enumerate(pivots)
                   for k in range(j + 1, dimension) if k not in pivots]
        for n in range(1 << len(entries)):
            if n:
                i, bit = entries[(n & -n).bit_length() - 1]
                rows[i] ^= bit
            yield rows


def maxima():
    # Word order is (triangle state 0,1,2,3) x (independent shift 0,1).
    triangle = [sum(1 << (2*i + j) for i in range(1,4) for j in range(2)
                    if i != excluded) for excluded in range(1,4)]
    bipartite = [sum(1 << (2*i + j) for i in range(4)) for j in range(2)]
    families = [triangle + bipartite, [255 ^ a for a in triangle] + bipartite]
    values = [[max((a & word).bit_count() for a in actions) for word in range(256)]
              for actions in families]
    results = []
    for rank in range(9):
        count = 0
        best = [0, 0]
        for rows in subspace_generators(8, rank):
            words = [0]
            for row in rows:
                words += [word ^ row for word in words]
            count += 1
            for parity, score in enumerate(values):
                best[parity] = max(best[parity], sum(score[word] for word in words))
        results.append((count, *(Fraction(v, 8 << rank) for v in best)))
    return results


if __name__ == "__main__":
    results = maxima()
    assert [n for n, a, b in results] == [1,255,10795,97155,200787,97155,10795,255,1]
    assert max(a for n,a,b in results) == Fraction(51,128)
    assert max(b for n,a,b in results) == Fraction(25,64)
    for r, (n,a,b) in enumerate(results):
        print(r,n,a,b)
