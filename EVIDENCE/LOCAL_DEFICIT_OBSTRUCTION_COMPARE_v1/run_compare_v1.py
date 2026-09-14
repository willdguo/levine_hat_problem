#!/usr/bin/env python3
"""Execute the reviewed comparator once with a strict timeout and saved receipt."""
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import time

HERE = Path(__file__).resolve().parent
SOURCE = HERE / "compare_exact_v1.py"
PLAN = HERE / "RUN_PLAN_v1.md"
TIMEOUT_SECONDS = 20


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    source_hash = digest(SOURCE)
    runner_hash = digest(Path(__file__).resolve())
    plan_hash = digest(PLAN)
    for name in ("comparison_exact_v1.json", "comparison_run_v1.log", "comparison_execution_v1.json"):
        if (HERE / name).exists():
            raise RuntimeError("Refusing to overwrite existing output: " + name)
    started = time.time()
    timed_out = False
    try:
        completed = subprocess.run([sys.executable, str(SOURCE)], cwd=str(HERE.parents[1]),
                                   capture_output=True, text=True, timeout=TIMEOUT_SECONDS, check=False)
        output = completed.stdout + completed.stderr
        code = completed.returncode
    except subprocess.TimeoutExpired as error:
        timed_out = True
        output = "Comparator timed out after 20 seconds.\n"
        for part in (error.stdout, error.stderr):
            if part:
                output += part.decode() if isinstance(part, bytes) else part
        code = 124
    elapsed = time.time() - started
    log = HERE / "comparison_run_v1.log"
    with log.open("x") as handle:
        handle.write(output)
    result = HERE / "comparison_exact_v1.json"
    receipt = {
        "command": [sys.executable, str(SOURCE)],
        "source_sha256": source_hash, "runner_sha256": runner_hash, "plan_sha256": plan_hash,
        "source_unchanged": digest(SOURCE) == source_hash,
        "timeout_seconds": TIMEOUT_SECONDS, "start_unix_seconds": started,
        "elapsed_seconds": elapsed, "timed_out": timed_out, "exit_code": code,
        "log_sha256": digest(log), "result_sha256": digest(result) if result.exists() else None,
        "output_paths": ["comparison_exact_v1.json", "comparison_run_v1.log", "comparison_execution_v1.json"],
    }
    with (HERE / "comparison_execution_v1.json").open("x") as handle:
        handle.write(json.dumps(receipt, indent=2) + "\n")
    print(output, end="")
    print("Comparator elapsed seconds:", elapsed)
    print("Comparator exit code:", code)
    sys.exit(code)


if __name__ == "__main__":
    main()
