"""Run restartable, successively finer native comparisons for the eight-root handoff."""
import argparse
import json
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent


if __name__ == "__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work",type=Path,required=True)
    args=parser.parse_args()
    program=HERE.parent/"western_root/cover.py"
    for depth,grid in ((0,0),(1,4),(1,2),(2,2),(2,1),(3,1),(4,1)):
        with (HERE/f"run-{depth}-{grid}.log").open("a",buffering=1) as output:
            command=[sys.executable,"-u","-B",str(program),"--work",str(args.work),
                     "--area","middle","--kind","common-window","--prune",
                     "--depth",str(depth),"--grid",str(grid)]
            subprocess.run(command,stdout=output,stderr=subprocess.STDOUT,check=True)
        result=json.loads((HERE/"progress.json").read_bytes())
        if not result["gaps"]:
            print("Complete rectangle",result["covered"],result["receipts"],flush=True)
            break
    else:
        raise SystemExit("Exact upper comparisons still have unresolved parameter boxes.")
