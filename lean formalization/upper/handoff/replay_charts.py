"""Recheck a published chart shard with the upper project's pinned Lean toolchain."""
import argparse
import csv
import hashlib
import os
from pathlib import Path
import re
import subprocess

MANIFEST = Path(__file__).with_name("chart_shards.tsv")
FIELDS = "run_id shard job_id commit size chart sha256 status".split()
AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
FORBIDDEN = re.compile(r"\b(?:axiom|admit|sorry|sorryAx|native_decide|unsafe|ofReduceBool)\b")


def module(rank, key):
    return f"Levine.ChartWalshData.StarBatch{rank}_{key}"


def source(rank, key):
    return Path(*module(rank, key).split(".")).with_suffix(".lean")


def load(path=MANIFEST):
    groups, pins, seen = {}, {}, {}
    with path.open(newline="", encoding="utf-8") as stream:
        rows = csv.DictReader(stream, delimiter="\t")
        if rows.fieldnames != FIELDS:
            raise ValueError(f"Unexpected header in {path}")
        for row in rows:
            run, shard, job, commit, size, chart, sha, status = (row[k] for k in FIELDS)
            if not (re.fullmatch(r"[456]/(0|[1-9]\d*)", chart)
                    and re.fullmatch("[0-9a-f]{64}", sha) and re.fullmatch("[0-9a-f]{40}", commit)
                    and int(run) > 0 and int(shard) >= 0 and int(job) > 0 and int(size) > 0
                    and status in {"new", "graph_batch", "repeat"}):
                raise ValueError(f"Malformed record on line {rows.line_num}")
            group = int(run), int(shard)
            case = tuple(map(int, chart.split("/")))
            pin = job, commit, int(size)
            entries = groups.setdefault(group, {})
            if (pins.setdefault(group, pin) != pin or case in entries
                    or (status == "repeat") != (case in seen) or seen.setdefault(case, sha) != sha):
                raise ValueError(f"Inconsistent entry on line {rows.line_num}")
            entries[case] = sha
    if not groups or any(len(cases) != pins[g][2] for g, cases in groups.items()):
        raise ValueError(f"Empty or incomplete shard in {path}")
    return groups


def code(cases):
    lines = [f"import {module(*c)}" for c in cases]
    lines += ["import Levine.OrderedGraphIndex", "", "namespace Levine.ChartReplay",
              "open MiddleRankIndex ChartWalshPrice SpaceCensus", "set_option maxHeartbeats 0",
              "set_option maxRecDepth 65536", "set_option Elab.async false"]
    names = []
    for r, k in cases:
        proof = f"Levine.ChartWalshPrice.SignedPivot{r}_{k}.checked"
        lines.append(f"example : PhysicalChartRanks.Checked (Archive.basis {r} {k}) := {proof}")
        names += [proof, f"Levine.ChartWalshPrice.StarBatch{r}_{k}.index"]
    for r in sorted({r for r, _ in cases}):
        keys = sorted(k for rank, k in cases if rank == r)
        rows = ",\n  ".join(f"⟨{k}, SignedPivot{r}_{k}.checked⟩" for k in keys)
        mask = sum(1 << k for k in keys)
        lines += [f"def rank{r} : Verified {r} := Verified.ordered [\n  {rows}]",
                  f"example : rank{r}.bits = {mask:#x} := by decide +kernel"]
        names.append(f"Levine.ChartReplay.rank{r}")
    lines += ["end Levine.ChartReplay", "", *(f"#print axioms {n}" for n in names)]
    return "\n".join(lines) + "\n", names


def audit(output, names):
    text = " ".join(output.split())
    if re.search(r"\b(?:sorry|sorryAx|admit|native_decide|error)\b", text):
        raise ValueError("Lean reported an error or an unexpected proof dependency")
    for name in names:
        reports = re.findall(rf"'{re.escape(name)}' depends on axioms: \[([^\]]+)\]", text)
        if len(reports) != 1 or {a.strip() for a in reports[0].split(",")} != AXIOMS:
            raise ValueError(f"Missing or unexpected axiom report for {name}")


def replay(cases):
    for case, sha in cases.items():
        path = source(*case)
        data = path.read_bytes()
        if hashlib.sha256(data).hexdigest() != sha or FORBIDDEN.search(data.decode("utf-8")):
            raise ValueError(f"Unexpected chart source in {path}")
    env = dict(os.environ, LEAN_NUM_THREADS="1")
    for name in ["Levine.OrderedGraphIndex", *(module(*c) for c in cases)]:
        subprocess.run(["lake", "build", f"+{name}:olean"], check=True, env=env)
    program, names = code(cases)
    result = subprocess.run(["lake", "env", "lean", "-j1", "-s131072", "--stdin"],
                            input=program, text=True, env=env, stdout=subprocess.PIPE,
                            stderr=subprocess.STDOUT)
    print(result.stdout, end="")
    result.check_returncode()
    audit(result.stdout, names)
    print(f"Lean checked {len(cases)} chart proofs, the exact ordered indices and {len(names)} axiom reports.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("run", nargs="?", type=int, help="numeric run ID from chart_shards.tsv")
    parser.add_argument("shard", nargs="?", type=int, help="zero-based shard number")
    parser.add_argument("--list", action="store_true", help="list available run IDs, shards and chart counts")
    args = parser.parse_args()
    groups = load()
    if args.list:
        print("run_id\tshard\tcharts")
        for (run, shard), cases in sorted(groups.items()):
            print(run, shard, len(cases), sep="\t")
        return
    if (args.run, args.shard) not in groups:
        parser.error("select an available run and shard with --list")
    if not Path("lakefile.toml").is_file():
        parser.error("run from the upper Lean project")
    replay(groups[args.run, args.shard])


if __name__ == "__main__":
    main()
