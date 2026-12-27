"""Replay Levine.RankThreeConditionalJoin with chart-local declarations packed.

From the upper project, with the pinned Lean and cached dependencies available,

    python3 -B handoff/pack_rank_three.py
    lake env python3 -B handoff/pack_rank_three.py --build --limit 1
    lake env python3 -B handoff/pack_rank_three.py --build

The default command only assembles the inputs. --build runs the kernel and
reuses earlier successful outputs. All writes go under .lake/r3join. Prepend
.lake/r3join/lib to LEAN_PATH after the full build to import the joined result.
The public chart module names are retained for use by NewPhysicalVerifiedBatch6.
Inspect .lake/r3join/plan.tsv for the module order. If a group exceeds memory,
use --unpack GROUP to compile its input files one at a time. Keep that option
on subsequent invocations. --target restricts replay to a group and its
prerequisites. Use one writer at a time in this scratch directory.

This incremental check relies on the existing project cache. It requires the
same pinned toolchain and package versions. A regular Lake build checks the
original per-file imports independently of this script.
"""
import argparse
from collections import defaultdict
import hashlib
import os
from pathlib import Path
import re
import subprocess
import time

ROOT = Path.cwd()
BASE = ROOT / ".lake/build/lib/lean"
STAGE = ROOT / ".lake/r3join"
OUT = STAGE / "lib"
LOW = "Levine.RankThreeLowCharts."
CAP = "Levine.RankThreeLowCapShared."
WALSH = "Levine.ChartWalshData.SignedPivot3_"
JOIN = "Levine.RankThreeConditionalJoin"
COMPLETE = "Levine.RankThreeConditionalCoverage.complete"
AUDIT = {
    JOIN: [COMPLETE],
    "Levine.RankThreePublishedIndex": ["Levine.RankThreePublishedIndex.index",
                                      "Levine.RankThreePublishedIndex.bits_eq"],
    "Levine.RankThreePostIndex": ["Levine.RankThreePostIndex.index",
                                 "Levine.RankThreePostIndex.bits_eq"],
}


def file(root, mod, ext):
    return root.joinpath(*mod.split(".")).with_suffix(ext)


def load():
    """Read each missing module once, after the modules it directly imports."""
    nodes, active = {}, set()

    def visit(mod):
        if mod in nodes or (mod != JOIN and file(BASE, mod, ".olean").is_file()):
            return
        if mod in active:
            raise ValueError(f"import cycle through {mod}")
        active.add(mod)
        imports, body = [], []
        for line in file(ROOT, mod, ".lean").read_text().splitlines(keepends=True):
            m = re.fullmatch(r"import ([\w.]+)", line.strip())
            if m:
                imports.append(m[1])
                if m[1].startswith("Levine."):
                    visit(m[1])
            elif line.lstrip().startswith(("import ", "public import ", "module ")):
                raise ValueError(f"unexpected header in {mod}: {line}")
            else:
                body.append(line)
        nodes[mod] = (imports, "".join(body))
        active.remove(mod)

    visit(JOIN)
    return nodes


