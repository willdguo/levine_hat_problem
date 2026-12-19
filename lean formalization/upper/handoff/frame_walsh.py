"""Eliminate edge columns by setting q pivot edges to zero.

All indices in a hint are checked in Lean. The search here simply seeks a
short list of useful choices of pivot edges, one list per image.
"""
from functools import lru_cache
from itertools import combinations

import numpy as np

from full_walsh import columns, possible


@lru_cache(None)
def patterns(ss):
    """Choose labels which complete the image basis."""
    q = 4-len(ss)
    found = []
    for piv in combinations(range(15), q):
        route = {0:0}
        for j, s in enumerate(ss+tuple(p+1 for p in piv)):
            if s in route:
                break
            route.update({u^s:v^(1<<j) for u,v in route.items()})
        if len(route) == 16:
            low = tuple(route[s] % (1<<len(ss)) for s in range(1, 16))
            high = tuple(route[s] >> len(ss) for s in range(1, 16))
            found.append((piv,low,high))
    return found


def base_words(words, pat):
    piv, _, high = pat
    bits = columns(words)
    salts = [0]
    for j in piv:
        salts += [x^bits[j] for x in salts]
    return np.array([b ^ salts[i] for b,i in zip(bits,high)], dtype=np.int32)


def obstruction(words, ss, xs):
    """For each choice, record exactly what the occurrence mask excludes."""
    ok = possible()
    visible = np.ones(xs.shape[1], dtype=bool)
    bad = []
    for pat in patterns(tuple(ss)):
        base = base_words(words, pat)
        labels = (xs[list(pat[1])] >> 4) ^ base[:,None]
        mask = np.bitwise_or.reduce(1 << labels, axis=0)
        fits = ok[mask & ~1]
        visible &= fits
        if not fits.all():
            bad.append((pat, int.from_bytes(np.packbits(~fits,bitorder="little").tobytes(),"little")))
    return visible, bad


def cover(bad, active):
    left = int.from_bytes(np.packbits(active,bitorder="little").tobytes(),"little")
    choices = []
    while left and bad:
        pat,mask = max(bad,key=lambda z:(z[1] & left).bit_count())
        if not (mask & left):
            break
        choices.append(pat)
        left &= ~mask
    return choices


def table(words, pat):
    piv,low,high = pat
    def indices(n):
        return [j for j in range(4) if n >> j & 1]
    routes = ", ".join(f"⟨{indices(i)}, []⟩" for i in low)
    return (f"⟨!{list(piv)}, !{[indices(i) for i in high]}, "
            f"⟨!{base_words(words, pat).tolist()}, ![{routes}]⟩⟩")


def certificates(words, k, choices, frames, tail, sparse=False, stacked=False):
    """Generate a proof per image, with the tail passed in by the caller."""
    text = ""
    for p in reversed(range(51)):
        if not frames.get(p):
            one = "(Or.inl (by kernel_check_true))"
        else:
            algorithm = "stacked" if stacked and len(frames[p]) > 1 else "sparse"
            tactic = (f"by\n  apply LocalDoubleCut.Contraction.test_of_{algorithm}\n  kernel_check_true"
                      if sparse else "by kernel_check_true")
            q = 3 if p < 16 else 2
            dim = 4*(4-q)
            inputs = ",\n  ".join(table(words, pat) for pat in frames[p])
            text += f"""private def frames{p} : List (LocalDoubleCut.Contraction.Frame {q} {dim}) := [
  {inputs}]

private def entry{p} : Sparse.Entry {dim} := ⟨scheme{p}, {choices[p]}, addr{p}⟩

private theorem ok{p} :
    LocalDoubleCut.Contraction.test grid4.rotate {k} frames{p} entry{p}
      (pool.extend plan {p}) guard {p} = true := {tactic}

private theorem resolved{p} : Star.Resolved 4 {k} (pool.extend plan {p}) guard {p} :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames{p} entry{p} (pool.extend plan {p}) guard {p} ok{p}

"""
            one = f"(Or.inr resolved{p})"
        tail = f"(Star.Tail.step (a:={p}) (by decide) {one}\n      {tail})"
    return text, tail
