"""Find non-graphic leaves of a Walsh search and emit Lean witnesses.

For example, run python3 -B handoff/mixed_walsh.py 4/2817 from the
upper project. Choosing pivots and minimizing price lists have no role
in the soundness argument. All proposals are checked in Lean.
"""
from argparse import ArgumentParser
from random import Random

from adaptive_walsh import OUT, caps, choose, cuts, data, packed
from middle_rows import forbidden_roster, minor
from pivot_walsh import plan_tree


def find_minor(words, dual, seed):
    active = [i for i in range(len(words))
              if all((x & i).bit_count() % 2 == 0 for x in dual)]
    rng = Random(seed)
    order = list(range(15))
    for _ in range(350):
        rest = []
        xs = active
        for e in order:
            if len(xs) == 16:
                break
            ys = [i for i in xs if not words[i] & (1 << e)]
            if len(ys) != len(xs):
                xs = ys
                rest.append(e)
        units = []
        for e in order:
            coords = [sum(((words[i] >> t) & 1) << j for j, t in enumerate(units + [e]))
                      for i in xs]
            if len(set(coords)) > 1 << len(units):
                units.append(e)
            if len(units) == 4:
                break
        rows = [xs[coords.index(1 << j)] for j in range(4)]
        used = 0
        for e in range(15):
            used |= 1 << sum(((words[i] >> e) & 1) << j for j, i in enumerate(rows))
        if not any(used & v == used for v in forbidden_roster()):
            pivots = sum(1 << j for j in units + rest)
            missing = [i for i, x in enumerate(words) if x and not x & pivots]
            record = dict(rows=rows, units=units, rest=rest, missing=missing)
            minor(record, words)
            return f"⟨⟨!{rows}, !{units}, {rest}⟩, {missing}⟩"
        rng.shuffle(order)
    raise ValueError(f"no minor found for {dual}")


def emit(rows, weights, r, k, out=OUT):
    cost, basis, masks = rows[r, k]
    raw = cuts(basis)
    words = list(map(int, raw))
    top = caps(raw, weights)
    exceptions = {}
    witnesses = []

    def handle(dual):
        witness = find_minor(words, dual, k + 100000 * sum(dual))
        if witness not in witnesses:
            witnesses.append(witness)
        exceptions[dual] = witnesses.index(witness)

    ids = choose(top, weights, masks, on_missing=handle)
    if not ids:
        ids = [0]
    code = plan_tree(top[:, ids], weights[ids], masks, exceptions)
    used = sorted({j for j in code if j < 256})
    ids = [ids[j] for j in used]
    code = [used.index(j) if j < 256 else j for j in code]
    blocks = ",\n  ".join(packed(code[i:i+256], 32) for i in range(0, len(code), 256))
    certs = ",\n  ".join(f"⟨{packed(weights[j], 16)}, {packed(top[:, j], 32)}⟩" for j in ids)
    minors = ",\n  ".join(witnesses)
    name = f"Mixed{r}_{k}"
    print(name, len(ids), len(witnesses), len(code), flush=True)
    text = f"""import Levine.ChartWalshMixed
import Levine.Quotient.Archive.Dims{r}

namespace Levine.ChartWalshPrice.{name}

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def plan : Plan := ⟨{cost}, [
  {certs}]⟩

private def minors : List (Pivot.Minor {r}) := [
  {minors}]

private def hints : Guide := #[
  {blocks}]

private theorem valid_prices : fastValid {r} {k} plan = true := by kernel_check_true
private theorem valid_minors : minors.all (fun v => v.receipt.static (field (r:={r}) {k})) = true :=
  by kernel_check_true
private theorem all_lifts : Pivot.Mixed.check plan minors hints = true := by kernel_check_true

theorem checked : PhysicalChartRanks.Checked (Archive.basis {r} {k}) :=
  Pivot.Mixed.checked (Archive.dims{r} {k} (by decide) (by decide))
    patterns{r} plan minors hints valid_prices valid_minors all_lifts

end Levine.ChartWalshPrice.{name}
"""
    (out / (name + ".lean")).write_text(text)


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("keys", nargs="+", metavar="rank/index")
    args = parser.parse_args()
    rows, weights = data()
    for key in args.keys:
        emit(rows, weights, *map(int, key.split("/")))
