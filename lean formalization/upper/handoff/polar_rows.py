"""Reproduce all rank-four signed parity rows with Python 3.11+.

Run without options to compare the committed Lean source, or with
--write to regenerate it. Lean verifies the generated proofs separately.
"""

import argparse
import json
from pathlib import Path

if __package__:
    from . import middle_rows as m, polar
else:
    import middle_rows as m
    import polar


def report(src):
    r, k, mass = src["r"], src["k"], src["m"]
    words = m.chart(r, k, mass)
    tables = {}
    for z in src["polar"]:
        mask = m.normals(r)[z]
        assert mask not in tables
        proof = polar.groups(words, mask)
        if proof is None:
            raise ValueError(f"no parity argument for chart {k}, normal {z}")
        tables[mask] = proof
    path, checks, tickets = m.exterior_inputs(src, tables)
    name = f"R{r}K{k}"
    descriptions = ",\n    ".join(tickets)
    reports = ",\n    ".join(f"⟨{hex(mask)}, {gs}⟩" for mask, gs in tables.items())
    return f"""namespace Levine.LocalDoubleCut.Polar.{name}
open SpaceCensus

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

{checks}

private def tickets : List Outer.Ticket := [
    {descriptions}]

private def reports : List (Polar.Report {r}) := [
    {reports}]

private def path : Routing := {path}

private theorem pricesOK : tickets.all (Outer.valid {r} {k}) = true := by kernel_check_true

private theorem signedOK : reports.all (fun z => Polar.paid {k} z.1 z.2) = true :=
  by kernel_check_true

private theorem complete : (List.finRange 67).all (Polar.test {mass} cert tickets reports path) = true :=
  by kernel_check_true

theorem result : PhysicalChartRanks.Checked (Archive.basis {r} {k}) := by
  apply Polar.checked Fast.agrees_{m.GEOMETRY[r]} ChartWalshPrice.Adaptive.patterns{r}
    (Archive.dims{r} {k} (by decide) (by decide)) (by decide) MarkedCutTable.all_words
    cert tickets path valid pricesOK reports signedOK
  exact fun a => List.all_eq_true.mp complete a (List.mem_finRange a)

end Levine.LocalDoubleCut.Polar.{name}
"""


def generate():
    rows = {}
    for line in (m.HERE / "middle-polar.jsonl").read_text().splitlines():
        src = json.loads(line)
        key = src["r"], src["k"]
        assert key[0] == 4 and key not in rows and src["m"] == 54
        rows[key] = src
    keys = list(rows)
    modules = []
    header = """import Levine.LocalDoubleFastTables
import Levine.LocalDoublePolarRoute
import Levine.MarkedCutTests

"""
    # Keep the denser proofs at the end in smaller groups.
    for a, b in zip([0, 6, 16, 26, 36, 46, 55, 63, 70, 76, 81, 85],
                    [6, 16, 26, 36, 46, 55, 63, 70, 76, 81, 85, 88], strict=True):
        group = keys[a:b]
        name = f"R4Batch{len(modules) + 1}"
        modules.append((name, group))
        yield name, header + "\n".join(report(rows[key]) for key in group)
    assert len(rows) == 88 and sum(len(row["polar"]) for row in rows.values()) == 227
    yield "Selection", m.selection(sorted(rows), modules, "LocalDoublePolarData",
                                   "Levine.LocalDoubleCut.Polar")


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--write", action="store_true")
    cli.add_argument("--out", type=Path, default=m.ROOT / "LocalDoublePolarData")
    args = cli.parse_args()
    if not __debug__:
        cli.error("run without -O so assertions stay enabled")
    if args.write:
        args.out.mkdir(parents=True, exist_ok=True)
    for name, text in generate():
        dest = args.out / f"{name}.lean"
        if args.write:
            dest.write_text(text)
        elif text != dest.read_text():
            raise ValueError(f"generated output differs from {dest}")
    print("88 signed parity rows " + ("written" if args.write else "reproduced"))


if __name__ == "__main__":
    main()
