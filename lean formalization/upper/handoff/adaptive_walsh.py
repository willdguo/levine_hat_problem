"""Generate adaptive Walsh price certificates from the archived discovery data.

Run from the upper project with Python 3 and NumPy. For example,
python3 handoff/adaptive_walsh.py 4/1102 5/460
Add --registry to combine the given rows and the original 4/3498 proof.
Each output can be checked with Lean alone. Only the quotient and a short
list of prices enter the proof. Lean reconstructs all the branches.
"""
from argparse import ArgumentParser
from functools import lru_cache
from pathlib import Path
from zipfile import ZipFile

import numpy as np

HERE = Path(__file__).resolve().parent
OUT = HERE.parent / "Levine" / "ChartWalshData"
SIMPLEX = np.array([sum((((s & (i+1)).bit_count() & 1) << i) for i in range(15))
                    for s in range(16)], dtype=np.int32)
BITS = ((SIMPLEX[1:, None] >> np.arange(15)) & 1).astype(np.int32)


def data():
    with ZipFile(HERE / "walsh-discovery.zip") as z:
        rows = {}
        for line in z.read("levine_root_rows").splitlines():
            r, k, lower, *tail = map(int, line.split())
            assert len(tail) == r + 1 + tail[r]
            rows[r, k] = (lower, tail[:r], tail[r+1:])
        weights = np.array([list(map(int, s.split())) for s in
                            z.read("levine_root_weights").splitlines()], dtype=np.int32)
    return rows, weights


def cuts(basis):
    words = [0]
    for b in basis:
        v = ((b & 1) << 2) | ((b & 14) << 3) | ((b & 2032) << 4)
        words += [v ^ x for x in words]
    return (np.array(words, dtype=np.int32)[:, None] ^ SIMPLEX).ravel()


def caps(words, weights):
    edges = weights @ BITS
    top = np.zeros((len(words), len(weights)), dtype=np.int32)
    for exterior in SIMPLEX:
        bits = (((words & exterior)[:, None] >> np.arange(15)) & 1).astype(np.int32)
        np.maximum(top, bits @ edges.T, out=top)
    return top


def tables(top, weights):
    n = len(top)
    values = 16 * weights.sum(axis=1, dtype=np.int32) - 5 * top
    for i in range(n.bit_length()-1):
        parts = values.reshape(-1, 2, (1 << i) * len(weights))
        x, y = parts[:, 0].copy(), parts[:, 1].copy()
        parts[:, 0], parts[:, 1] = x+y, x-y
    lower = np.zeros((2*n, len(weights)), dtype=np.int32)
    lower[n:] = values
    while n > 16:
        n //= 2
        lower[n:2*n] = np.minimum(lower[2*n:3*n], lower[3*n:4*n])
    return values[0], lower


@lru_cache(None)
def stage(mask):
    labels = np.array([s for s in range(1, 16) if mask >> s & 1], dtype=np.int32)
    children = np.unique(((SIMPLEX[:, None] >> (labels-1)) & 1), axis=0)
    return labels, children


def choose(top, weights, masks):
    """Find a small set of prices meeting every terminal node of the search."""
    dc, lower = tables(top, weights)
    leaves = set()

    def visit(w, ids, steps):
        paid = dc + lower[w + ids].sum(axis=0, dtype=np.int32) >= 0
        if paid.any():
            leaves.add(np.packbits(paid).tobytes())
            return
        if w == len(top):
            raise ValueError("no available price on this lift")
        for child in ids + w * steps:
            visit(w*2, child, steps)

    for mask in masks:
        ids, steps = stage(mask)
        visit(16, ids, steps)
    if not leaves:
        return []
    incidence = np.unpackbits(np.frombuffer(b"".join(sorted(leaves)), dtype=np.uint8)
                              .reshape(len(leaves), -1), axis=1)[:, :len(weights)]
    picked = []
    missing = incidence
    while len(missing):
        j = int(missing.sum(axis=0).argmax())
        picked.append(j)
        missing = missing[missing[:, j] == 0]
    for j in picked[::-1]:
        other = [x for x in picked if x != j]
        if incidence[:, other].any(axis=1).all():
            picked = other
    return picked


def packed(xs, bits):
    assert all(0 <= int(x) < (1 << bits) for x in xs)
    return hex(sum(int(x) << (bits*i) for i, x in enumerate(xs)))


def emit(r, k, row, weights):
    lower, basis, masks = row
    top = caps(cuts(basis), weights)
    ids = choose(top, weights, masks)
    certs = ",\n  ".join(f"⟨{packed(weights[j], 16)}, {packed(top[:, j], 32)}⟩" for j in ids)
    name = f"Adaptive{r}_{k}"
    src = f"""import Levine.ChartWalshAdaptive
import Levine.Quotient.Archive.Dims{r}

namespace Levine.ChartWalshPrice.Adaptive

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def plan : Plan := ⟨{lower}, [
  {certs}]⟩

private theorem valid_plan : valid {r} {k} plan = true := by kernel_check_true
private theorem covers : complete {r} plan = true := by kernel_check_true

theorem checked{r}_{k} : PhysicalChartRanks.Checked (SpaceCensus.Archive.basis {r} {k}) :=
  checked (SpaceCensus.Archive.dims{r} {k} (by decide) (by decide)) plan valid_plan covers

end Levine.ChartWalshPrice.Adaptive
"""
    OUT.mkdir(exist_ok=True)
    (OUT / (name + ".lean")).write_text(src)
    print(name, len(ids), ids, flush=True)


def registry(keys):
    """Include only theorems with the required basis at their exact index."""
    imports = ["import Levine.MiddleRankIndex", "import Levine.ChartWalshData.Row4_3498"]
    groups = {4: ["ChartWalshPrice.checked4_3498"]}
    for r, k in sorted(set(keys)):
        imports.append(f"import Levine.ChartWalshData.Adaptive{r}_{k}")
        groups.setdefault(r, []).append(f"ChartWalshPrice.Adaptive.checked{r}_{k}")
    branches = []
    for r, names in sorted(groups.items()):
        checks = ",\n      ".join(f"Verified.single {name}" for name in names)
        branches.append(f"  | {r} => Verified.ofList [\n      {checks}]")
    src = "\n".join(imports) + """

namespace Levine.MiddleRankIndex

def walsh : (r : ℕ) → Verified r
""" + "\n".join(branches) + """
  | r => Verified.empty r

end Levine.MiddleRankIndex
"""
    (OUT / "Selection.lean").write_text(src)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("rows", nargs="+", metavar="rank/index")
    parser.add_argument("--registry", action="store_true")
    args = parser.parse_args()
    rows, weights = data()
    keys = [tuple(map(int, pair.split("/"))) for pair in args.rows]
    for r, k in keys:
        emit(r, k, rows[r, k], weights)
    if args.registry:
        registry(keys)


if __name__ == "__main__":
    main()
