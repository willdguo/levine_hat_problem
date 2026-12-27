"""Find pairs of edges to contract on a six-dimensional cut space.

Each column has six bits. We use a pair only on assignments where its
last two bits give an invertible two-by-two matrix. In the quotient by
this pair the remaining four bits must satisfy the rank-four roster.
"""
from itertools import combinations

import numpy as np

from full_walsh import possible


def coordinates(words, ss):
    assert len(words) == 512 and len(ss) == 3
    routes = {0: []}
    for j, s in enumerate(ss):
        routes.update({u ^ s: v + [j] for u, v in routes.items()})
    assert len(routes) == 8
    extra = next(s for s in range(1, 16) if s not in routes)
    base, upper, blocks = [], [], []
    for e in range(15):
        s = e + 1
        a = sum(((int(words[16 << j]) >> e) & 1) << j for j in range(5))
        base.append(a)
        upper.append(s not in routes)
        blocks.append(routes[s ^ extra if upper[-1] else s])
    return extra, base, upper, blocks


def table(words, ss):
    extra, base, upper, blocks = coordinates(words, ss)
    return f"⟨{extra}, !{base}, !{str(upper).lower()}, !{blocks}⟩"


def columns(words, ss, freqs):
    if len(words) == 1024:
        assert list(ss) == [1, 2, 4, 8] and len(freqs) == 16
        base = [sum(((int(words[16 << j]) >> e) & 1) << j for j in range(6))
                for e in range(15)]
        return (freqs[1:] >> 4) ^ np.asarray(base, dtype=np.int32)[:, None]
    _, base, upper, blocks = coordinates(words, ss)
    rows = [sum(1 << j for j in block) for block in blocks]
    return ((freqs[rows] >> 4) ^ np.array(base, dtype=np.int32)[:, None] ^
            (np.array(upper, dtype=np.int32)[:, None] << 5))


def obstructions(z, *, live=None):
    """In the feasibility pass, skip lifts already excluded by a previous pair.

    Greedy pivot selection still uses the full obstruction sets.
    """
    high = z >> 4
    low = z & 15
    for i, j in combinations(range(15), 2):
        a, b = high[i], high[j]
        eligible = (a != 0) & (b != 0) & (a != b)
        if live is not None:
            eligible &= live
        if not eligible.any():
            continue
        # On eligible assignments, each nonzero high coordinate is a,
        # b, or a+b. In the third case we must add both pivot columns.
        x = low[:, eligible]
        y = high[:, eligible]
        reduced = (x ^ np.where((y != 0) & (y != y[j]), x[i], 0)
                     ^ np.where((y != 0) & (y != y[i]), x[j], 0))
        mask = np.bitwise_or.reduce(1 << reduced, axis=0) & ~1
        bad = np.zeros_like(eligible)
        bad[eligible] = ~possible()[mask]
        yield (i, j), bad


def permitted(words, ss, freqs):
    z = columns(words, ss, freqs)
    keep = np.all(z != 0, axis=0)
    for _, bad in obstructions(z, live=keep):
        keep &= ~bad
    return keep


def pivots(words, ss, freqs, active):
    z = columns(words, ss, freqs)
    left = np.all(z != 0, axis=0) & np.asarray(active, dtype=bool)
    if not left.any():
        return []
    rows = [(pair, int.from_bytes(np.packbits(bad, bitorder="little").tobytes(), "little"))
            for pair, bad in obstructions(z[:, left]) if bad.any()]
    missing = (1 << int(left.sum())) - 1
    chosen = []
    while missing and rows:
        pair, mask = max(rows, key=lambda item: (missing & item[1]).bit_count())
        if not (mask & missing):
            break
        chosen.append(pair)
        missing &= ~mask
    return chosen


def certificates(words, k, choices, filters, last, sparse=False, stacked=False):
    from middle_rows import bases
    text = ""
    proof = f"(Star.Tail.step (a:=66) (by decide) {last} Star.Tail.done)"
    for p in reversed(range(51, 66)):
        if p not in choices:
            continue
        algorithm = "stacked" if stacked and len(filters[p]) > 1 else "sparse"
        tactic = (f"by\n  apply LocalDoubleCut.Six.test_of_{algorithm}\n  kernel_check_true"
                  if sparse else "by kernel_check_true")
        t = table(words, bases()[p])
        text += f"""private def six{p} : LocalDoubleCut.OneExtra.Table 5 15 := {t}
private def ps{p} : List LocalDoubleCut.Six.Pivot := {filters[p]}
private def entry{p} : Sparse.Entry 15 := ⟨scheme{p}, {choices[p]}, addr{p}⟩
private theorem ok{p} :
    LocalDoubleCut.Six.test grid5.rotate {k} six{p} ps{p} entry{p}
      (pool.extend plan {p}) guard {p} = true := {tactic}

private theorem resolved{p} : Star.Resolved 5 {k} (pool.extend plan {p}) guard {p} :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six{p} ps{p}
    entry{p} (pool.extend plan {p}) guard {p} ok{p}

"""
        proof = f"(Star.Tail.step (a:={p}) (by decide) (Or.inr resolved{p})\n      {proof})"
    return text, proof
