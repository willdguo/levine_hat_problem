"""Run Lake on the local Lean dependency closure one module at a time."""
import argparse
import os
from pathlib import Path
import re
import subprocess

ROOT = Path(__file__).resolve().parents[1]


def build_order(targets):
    visited = set()
    order = []

    def visit(module):
        if module in visited:
            return
        visited.add(module)
        source = ROOT.joinpath(*module.split(".")).with_suffix(".lean")
        for dep in re.findall(r"^(?:public )?import\s+(Levine(?:\.\w+)+)", source.read_text(), re.M):
            visit(dep)
        order.append(module)

    for target in targets:
        visit(target)
    return order


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("modules", nargs="+")
    parser.add_argument("--memory", type=int, default=800, help="maximum Lean memory in MiB")
    args = parser.parse_args()
    order = build_order(args.modules)
    lake_dir = ROOT / ".lake"
    lake_dir.mkdir(exist_ok=True)
    base = (ROOT / "lakefile.toml").read_text()
    config, replaced = re.subn(
        r"^weakLeanArgs = \[[^\n]*\]$",
        f'weakLeanArgs = ["-s131072", "-j1", "-M{args.memory}"]', base, flags=re.M,
    )
    if replaced != 1:
        raise RuntimeError("could not locate the Levine library's weakLeanArgs in lakefile.toml")
    path = lake_dir / "serial-handoff.toml"
    path.write_text(config)
    env = dict(os.environ, LEAN_NUM_THREADS="1")
    for index, module in enumerate(order, 1):
        print(f"[{index}/{len(order)}] {module}", flush=True)
        subprocess.run(["lake", "-f", str(path), "build", module], cwd=ROOT, env=env, check=True)


if __name__ == "__main__":
    main()
