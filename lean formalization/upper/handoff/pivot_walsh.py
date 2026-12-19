"""Propose a tree of linear forms and exterior prices for Lean to check.

Run python3 -B handoff/pivot_walsh.py 6/112 from the upper project.
Any failure in the heuristics here can only produce a rejected proposal.
"""
from argparse import ArgumentParser

import numpy as np

from adaptive_walsh import OUT, SIMPLEX, caps, choose, cuts, data, packed, tables


def plan_tree(top, prices, masks, exceptions=None):
    """Indices in a branch form one affine set per nonzero syndrome.

    Two forms with the same restriction to the difference space yield
    the same children up to a permutation. Try just one of each. Prefer
    a split that pays as many children as possible, then one with the
    smallest total deficit on the unpaid children.
    """
    dc, table = tables(np.ascontiguousarray(top), prices)
    vals = table[len(top):]
    n = len(top) // 16
    parity = np.array([i.bit_count() & 1 for i in range(n)])
    order = (OUT.parent / "FourSubspaceData.lean").read_text()
    order = list(map(int, order.split("#[", 1)[1].split("]", 1)[0].split(",")))
    assert len(order) == 67 and len(prices) <= 256
    code = [0] * len(order)

    def place(i, idx, directions, avail):
        values = vals[idx]
        paid = dc + values.min(axis=1).sum(axis=0) >= 0
        if paid.any():
            code[i] = int(paid.argmax())
            return
        # The zero image has only the zero lift. Fix the bits of that
        # lift explicitly so that the minor checker sees its singleton.
        if idx.shape[0] == 0 and idx.shape[1] > 1:
            assert len(directions) == 1
            code[i] = 256 * len(code) + idx.shape[1] // 2
            code.append(0)
            place(len(code) - 1, idx[:, ::2], directions, avail)
            return
        if idx.shape[1] == 1:
            if exceptions is not None:
                code[i] = 256 * (1 + exceptions[tuple(map(int, idx[:, 0]))])
                return
            raise ValueError("no proposed price at a full lift")
        forms = parity[avail[:, None] & ((idx[0] ^ idx[0, 0]) >> 4)]
        patterns, pivots = np.unique(forms, axis=0, return_index=True)
        best = None
        for d, bits in zip(avail[pivots], patterns):
            if not bits.any():
                continue
            offset = parity[d & (idx[:, 0] >> 4)]
            lo, hi = values[:, bits == 0].min(axis=1), values[:, bits == 1].min(axis=1)
            scores = dc + lo.sum(axis=0) + (directions ^ offset) @ (hi - lo)
            deficit = np.maximum(0, -scores.max(axis=1))
            key = np.count_nonzero(deficit), deficit.sum()
            if best is None or key < best[0]:
                best = key, int(d), scores
            if not key[0]:
                break
        _, d, scores = best
        start = len(code)
        code[i] = 256 * start + d
        code.extend([0] * len(directions))
        bits = parity[d & (idx >> 4)]
        for j, (a, score) in enumerate(zip(directions, scores)):
            if score.max() >= 0:
                code[start+j] = int((score >= 0).argmax())
            else:
                nxt = idx[bits == a[:, None]].reshape(len(idx), -1)
                place(start+j, nxt, directions, avail[pivots])

    for mask in masks:
        syndromes = np.array([s for s in range(1, 16) if mask >> s & 1], dtype=np.int32)
        # Lean's List.dedup keeps the last occurrence.
        dirs = list(dict.fromkeys((int(x) << 1) & mask for x in SIMPLEX[::-1]))[::-1]
        directions = (np.array(dirs)[:, None] >> syndromes) & 1
        idx = syndromes[:, None] + 16 * np.arange(n)
        place(order.index(mask), idx, directions, np.arange(n))
    return code


def emit(rows, weights, rank, index, out=OUT):
    cost, basis, masks = rows[rank, index]
    top = caps(cuts(basis), weights)
    ids = choose(top, weights, masks)
    code = plan_tree(top[:, ids], weights[ids], masks)
    # A different set of cuts can make most of the prices chosen for
    # the original coordinate order unnecessary. Retain only references
    # that occur in the final tree, leaving child pointers untouched.
    used = sorted({j for j in code if j < 256})
    ids = [ids[j] for j in used]
    code = [used.index(j) if j < 256 else j for j in code]
    blocks = ",\n  ".join(packed(code[i:i+256], 32) for i in range(0, len(code), 256))
    certs = ",\n  ".join(f"⟨{packed(weights[j], 16)}, {packed(top[:, j], 32)}⟩" for j in ids)
    name = f"Pivot{rank}_{index}"
    print(name, len(ids), len(code), flush=True)
    src = f"""import Levine.ChartWalshPivotSearch
import Levine.Quotient.Archive.Dims{rank}

namespace Levine.ChartWalshPrice.{name}
open Adaptive SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def plan : Plan := ⟨{cost}, [
  {certs}]⟩

private def hints : Guide := #[
  {blocks}]

private theorem valid_prices : fastValid {rank} {index} plan = true := by kernel_check_true
private theorem all_lifts : Pivot.check {rank} plan hints = true := by kernel_check_true

theorem checked : PhysicalChartRanks.Checked (Archive.basis {rank} {index}) :=
  Pivot.checked (Archive.dims{rank} {index} (by decide) (by decide))
    patterns{rank} plan hints valid_prices all_lifts

end Levine.ChartWalshPrice.{name}
"""
    (out / (name + ".lean")).write_text(src)


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("keys", nargs="+", metavar="rank/index")
    args = parser.parse_args()
    rows, weights = data()
    for key in args.keys:
        emit(rows, weights, *map(int, key.split("/")))