def groups(nodes, blocks, unpack=()):
    """Fold a shard into its own public chart. Keep price and move proofs
    apart when the two sets of files use the same private 'tile' names."""
    owners = {m: m for m in nodes}
    price, move = defaultdict(set), defaultdict(set)
    for m, (_, body) in nodes.items():
        suffix = m[len(LOW):] if m.startswith(LOW) else ""
        if shard := re.fullmatch(r"Chart(\d+)(?:Shared|Published|Local)Shards\.(\w+)", suffix):
            chart = LOW + f"Row{shard[1]}Local"
            owners[m] = chart
            table = price if shard[2].startswith("Prices") else move
            table[chart].update(re.findall(r"^private theorem (tile\d+_\d+) ", body, re.M))
        elif replay := re.fullmatch(r"Replay(\d+)(?:Part\d+|Data)?", suffix):
            chart = LOW + f"Row{int(replay[1])}Local"
            if chart in nodes:
                owners[m] = chart
        elif m.startswith(WALSH) and "Parts." in m:
            owners[m] = m.split("Parts.", 1)[0]
        elif m.startswith(CAP + "Block"):
            idx = int(m.split("Block")[-1]) // (256 * blocks)
            owners[m] = CAP + f"Packed{idx:03d}"

    collisions = {chart for chart in price if price[chart] & move[chart]}
    batch, size = 0, 0
    for m in sorted(nodes):
        if owners[m] in collisions and ".Prices" in m:
            if size >= 120_000:
                batch, size = batch + 1, 0
            size += len(nodes[m][1])
            owners[m] = LOW + f"PackedPrices{batch:03d}"

    unknown = set(unpack) - set(owners.values())
    if unknown:
        raise ValueError(f"unknown groups for --unpack: {sorted(unknown)}")
    for m, owner in owners.items():
        if owner in unpack:
            owners[m] = m
    packed = defaultdict(list)
    for m in nodes:
        packed[owners[m]].append(m)
    for m, (deps, body) in nodes.items():
        for d in deps:
            if d in nodes and owners[m] != owners[d] and owners[d] != d:
                if not owners[d].startswith((LOW + "PackedPrices", CAP + "Packed")):
                    raise ValueError(f"shared declaration in {d} cannot be moved to {owners[d]}")
        for origin in re.findall(r"^open private .*? from ([\w.]+)", body, re.M):
            if origin in nodes and owners[origin] != origin:
                raise ValueError(f"cannot change private origin {origin} used by {m}")
    return owners, packed


def plan(nodes, owners, packed, target):
    result, active = {}, set()

    def visit(group):
        if group in result:
            return
        if group in active:
            raise ValueError(f"packing introduces an import cycle at {group}")
        active.add(group)
        imports, parts = {}, []
        for name in packed[group]:
            deps, body = nodes[name]
            for dep in deps:
                owner = owners.get(dep, dep)
                if owner != group:
                    imports[owner] = None
                    if owner in packed:
                        visit(owner)
            parts.append(f"-- {name}\n" + body)
        text = "".join(f"import {m}\n" for m in imports)
        text += "\n" + "\n".join(parts)
        for thm in AUDIT.get(group, []):
            text += f"\n#print axioms {thm}\n"
        result[group] = (list(imports), text)
        active.remove(group)

    if target not in packed:
        raise ValueError(f"not an uncached group: {target}")
    visit(target)
    if target == JOIN and len(result) != len(packed):
        raise ValueError(f"unreachable groups: {set(packed) - set(result)}")
    return result


def overlay(groups):
    # Lean chooses the first directory containing the package root. Link
    # external .oleans into a private view of that root, keeping the paths
    # for generated modules as ordinary files, never symlinks.
    def link(base, dest, names):
        if dest.is_symlink():
            raise ValueError(f"expected a private directory at {dest}")
        dest.mkdir(parents=True, exist_ok=True)
        if not base.is_dir():
            return
        for path in base.iterdir():
            out = dest / path.name
            if path.is_dir():
                prefix = path.name + "."
                below = [n[len(prefix):] for n in names if n.startswith(prefix)]
                if below:
                    link(path, out, below)
                    continue
            elif path.suffix != ".olean" or path.stem in names:
                continue
            if not out.exists():
                out.symlink_to(path, target_is_directory=path.is_dir())
            elif not out.is_symlink() or out.resolve() != path.resolve():
                raise ValueError(f"unexpected overlay entry {out}")

    link(BASE / "Levine", OUT / "Levine", [g.removeprefix("Levine.") for g in groups])


def prepare(schedule, packed):
    records, digests = [], {}
    tc = (ROOT / "lean-toolchain").read_bytes()
    tc += (ROOT / "lake-manifest.json").read_bytes()
    for group, (deps, text) in schedule.items():
        src = file(STAGE / "src", group, ".lean")
        src.parent.mkdir(parents=True, exist_ok=True)
        if not src.exists() or src.read_text() != text:
            src.write_text(text)
        h = hashlib.sha256(tc + text.encode())
        for dep in deps:
            if not dep.startswith("Levine."):
                continue
            if dep not in digests:
                obj = file(BASE, dep, ".olean")
                stat = obj.stat()
                digests[dep] = f"{obj}:{stat.st_size}:{stat.st_mtime_ns}"
            h.update(digests[dep].encode())
        digests[group] = h.hexdigest()
        records.append(f"{group}\t{len(packed[group])}\t{len(text)}\n")
    (STAGE / "plan.tsv").write_text("".join(records))
    return digests


