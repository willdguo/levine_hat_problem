"""Check the triangle stability and anchor claims directly in all original records."""

from collections import Counter
from itertools import combinations, permutations, product
from pathlib import Path
import json
import runpy


HERE = Path(__file__).resolve().parent
# Loading by path also allows the replay to run with Python's isolated mode.
SHAPES = runpy.run_path(str(HERE / "verify_shapes.py"))
DECODE = SHAPES["decode"]
WALSH = SHAPES["WALSH"]
POSITIONS = range(1, 16)


def parity(first, second):
    return (first & second).bit_count() % 2


def check_triangle(stars, edges):
    undirected = [tuple(sorted(edge)) for edge in edges]
    counts = Counter(undirected)
    triangle = {edge for edge, count in counts.items() if count == 4}
    heads = sorted({vertex for edge in triangle for vertex in edge})
    assert set(triangle) == set(combinations(heads, 2)) and len(heads) == 3

    zero_space = {0} | {v for v, edge in zip(POSITIONS, undirected) if edge not in triangle}
    assert len(zero_space) == 4
    assert all(x ^ y in zero_space for x, y in product(zero_space, repeat=2))
    for edge in triangle:
        positions = {v for v, other in zip(POSITIONS, undirected) if other == edge}
        assert {v ^ min(positions) for v in positions} == zero_space
    annihilator = {a for a in range(16) if all(parity(a, z) == 0 for z in zero_space)}
    normals = set(range(16)) - annihilator
    assert len(normals) == 12
    weights = [sum(parity(a, v) for a in normals) for v in POSITIONS]

    total = 0
    gaps = []
    chosen_by_pattern = {}
    ideal = Counter()
    for word in product((-1, 1), repeat=len(stars)):
        contrasts = [(word[i] - word[j]) // 2 for i, j in edges]
        scores = [sum(w * c * sign for w, c, sign in zip(weights, contrasts, character))
                  for character in WALSH]
        best = max(scores)
        total += best
        pattern = tuple(word[i] for i in heads)
        if len(set(pattern)) == 1:
            assert all(contrasts[v - 1] == 0 for v in POSITIONS if v not in zero_space)
            continue
        assert scores.count(best) == 1
        frequency = scores.index(best)
        gaps.append(best - max(score for r, score in enumerate(scores) if r != frequency))
        assert chosen_by_pattern.setdefault(pattern, frequency) == frequency
        for v in POSITIONS:
            ideal[v] += contrasts[v - 1] * WALSH[frequency][v - 1]

    word_count = 1 << len(stars)
    assert total == 39 * word_count and min(gaps) >= 16
    assert all(2 * ideal[v] == word_count for v in POSITIONS if v not in zero_space)
    frequencies = set(chosen_by_pattern.values())
    assert len(chosen_by_pattern) == 6 and len(frequencies) == 3
    assert all(r ^ t in annihilator for r, t in combinations(frequencies, 2))

    # Each winning frequency occurs on one directed quarter of the input triangle.
    cycle = []
    for frequency in frequencies:
        cell = {x for x, r in chosen_by_pattern.items() if r == frequency}
        directions = [(i, j) for i, j in permutations(range(3), 2)
                      if {x for x in chosen_by_pattern if x[i] > x[j]} == cell]
        assert len(directions) == 1
        cycle.extend(directions)
    assert {i for i, j in cycle} == {j for i, j in cycle} == set(range(3))

    for a in POSITIONS:
        anchor = {v for v in POSITIONS if parity(a, v) == 0}
        if a in annihilator:
            assert zero_space - {0} <= anchor
        else:
            multiplicities = Counter(undirected[v - 1] for v in anchor)
            assert sorted(multiplicities.values()) == [1, 2, 2, 2]
            assert {edge for edge, n in multiplicities.items() if n == 2} == triangle
            restrictions = {tuple(parity(r, v) for v in sorted(anchor)) for r in frequencies}
            assert len(restrictions) == 3
    return min(gaps)


def main():
    records = json.loads((HERE / "oriented_shapes.json").read_text())["records"]
    gaps = Counter()
    nine_vertex = 0
    for record, index in records:
        stars, edges = DECODE(record)
        if index < 11:
            gaps[check_triangle(stars, edges)] += 1
        elif index == 13:
            assert len(stars) == 9 and len({tuple(sorted(edge)) for edge in edges}) == 15
            nine_vertex += 1
    assert len(records) == 107 and gaps == {16: 94, 32: 10} and nine_vertex == 1
    print("104 triangle records passed all 15 anchor tests: 94 with gap 16, 10 with gap 32.")
    print("The nine-vertex record has 15 distinct edges.")


if __name__ == "__main__":
    main()
