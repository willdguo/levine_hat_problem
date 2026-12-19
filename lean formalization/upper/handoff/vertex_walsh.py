"""Select vertex inequalities for exceptional masks in any supported dimension.

These are hints to ChartWalshVertex.lean. The bound used for every mask
is checked against all cuts of the chart before it is available as a hint.
"""
from functools import lru_cache
import json
from pathlib import Path
import re
import tarfile

import numpy as np


@lru_cache(None)
def pool():
    """Collect the original star prices independently of later selections."""
    path = Path(__file__).resolve().with_name("middle-rank-replay.tar.gz")
    keys = set()
    with tarfile.open(path) as data:
        for member in data:
            if not re.fullmatch(r"levine_middle_hybrid[456]_\w+\.jsonl", member.name):
                continue
            for line in data.extractfile(member):
                for tags in json.loads(line)["levels"].values():
                    keys.update(tag for tag in tags if tag.startswith("P"))
    rows = np.array([list(map(int,tag[1:].split(","))) for tag in sorted(keys)], dtype=np.int32)
    # Four planes suffice for the loss at each cut.
    return rows[(rows[:, 16] == 0) & (rows[:, 15] < 16)]


def spectrum(values):
    result = values.copy()
    for j in range(len(result).bit_length()-1):
        parts = result.reshape(-1, 2, result.shape[1] << j)
        a, b = parts[:, 0].copy(), parts[:, 1].copy()
        parts[:, 0], parts[:, 1] = a+b, a-b
    return result


def choose(r, words, duals):
    entries = pool()
    deg = ((np.asarray(words, dtype=np.int32)[:, None] >> np.arange(15)) & 1).astype(np.int32)
    size = max(map(len, duals)) + 1
    normals = np.zeros((len(duals), size), dtype=np.int32)
    rank = []
    for j, dual in enumerate(duals):
        n = len(dual)+1
        assert n & (n-1) == 0 and size % n == 0
        normals[j] = [0, *dual] * (size//n)
        rank.append(r+4-(n.bit_length()-1))
    rank = np.array(rank, dtype=np.int32)
    coverage = []
    for off in range(0, len(entries), 128):
        prices = entries[off:off+128]
        e, t = prices[:, :15], prices[:, 15]
        loss = np.maximum(0, t - deg @ e.T)
        loss[0] = 0
        f = spectrum(loss)
        budget = (rank[:, None]+1)*t - 2*e.sum(axis=1, dtype=np.int32)
        coverage.append(sum(f[col] for col in normals.T) < size*budget)
    covered = np.concatenate(coverage, axis=1)
    left = np.ones(len(duals), dtype=bool)
    receipts, indices = [], {}
    while left.any() and len(receipts) < 16:
        gain = covered[left].sum(axis=0)
        j = int(gain.argmax())
        # A single cheap obstruction is preferable to a large extra table.
        if gain[j] < 4:
            break
        for i in np.flatnonzero(left & covered[:, j]):
            indices[duals[i]] = len(receipts)
        left &= ~covered[:, j]
        edges = list(map(int, entries[j, :15]))
        threshold = int(entries[j, 15])
        loss = [max(0, threshold-int(x)) for x in deg @ entries[j, :15]]
        loss[0] = 0
        planes = [sum(((a >> bit) & 1) << i for i,a in enumerate(loss)) for bit in range(4)]
        fields = ", ".join(map(hex, planes))
        receipts.append(f"⟨⟨0, {threshold}, !{edges}⟩, ⟨{fields}⟩⟩")
    return receipts, indices


def produce(r, k, words, exceptions):
    import batch_polar as bp
    duals = list(exceptions)
    tables, paid = choose(r, words, duals)
    if not tables:
        raise ValueError("no reusable vertex prices")
    other = {d:i for i,d in enumerate(d for d in duals if d not in paid)}
    if other:
        try:
            text = bp.produce(r, k, words, list(other))
        except ValueError:
            text = bp.signed_cases(r, k, words, other)
        text = text.replace("guard", "remaining")
    else:
        text = f"""private def remaining (_ _ : ℕ) := false

private theorem remaining_ok : Pivot.Spaces.Safe {r} {k} remaining := by
  intro n i j _ _ _ _ a m _ h
  contradiction

"""
    for dual in exceptions:
        exceptions[dual] = 2*paid[dual]+1 if dual in paid else 2*other[dual]
    values = ",\n  ".join(tables)
    print(f"Vertex prices {len(tables)}, masks {len(paid)} of {len(duals)}", flush=True)
    return text + f"""private def vertices : Array Pivot.Vertex.Table := #[
  {values}]

private theorem vertexTest : vertices.toList.all (Pivot.Vertex.Table.test {r} {k}) = true :=
  by kernel_check_true

private def guard := Pivot.Spaces.alternate remaining (Pivot.Vertex.check {r} vertices)

private theorem guard_ok : Pivot.Spaces.Safe {r} {k} guard :=
  Pivot.Spaces.Safe.alternate remaining_ok (Pivot.Vertex.safe patterns{r}
    (Archive.dims{r} {k} (by decide) (by decide)) (by decide +kernel) vertices vertexTest)

"""
