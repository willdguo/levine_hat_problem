#!/usr/bin/env python3
"""Second registered attempt: unchanged mathematical source, system compiler."""
import hashlib
import json
from pathlib import Path
import subprocess
import time

folder = Path(__file__).resolve().parent
source = folder / "W4_high_cycle_classifier_v1.cpp"
binary = folder / "W4_high_cycle_classifier_v2.bin"
witnesses = folder / "W4_high_cycle_witnesses_v2.jsonl"
summary = folder / "W4_high_cycle_summary_v2.json"
log_path = folder / "W4_high_cycle_run_v2.log"
certificate = folder / "W4_high_cycle_certificate_v2.json"
compiler = "/Library/Developer/CommandLineTools/usr/bin/clang++"
sdk = "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk"
timeout_seconds = 600

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

for path in (binary, witnesses, summary, log_path, certificate):
    if path.exists():
        raise SystemExit(f"Refusing to overwrite prior run artifact: {path}")

start = time.monotonic()
record = {
    "status": "started", "source_sha256": digest(source),
    "runner_sha256": digest(Path(__file__)), "timeout_seconds": timeout_seconds,
    "compile_command": [compiler, "-isysroot", sdk, "-std=c++17", "-O3", "-Wall", "-Wextra", str(source), "-o", str(binary)],
    "run_command": [str(binary), str(witnesses), str(summary)],
}
try:
    with log_path.open("w") as log:
        subprocess.run(record["compile_command"], check=True, timeout=120, stdout=log, stderr=subprocess.STDOUT)
        compiled = time.monotonic()
        subprocess.run(record["run_command"], check=True, timeout=timeout_seconds, stdout=log, stderr=subprocess.STDOUT)
        record["execution_seconds"] = time.monotonic() - compiled
    result = json.loads(summary.read_text())
    witness_count = 0
    for line in witnesses.read_text().splitlines():
        item = json.loads(line)
        witness_count += 1
        assert item["record"] == witness_count
        assert len(item["tokens"]) == 14
        assert len(item["line_overlaps"]) == 7
        assert item["numerator"] > 5 * item["denominator"]
    assert result["status"] == "complete"
    assert result["records"] == witness_count == result["naive_witness_rechecks"]
    record["status"] = "complete"
    record["records"] = witness_count
    record["summary_sha256"] = digest(summary)
    record["witnesses_sha256"] = digest(witnesses)
except Exception as error:
    record["status"] = "failed"
    record["error"] = repr(error)
finally:
    record["total_seconds"] = time.monotonic() - start
    if log_path.exists():
        record["log_sha256"] = digest(log_path)
    certificate.write_text(json.dumps(record, indent=2, sort_keys=True) + "\n")
print(json.dumps(record, sort_keys=True))
if record["status"] != "complete":
    raise SystemExit(1)
