"""Generate packed Walsh lift certificates for middle-rank quotients.

Pass rank/index/depth for each desired certificate. The final depth
directions are checked simultaneously. If no set of seven available
prices pays every terminal, try the adaptive multi-price search instead.
The external search only supplies data to the Lean checker.
"""
from argparse import ArgumentParser

import numpy as np

from adaptive_walsh import OUT, caps, choose, cuts, data, packed, tables
from rank_seven_thirteen import pack, tree


def emit(rows, weights, r, k, depth):
    cost, basis, masks = rows[r, k]
    top = caps(cuts(basis), weights)
    ids = choose(top, weights, masks)
    if not 1 <= len(ids) <= 7:
        raise ValueError(f"need between one and seven prices, got {ids}")
    _, lower = tables(top, weights)
    for start in (8, 4, 2, 1):
        lower[start:2*start] = np.minimum(lower[2*start:3*start], lower[3*start:4*start])
    slots = [i % len(ids) for i in range(7)]
    code = lower[:, [ids[j] for j in slots]].astype(np.int64) + (1 << 18)
    if code.min() < 0 or code.max() > 524288:
        raise ValueError("lower bounds outside the supported digit range")
    words = [pack(list(map(int, row)), 32) for row in code]
    certs = ",\n  ".join(f"⟨{packed(weights[j], 16)}, {packed(top[:, j], 32)}⟩" for j in ids)
    model = ", ".join(f"models {j}" for j in slots)
    parts = "\n".join(f"""private theorem entry{j} :
    input.cache {r} {j} = true ∧ input.price {r} {k} {j} = true :=
  ⟨by kernel_check_true, by kernel_check_true⟩""" for j in range(len(ids)))
    uses = "\n".join(f"  · exact entry{j}" for j in slots)
    name = f"Parallel{r}_{k}"
    blocks = "\n".join("  " + line for line in tree(words, 224).splitlines())
    text = f"""import Levine.ChartWalshParallelData
import Levine.Quotient.Archive.Dims{r}

namespace Levine.ChartWalshPrice.{name}
open Parallel PhysicalCutMasks.Exterior SpaceCensus
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def models : Fin {len(ids)} → Certificate := ![
  {certs}]

private def input : Data where
  blocks :=
{blocks}
  model := ![{model}]
  slot := !{slots}

private theorem packed : input.digits {r} = true := by kernel_check_true
{parts}

private theorem valid : (input.bank {r}).Valid {r} {k} := by
  apply input.valid packed
  intro j
  fin_cases j
{uses}

private theorem search :
    covers {r} {cost} [input.bank {r}] (fun _ => {depth}) = true := by kernel_check_true

theorem checked : PhysicalChartRanks.Checked (Archive.basis {r} {k}) :=
  of_covers (Archive.dims{r} {k} (by decide) (by decide)) Adaptive.patterns{r}
    [input.bank {r}] (by simpa using valid) (fun _ => {depth}) search (by decide +kernel)

end Levine.ChartWalshPrice.{name}
"""
    if r == 6:
        # Separate the fifteen three-dimensional projections. The other
        # proper projections have at most four choices per direction.
        cuts_at = [0, 16, 32, 51, *range(52, 68)]
        labels = []
        body = f"""private def query (a : ℕ) :=
  if h : a < 67 then test {r} {cost} [input.bank {r}] ⟨a,h⟩ {depth} else false

open SpaceCensus.CensusTable
"""
        for a, b in zip(cuts_at, cuts_at[1:]):
            labels.append(f"part{a}")
            body += f"""private theorem part{a} : Holds query {a} {b} :=
  @tile query {a} {b-a} (by kernel_check_true)
"""
        def merge(xs):
            if len(xs) == 1:
                return xs[0]
            mid = len(xs) // 2
            return f"(join {merge(xs[:mid])} {merge(xs[mid:])})"
        text = text.split("private theorem search")[0] + body + f"""
private theorem all : Holds query 0 67 :=
  {merge(labels)}

theorem checked : PhysicalChartRanks.Checked (Archive.basis {r} {k}) := by
  apply Parallel.checked (cost := {cost}) (Archive.dims{r} {k} (by decide) (by decide))
    Adaptive.patterns{r} (by decide +kernel) [input.bank {r}] (by simpa using valid)
  intro p
  refine ⟨{depth}, ?_⟩
  simpa only [query, dif_pos p.isLt, Fin.eta] using all p.val (Nat.zero_le _) p.isLt

end Levine.ChartWalshPrice.{name}
"""
    (OUT / (name + ".lean")).write_text(text)
    print(name, ids, flush=True)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("rows", nargs="+", metavar="rank/index/depth")
    args = parser.parse_args()
    rows, weights = data()
    for triple in args.rows:
        emit(rows, weights, *map(int, triple.split("/")))


if __name__ == "__main__":
    main()
