#!/usr/bin/env python3
"""Bounded, logged execution of the independently authored direct enumerator."""
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import time

HERE = Path(__file__).resolve().parent
SOURCE = HERE / "reconstruct_direct_v1.py"
PLAN = HERE / "RUN_PLAN_v1.md"
TIMEOUT_SECONDS = 20


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    start = time.time()
    timed_out = False
    try:
        result = subprocess.run([sys.executable, str(SOURCE)], cwd=str(HERE.parents[1]),
                                capture_output=True, text=True, timeout=TIMEOUT_SECONDS,
                                check=False)
        output = result.stdout + result.stderr
        code = result.returncode
    except subprocess.TimeoutExpired as exc:
        timed_out = True
        output = "Timed out after 20 seconds.\n"
        for part in (exc.stdout, exc.stderr):
            if part:
                output += part.decode() if isinstance(part, bytes) else part
        code = 124
    elapsed = time.time() - start
    (HERE / "reconstruction_run_v1.log").write_text(output)
    receipt = {
        "command": [sys.executable, str(SOURCE)],
        "source_sha256": digest(SOURCE), "runner_sha256": digest(Path(__file__).resolve()),
        "plan_sha256": digest(PLAN), "timeout_seconds": TIMEOUT_SECONDS,
        "start_unix_seconds": start, "elapsed_seconds": elapsed,
        "timed_out": timed_out, "exit_code": code,
        "output_paths": ["reconstruction_rows_v1.json", "reconstruction_maxima_table_v1.md",
                         "reconstruction_run_v1.log", "reconstruction_execution_v1.json",
                         "../../AUDITS/LOCAL_DEFICIT_OBSTRUCTION_v1/RECONSTRUCTION_v1.md"]
    }
    (HERE / "reconstruction_execution_v1.json").write_text(json.dumps(receipt, indent=2) + "\n")
    print(output, end="")
    print("Runner elapsed seconds:", elapsed)
    print("Runner exit code:", code)
    sys.exit(code)


if __name__ == "__main__":
    main()
