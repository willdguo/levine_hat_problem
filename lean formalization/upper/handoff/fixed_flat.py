"""Optional compact signed-cut certificates for the fixed-space generator.

The Lean checker validates each copied profile against its original bank
entry and the chosen cap against all 1,024 orientations. Selection is an
untrusted optimization. A poor mask only makes the inequality fail.
"""
import numpy as np

from rank4 import termanalyze as signed


def _tree(words):
    if len(words) == 1:
        return f".leaf {words[0]}"
    mid = len(words) // 2
    return f".node {mid} ({_tree(words[:mid])})\n    ({_tree(words[mid:])})"


def _pack(profile):
    cap = int(profile.max())
    width = cap.bit_length()
    word = 0
    for j in range(width):
        plane = np.packbits((profile >> j) & 1, bitorder="little")
        word |= int.from_bytes(plane.tobytes(), "little") << (1024 * j)
    return cap, width, hex(word)


def _select(cuts, negative, special):
    # One member of every complementary pair. On the omitted words use
    # a uniform upper bound. Exact checks reduce the sum by cap - value.
    n = len(cuts) // 2
    profiles = np.array([signed.width(int(c))[2] for c in cuts[:n]])
    caps = profiles.max(axis=1)
    deficit = int(caps.sum()) - 6 * n
    if deficit <= 0:
        return 0
    orientation = np.arange(1024)[None, :] ^ signed.Z[negative[:n], None]
    gains = caps[:, None] - profiles[np.arange(n)[:, None], orientation]
    gains = np.ascontiguousarray(gains.T)
    top = int(caps.max())
    remaining = np.full(1024, deficit, dtype=np.int64)
    for z, _ in special:
        remaining[int(z)] = 0
    # Only residuals below the maximum attainable gain can change a
    # candidate's score. Update those columns and preserve tie-breaking.
    active = np.minimum(remaining, top).astype(np.int16)
    score = np.minimum(gains, active[:, None]).sum(axis=0)
    mask = 0
    while remaining.max() > 0:
        i = int(score.argmax())
        if score[i] <= 0:
            raise ValueError("an orientation needs an individual price")
        remaining = np.maximum(remaining - gains[:, i], 0)
        new = np.minimum(remaining, top).astype(np.int16)
        changed = np.flatnonzero(new != active)
        if len(changed):
            subset = gains[changed]
            score -= (np.minimum(subset, active[changed, None]) -
                      np.minimum(subset, new[changed, None])).sum(axis=0)
        active = new
        score[i] = 0
        mask |= 1 << i
    return mask


def build(targets, ids, specials, bank, *, chart=None):
    """Return the shared Lean definitions, per-row local tags and exact masks.

    Emit the definitions in a module importing Levine.SignedStarFlat and
    the selected bank. In each row use the corresponding list of tags and
    Data.flat flatValid mask for Certificate (flatBook.profile bank) prices.
    """
    if len(targets) != len(specials):
        raise ValueError("expected one list of individual prices per layout")
    # A full chart is a binary vector space. Its sorted indices commute
    # with XOR, so the cut lookup in each layout needs only basis entries.
    cuts = sorted(chart if chart is not None else
                  {int(c) for stars in targets for c in signed.local(stars)[2]})
    if not cuts:
        raise ValueError("a compact profile book needs at least one layout")
    local_id = {c: i for i, c in enumerate(cuts)}
    planes = []
    headers = 0
    for i, c in enumerate(cuts):
        cap, width, word = _pack(signed.width(c)[2])
        tag = int(ids[c])
        if not (0 <= tag < 65536 and 0 <= c < 32768 and cap < 16 and width < 8):
            raise ValueError(f"out of range compact profile for cut {c}")
        headers |= (tag | (c << 16) | (cap << 31) | (width << 35)) << (38 * i)
        planes.append(word)
    rows, masks = [], []
    for stars, special in zip(targets, specials):
        _, _, local, neg = signed.local(stars)
        rows.append([local_id[int(c)] for c in local])
        masks.append(_select(local, neg, special))
    text = f"""open SignedStarTerminal

def flatBook : Flat.Book :=
  ⟨{len(cuts)}, {hex(headers)}, {_tree(planes)}⟩

theorem flatValid : flatBook.valid {bank} = true := by kernel_check_true
"""
    return text, rows, masks
