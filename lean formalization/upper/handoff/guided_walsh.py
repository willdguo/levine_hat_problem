"""Supply price indices to the verified search for middle-rank lift bounds.

Run python3 -B handoff/guided_walsh.py 4/3228 from the upper directory.
Every proposed price and every split is checked again in Lean.
"""
from argparse import ArgumentParser

import numpy as np

from adaptive_walsh import OUT, SIMPLEX, caps, choose, cuts, data, packed, tables


def guide(top, weights, masks):
    dc, lower = tables(np.ascontiguousarray(top), weights)
    order = (OUT.parent / "FourSubspaceData.lean").read_text()
    order = list(map(int, order.split("#[", 1)[1].split("]", 1)[0].split(",")))
    assert len(order) == 67 and len(weights) <= len(order)
    code = [0] * len(order)

    def place(i, width, labels, steps):
        ok = dc + lower[width + labels].sum(axis=0, dtype=np.int32) >= 0
        if ok.any():
            code[i] = int(ok.argmax())
            return
        if width == len(top):
            raise ValueError("unpaid terminal")
        start = len(code)
        code[i] = start
        code.extend([0] * len(steps))
        for j, child in enumerate(labels + width * steps):
            place(start + j, 2 * width, child, steps)

    for mask in masks:
        labels = np.array([s for s in range(1, 16) if mask >> s & 1], dtype=np.int32)
        # List.dedup retains the last occurrence of a direction.
        directions = list(dict.fromkeys((int(x) << 1) & mask for x in SIMPLEX[::-1]))[::-1]
        steps = (np.array(directions, dtype=np.int32)[:, None] >> labels) & 1
        place(order.index(mask), 16, labels, steps)
    return code


def emit(rows, weights, rank, index):
    cost, basis, masks = rows[rank, index]
    top = caps(cuts(basis), weights)
    ids = choose(top, weights, masks)
    code = guide(top[:, ids], weights[ids], masks)
    blocks = ",\n  ".join(packed(code[i:i+256], 32) for i in range(0, len(code), 256))
    certs = ",\n  ".join(f"⟨{packed(weights[j], 16)}, {packed(top[:, j], 32)}⟩" for j in ids)
    name = f"Guided{rank}_{index}"
    print(name, len(ids), len(code), flush=True)
    src = f"""import Levine.ChartWalshGuide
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
private theorem all_lifts : guided {rank} plan hints = true := by kernel_check_true

theorem checked : PhysicalChartRanks.Checked (Archive.basis {rank} {index}) :=
  Adaptive.checked (Archive.dims{rank} {index} (by decide) (by decide)) plan
    (valid_of_fast patterns{rank} valid_prices) (complete_of_guided all_lifts)

end Levine.ChartWalshPrice.{name}
"""
    (OUT / (name + ".lean")).write_text(src)


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("keys", nargs="+", metavar="rank/index")
    args = parser.parse_args()
    rows, weights = data()
    for key in args.keys:
        emit(rows, weights, *map(int, key.split("/")))
