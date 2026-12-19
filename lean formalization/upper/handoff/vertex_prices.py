"""Use the vertex inequalities as packed Walsh prices.

The source of the hints is the existing per-chart vertex table emitted by
batch_polar. Lean checks the extra digits, every selected price, the
dimension of each priced space, and the remaining individual exceptions.
"""
import re

import numpy as np

from vertex_walsh import spectrum


def _digits(word, n, bits):
    mask = (1 << bits) - 1
    return [(word >> (bits*i)) & mask for i in range(n)]


def _prices(text, r, d):
    n = 1 << (r+4)
    plan = text.split("private def plan")[1].split("]")[0]
    prices = [(int(w, 16), int(p, 16)) for w, p in re.findall(r"⟨(0x\w+), (0x\w+)⟩", plan)]
    old = len(prices)
    # A price of mass 100 gives 1600 - 5 * digit. The constant 321
    # leaves a margin of one after dividing the total profit by 5.
    extras = []
    entries = text.split("private def vertices")[1].split("private theorem vertexTest")[0]
    for t, edge, masks in re.findall(r"⟨⟨0, (\d+), !\[(.*?)\]⟩, ⟨(.*?)⟩⟩", entries):
        threshold = int(t)
        base = 321 + 2*sum(map(int, edge.split(", "))) - threshold*(d+1)
        scores = [int(a, 16) for a in masks.split(", ")]
        if len(scores) != 4 or not 0 <= base < (1 << 32) - (threshold << d):
            raise ValueError("invalid vertex weights")
        digits = [base + (sum(((w >> i) & 1) << j for j, w in enumerate(scores)) << d)
                  for i in range(n)]
        top = sum(v << (32*i) for i, v in enumerate(digits))
        prices.append((100, top))
        extras.append(top)
    if not extras:
        raise ValueError("expected vertex entries")
    vals, valid = [], []
    for weights, top in prices:
        mass = sum(_digits(weights, 15, 16))
        digits = _digits(top, n, 32)
        valid.append(max(digits) < 2**22 and sum(digits) < 2**26 and n*16*mass <= 2**27)
        vals.append([16*mass - 5*a for a in digits])
    score = spectrum(np.asarray(vals, dtype=np.int64).T)
    fits = np.asarray(valid) & (score.min(axis=0) >= -(2**27)) & (score.max(axis=0) < 2**27)
    score[:, ~fits] = -1
    return old, extras, score


def _choose(scores, labels, r, old, original, residual=False):
    """Keep all formerly covered lifts and pay groups of residual lifts."""
    options = original + list(range(old, scores.shape[1]))
    first = len(original)
    table = scores[:, options]
    size = 1 << (r*len(labels))
    paid = np.empty((size, len(options)), dtype=bool)
    for a in range(0, size, 4096):
        ix = np.arange(a, min(a+4096, size), dtype=np.int32)
        cols = [np.zeros_like(ix)]
        for j, s in enumerate(labels):
            lifted = s + 16*((ix >> (j*r)) % (1 << r))
            cols += [c ^ lifted for c in cols]
        paid[a:a+len(ix)] = sum(table[c] for c in cols) >= 0
    required = paid[:, :first].any(axis=1)
    left = paid.any(axis=1)
    chosen = []
    while left.any():
        gain = paid[left].sum(axis=0)
        j = int(gain.argmax())
        # One or two exceptions can be cheaper to check individually.
        if gain[j] < 4 and not (left & required).any():
            break
        if not gain[j]:
            raise ValueError("uncovered lift")
        chosen.append(options[j])
        left &= ~paid[:, j]
    if (left & required).any():
        raise ValueError("lost an exterior price")
    if residual:
        indices = [options.index(j) for j in chosen]
        return sorted(chosen), np.flatnonzero(~paid[:, indices].any(axis=1))
    return sorted(chosen)


