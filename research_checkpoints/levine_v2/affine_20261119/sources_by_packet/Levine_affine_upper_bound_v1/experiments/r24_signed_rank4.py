"""Integer certificate for the two exceptional four-generator syndrome types.

Each physical vertex defines a 15-bit word listing the positions of its
incident edges. These words cover every position exactly twice. Their span
together with the Walsh word space D must be the prescribed preimage W.
The depth-first search enumerates all such multisets, including repetitions.
"""

from fractions import Fraction
from itertools import product

import numpy as np


POSITIONS = range(1, 16)
BASIS = (1, 2, 4, 8)
FREE_POSITIONS = tuple(v for v in POSITIONS if v not in BASIS)
FULL = (1 << 15)-1
PENALTIES = (2, 3, 4)


def span(generators):
    words = {0}
    for generator in generators:
        words.update([x ^ generator for x in words])
    return words


WALSH_SPACE = span(sum(1 << (v-1) for v in POSITIONS if (u & v).bit_count() % 2)
                   for u in BASIS)


def lift(syndrome):
    return sum(1 << (v-1) for i, v in enumerate(FREE_POSITIONS) if syndrome >> i & 1)


def graphs(generators):
    preimage = span([*WALSH_SPACE, *(lift(s) for s in generators)])
    words = sorted(preimage - {0})
    choices = [[(i, w) for i, w in enumerate(words) if w >> v & 1] for v in range(15)]
    def visit(need_two, need_one_or_two, selected, first):
        if not need_one_or_two:
            if span([*WALSH_SPACE, *selected]) == preimage:
                edges = [tuple(i for i, w in enumerate(selected) if w >> v & 1) for v in range(15)]
                assert all(len(edge) == 2 for edge in edges)
                yield edges
            return
        pivot = need_one_or_two & -need_one_or_two
        for i, w in choices[pivot.bit_length()-1]:
            if i < first or w & ~need_one_or_two:
                continue
            remains = need_one_or_two & ~(w & ~need_two)
            # While the pivot still needs a second incidence, enumerate its
            # two words in nondecreasing order. Full positions forbid later hits.
            yield from visit(need_two & ~w, remains, selected+[w], i if pivot & remains else 0)

    yield from visit(FULL, FULL, [], 0)


def root_patterns():
    words = np.array([[(-1)**((u & v).bit_count() % 2) for v in POSITIONS]
                      for u in range(16)], dtype=np.int8)
    roots = np.unique(np.array([(a-b)//2 for a in words for b in words]), axis=0)
    assert roots.shape == (241, 15)
    return roots


def orientation_representatives():
    # Multiplying B by a signed Walsh word preserves the score envelope:
    # multiply both endpoint Walsh words by that word and swap if needed.
    fixed = (1, 2, 3, 4, 8)
    gauges = {tuple(sign * (-1)**((u & v).bit_count() % 2) for v in fixed)
              for u in range(16) for sign in (-1, 1)}
    assert len(gauges) == 32
    varying = [v-1 for v in POSITIONS if v not in fixed]
    signs = np.ones((2**len(varying), 15), dtype=np.int8)
    signs[:, varying] = np.array(list(product((-1, 1), repeat=len(varying))), dtype=np.int8)
    return signs


def signed_caps(edges, roots, orientations):
    size = max(max(e) for e in edges) + 1
    # Y and -Y have the same optimized score after swapping the root.
    cut_words = np.array([(-1, *w) for w in product((-1, 1), repeat=size-1)], dtype=np.int8)
    b = np.array([(cut_words[:, i]-cut_words[:, j])//2 for i, j in edges], dtype=np.int8).T
    overlap = np.abs(b) @ np.abs(roots.T)
    agreement = (1-2*np.abs(b)) @ (1-2*np.abs(roots.T))
    best = [None]*len(PENALTIES)
    omitted_best = None
    for start in range(0, len(orientations), 64):
        oriented = b[None, :, :] * orientations[start:start+64, None, :]
        # Inner products and overlap counts lie in [-15,15]; their difference
        # lies in [0,30]. Promote to int32 before taking the penalized score.
        negative = ((overlap - oriented @ roots.T)//2).astype(np.int32)
        for i, k in enumerate(PENALTIES):
            envelope = (agreement - k*negative).max(axis=2)
            numerator = int(envelope.sum(axis=1, dtype=np.int64).max())
            best[i] = numerator if best[i] is None else max(best[i], numerator)
        full_score = agreement - 8*negative
        for v in range(15):
            cut_agreement = ((1-2*np.abs(b[None, :, None, v]))
                             * (1-2*np.abs(roots[None, None, :, v])))
            wrong_sign = oriented[:, :, None, v]*roots[None, None, :, v] < 0
            omitted = (full_score - cut_agreement + 8*wrong_sign).max(axis=2)
            numerator = int(omitted.sum(axis=1, dtype=np.int64).max())
            omitted_best = numerator if omitted_best is None else max(omitted_best, numerator)
    return tuple(Fraction(n, 15*len(cut_words)) for n in best), Fraction(omitted_best, 14*len(cut_words))


if __name__ == "__main__":
    roots = root_patterns()
    orientations = orientation_representatives()
    cases = [
        ((93,), 1, (Fraction(47,80), Fraction(263,480), Fraction(61,120)), Fraction(51,112)),
        ((1,92), 37, (Fraction(37,60), Fraction(71,120), Fraction(17,30)), Fraction(9,16)),
    ]
    for generators, count, expected, omitted_expected in cases:
        values = [signed_caps(edges, roots, orientations) for edges in graphs(generators)]
        assert len(values) == count
        caps = tuple(map(max, zip(*(v[0] for v in values))))
        omitted = max(v[1] for v in values)
        assert caps == expected, (generators, caps, expected)
        assert omitted == omitted_expected, (generators, omitted)
        print(f"Orbit {generators}, {count} realizations. Caps for penalties {PENALTIES}:", *caps)
        print(f"With one arbitrary position omitted, penalty 8:", omitted)
