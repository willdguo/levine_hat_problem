"""Propose rank-five contractions for images of dimension one or two.

The first pivots eliminate complementary labels. The last pivot
projects five coordinates onto four when its selected bit is set.
Lean checks the entire affine table, each gate and every survivor.
"""
import numpy as np

from five_walsh import projection
from frame_walsh import patterns, cover
from full_walsh import possible


def base(words, pat):
    piv, _, high = pat
    columns = [sum(((int(words[16 << j]) >> e) & 1) << j for j in range(5))
               for e in range(15)]
    salts = [0]
    for e in piv:
        salts += [v ^ columns[e] for v in salts]
    return np.array([v ^ salts[j] for v, j in zip(columns, high)], dtype=np.int32)


def obstructions(z, edges):
    """An unset pivot bit never excludes an assignment."""
    for j in reversed(range(5)):
        table = projection(j)
        for e in edges:
            active = ((z[e] >> j) & 1) != 0
            if active.any():
                mask = np.bitwise_or.reduce(table[z[e], z], axis=0)
                yield (e, j), active & ~possible()[mask & ~1]


def obstruction(words, ss, xs):
    """Heuristically choose candidate frames before the greedy cover."""
    visible = np.ones(xs.shape[1], dtype=bool)
    bad, seen = [], set()
    for index, pat in enumerate(patterns(tuple(ss))):
        piv, low, _ = pat
        edges = []
        for e in range(15):
            if e in piv or (index >= 12 and low[e] != 0):
                continue
            key = tuple(sorted((*piv, e)))
            if key not in seen:
                seen.add(key)
                edges.append(e)
        if not edges:
            continue
        z = (xs[list(low)] >> 4) ^ base(words, pat)[:, None]
        for pair, mask in obstructions(z, edges):
            if mask.any():
                visible &= ~mask
                bits = np.packbits(mask, bitorder="little").tobytes()
                bad.append(((pat, pair), int.from_bytes(bits, "little")))
        if not visible.any():
            break
    return visible, bad


def table(words, hint):
    pat, pivot = hint
    piv, low, high = pat

    def indices(n):
        return [i for i in range(4) if n >> i & 1]

    routes = ", ".join(f"⟨{indices(i)}, []⟩" for i in low)
    return (f"⟨!{list(piv)}, !{[indices(i) for i in high]}, "
            f"⟨!{base(words, pat).tolist()}, ![{routes}]⟩, {pivot}⟩")


def certificates(words, k, choices, frames):
    text = ""
    for p in sorted(frames):
        if not frames[p]:
            continue
        q = 3 if p < 16 else 2
        dim = 5 * (4 - q)
        inputs = ",\n  ".join(table(words, hint) for hint in frames[p])
        text += f"""private def frames{p} : List (LocalDoubleCut.FiveFrame.Frame {q} {dim}) := [
  {inputs}]

private def entry{p} : Sparse.Entry {dim} := ⟨scheme{p}, {choices[p]}, addr{p}⟩

private theorem ok{p} :
    LocalDoubleCut.FiveFrame.test grid5.rotate {k} frames{p} entry{p}
      (pool.extend plan {p}) guard {p} = true := by kernel_check_true

private theorem resolved{p} : Star.Resolved 5 {k} (pool.extend plan {p}) guard {p} :=
  LocalDoubleCut.FiveFrame.resolved (rot:=grid5.rotate) layout5.rotate patterns5
    frames{p} entry{p} (pool.extend plan {p}) guard {p} ok{p}

"""
    return text