def _address(read, p, dual):
    """Follow a lift through the original tree to find its fallback pointer."""
    from adaptive_walsh import SIMPLEX
    mask = 1 + sum(1 << (u % 16) for u in dual)
    # List.dedup keeps the last copy of each direction.
    order = list(dict.fromkeys((int(x) << 1) & mask for x in SIMPLEX[::-1]))[::-1]
    v = read(p)
    while v % 256:
        if v < 256:
            return None
        axis = v % 256
        direction = sum((((u >> 4) & axis).bit_count() & 1) << (u % 16) for u in dual)
        v = read(v//256 + order.index(direction))
    return v//256-1 if v else None


def _pairs(text, r, k):
    """Build a second bank for the images with a two-element basis."""
    import bundle_walsh
    from middle_rows import bases
    d = r+2
    count, extra, scores = _prices(text, r, d)
    hints = text.split("private def hints : Guide := #[", 1)[1].split("]", 1)[0]
    words = [int(w, 16) for w in hints.split(",")]

    def read(j):
        return (words[j//256] >> (32*(j % 256))) & 0xffffffff

    routes, slots = [], []
    for p, labels in enumerate(bases()):
        if len(labels) != 2 or read(p) < 256:
            continue
        prices, missed = _choose(scores, labels, r, count, list(range(count)), residual=True)
        pointers = {}
        for j in missed:
            x = labels[0] + 16*(int(j) % (1 << r))
            y = labels[1] + 16*(int(j) >> r)
            dual = tuple(sorted((x, y, x ^ y)))
            address = _address(read, p, dual)
            if address is None:
                break
            pointers[dual] = address
        else:
            addr = bundle_walsh.addresses(r, labels, pointers, compact=True)
            routes.append(f"private def pair{p} : Scheme {2*r} := {bundle_walsh.routes(r, labels)}")
            routes.append(f"private def loc{p} : ℕ → ℕ := {addr}")
            slots.append(f"  | {p} => some ⟨pair{p}, {prices}, loc{p}⟩")
    if not slots:
        return text
    lines = "\n\n".join(routes)
    entries = "\n".join(slots)
    codes = ",\n  ".join(map(hex, extra))
    evidence = f"""{lines}

private def pairs (p : FourSubspaces.Index) : Option (Sparse.Entry {2*r}) :=
  match p.val with
{entries}
  | _ => none

private def pairCodes : List ℕ := [
  {codes}]

private theorem pairs_ok : Pivot.Vertex.confirm {r} {k} {d} vertices pairCodes = true :=
  by kernel_check_true

"""
    text = text.replace("private def testImage", evidence + "private def testImage")
    rot = f"grid{r}.rotate" if r < 6 else "rotation6"
    previous = f"Pivot.Vertex.test {r+1} extraCodes {rot} plan guard hints bank"
    first = f"Pivot.Vertex.test {d} pairCodes {rot} plan guard hints pairs"
    if text.count(previous) != 2 or text.count(" bank covered") != 1:
        raise ValueError(f"missing sparse table for {r}/{k}")
    text = text.replace(previous, f"Pivot.Vertex.splitTest 51 ({first}) ({previous})")
    text = text.replace("Pivot.Vertex.checked_of_tests", "Pivot.Vertex.checked_of_split")
    text = text.replace("extra_ok plan guard", "pairs_ok extra_ok plan guard")
    return text.replace(" bank covered", " pairs bank covered")


def convert(text, r, k, split=False):
    """Upgrade only the sparse table entries. Keep the tree and fallback guard."""
    old = "import Levine.ChartWalshVertexPlanes\n"
    if text.count(old) != 1:
        raise ValueError("expected a vertex plane certificate")
    text = text.replace(old, "import Levine.ChartWalshVertexPrices\n")
    schemes = {i: list(map(int, labels.split(", "))) for i, labels in re.findall(
        r"private def scheme(\d+) : Scheme \d+ := ⟨\[(.*?)\],", text)}
    if not schemes and "Pivot.Parallel.Quick.test" in text:
        return text
    lengths = {len(labels) for labels in schemes.values()}
    if len(lengths) != 1:
        raise ValueError(f"mixed or absent scheme dimensions in {r}/{k}")
    d = r+4-lengths.pop()
    count, extras, scores = _prices(text, r, d)

    def bank(m):
        i, prices = m[1], m[2]
        indices = list(map(int, prices.split(", "))) if prices else []
        chosen = _choose(scores, schemes[i], r, count, indices)
        return f"⟨scheme{i}, {chosen}, addr{i}⟩"

    text, rows = re.subn(r"⟨scheme(\d+), \[(.*?)\], addr\1⟩", bank, text)
    namespace = "Pivot.Parallel.Bundle.Sparse.Basic"
    call = namespace + ".test "
    header = f"patterns{r} plan guard hints valid guard_ok"
    if rows != len(schemes) or text.count(call) != 2 or text.count(header) != 1:
        raise ValueError(f"unexpected vertex proof for {r}/{k}")
    codes = ",\n  ".join(map(hex, extras))
    evidence = f"""private def extraCodes : List ℕ := [
  {codes}]

private theorem extra_ok : Pivot.Vertex.confirm {r} {k} {d} vertices extraCodes = true :=
  by kernel_check_true

"""
    text = text.replace("private def testImage", evidence + "private def testImage")
    text = text.replace(call, f"Pivot.Vertex.test {d} extraCodes ")
    text = text.replace(namespace + ".checked_of_tests", "Pivot.Vertex.checked_of_tests")
    text = text.replace(header, f"patterns{r} (by decide +kernel) extra_ok plan guard hints valid guard_ok")
    return _pairs(text, r, k) if split and d == r+1 else text