def audit_report(thm, text):
    no_axioms = f"'{thm}' does not depend on any axioms"
    if no_axioms in text.splitlines():
        return no_axioms
    report = re.search(rf"^'{re.escape(thm)}' depends on axioms: \[([^\]]*)\]$", text, re.M)
    if not report or set(report[1].split(", ")) - {"propext", "Classical.choice", "Quot.sound"}:
        raise ValueError(f"missing or unexpected axiom report for {thm}")
    return report[0]


def build(schedule, keys, limit, memory):
    env = os.environ.copy()
    env["LEAN_PATH"] = os.pathsep.join([str(OUT), env.get("LEAN_PATH", "")])
    logs = STAGE / "logs"
    logs.mkdir(exist_ok=True)
    count = 0
    for pos, group in enumerate(schedule, 1):
        obj = file(OUT, group, ".olean")
        if obj.is_symlink() or OUT.resolve() not in obj.resolve().parents:
            raise ValueError(f"refusing to overwrite external file {obj}")
        log = logs / (group + ".log")
        stamp = logs / (group + ".ok")
        if obj.is_file() and stamp.exists() and stamp.read_text() == keys[group]:
            continue
        if limit is not None and count >= limit:
            print(f"Stopped at limit before {group}", flush=True)
            return
        obj.parent.mkdir(parents=True, exist_ok=True)
        src = file(STAGE / "src", group, ".lean")
        cmd = ["lean", "-j1", "-s131072", f"-M{memory}", "-R", str(STAGE / "src"),
               "-o", str(obj), str(src)]
        stamp.write_text("")
        print(f"[{pos}/{len(schedule)}] {group}", flush=True)
        start = time.monotonic()
        with log.open("w") as stream:
            code = subprocess.run(cmd, env=env, stdout=stream, stderr=stream).returncode
        text = log.read_text()
        if code or "sorry" in text or not obj.is_file():
            raise RuntimeError(f"Lean failed for {group}, see {log}\n{text[-1200:]}")
        try:
            for thm in AUDIT.get(group, []):
                print(audit_report(thm, text), flush=True)
        except ValueError as err:
            raise RuntimeError(f"{err}, see {log}") from err
        stamp.write_text(keys[group])
        count += 1
        print(f"  passed in {time.monotonic() - start:.1f}s", flush=True)
    print(f"Complete through {next(reversed(schedule))}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--build", action="store_true", help="invoke Lean after preparing the files")
    parser.add_argument("--limit", type=int, help="maximum number of new groups to build")
    parser.add_argument("--target", default=JOIN, help="build just one group and its dependencies")
    parser.add_argument("--blocks", type=int, default=8, help="cap blocks per group")
    parser.add_argument("--unpack", action="append", default=[], metavar="GROUP",
                        help="split a large group back into its original modules")
    parser.add_argument("--memory", type=int, default=2750, help="Lean memory limit in MB")
    args = parser.parse_args()
    if not (BASE / "Levine").is_dir():
        parser.error("run from the upper project with a compiled dependency cache")
    if args.blocks < 1:
        parser.error("--blocks must be positive")
    if args.limit is not None and args.limit < 0:
        parser.error("--limit cannot be negative")
    nodes = load()
    owners, packed = groups(nodes, args.blocks, args.unpack)
    order = plan(nodes, owners, packed, args.target)
    overlay(packed)
    keys = prepare(order, packed)
    print(f"{sum(len(packed[g]) for g in order)} files in {len(order)} Lean modules", flush=True)
    if args.build:
        build(order, keys, args.limit, args.memory)


if __name__ == "__main__":
    main()
