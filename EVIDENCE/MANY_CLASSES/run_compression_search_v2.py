"""Versioned, receipt-producing runner; root preregistration required before execution."""
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import subprocess
import time

base = Path(__file__).resolve().parent
source = base / "compression_search_v1.cpp"
runner = Path(__file__).resolve()
plan = base / "COMPRESSION_DISCOVERY_PREREG_REQUEST_v2.md"
binary = base / "compression_search_v2.bin"
result = base / "compression_search_v2.result.json"
log_path = base / "compression_search_v2.log"
receipt_path = base / "compression_search_v2.receipt.json"


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def utc_now():
    return datetime.now(timezone.utc).isoformat()


receipt = {
    "schema": "compression-discovery-execution-receipt-v2",
    "source": {"path": str(source), "sha256": digest(source)},
    "runner": {"path": str(runner), "sha256": digest(runner)},
    "plan": {"path": str(plan), "sha256": digest(plan)},
    "started_utc": utc_now(),
    "limits_seconds": {"compile": 60, "executable": 180, "internal_discovery": 120},
    "status": "started",
    "compile": {"exit_code": None, "timed_out": False, "elapsed_seconds": None},
    "executable": {"exit_code": None, "timed_out": False, "elapsed_seconds": None},
    "result": {"path": str(result), "sha256": None},
    "log": {"path": str(log_path), "sha256": None},
}
expected_source = "0a122e158bd1fc6b0940b423baaf4ea727d9defd6808f0e0f311c007164ad9ea"

failure = None
overall_started = time.monotonic()
with log_path.open("w", encoding="utf-8") as log:
    log.write("Named runner: run_compression_search_v2.py\n")
    for name in ("source", "runner", "plan"):
        log.write(f"{name} SHA-256: {receipt[name]['sha256']}\n")
    log.write("Compile timeout: 60 s; executable timeout: 180 s; internal discovery limit: 120 s.\n")
    log.flush()
    try:
        if receipt["source"]["sha256"] != expected_source:
            raise RuntimeError("The frozen source hash does not match the approved mathematical source.")
        compile_started = time.monotonic()
        try:
            compiled = subprocess.run(
                ["/usr/bin/clang++", "-O2", "-std=c++17", str(source), "-o", str(binary)],
                stdout=log, stderr=subprocess.STDOUT, timeout=60, check=False,
            )
            receipt["compile"]["exit_code"] = compiled.returncode
        except subprocess.TimeoutExpired:
            receipt["compile"]["timed_out"] = True
            receipt["status"] = "compile_timeout"
            raise
        finally:
            receipt["compile"]["elapsed_seconds"] = time.monotonic() - compile_started
        if compiled.returncode:
            receipt["status"] = "compile_failed"
            raise RuntimeError(f"Compiler exited with status {compiled.returncode}.")

        execute_started = time.monotonic()
        try:
            executed = subprocess.run(
                [str(binary), str(result)], stdout=log, stderr=subprocess.STDOUT,
                timeout=180, check=False,
            )
            receipt["executable"]["exit_code"] = executed.returncode
        except subprocess.TimeoutExpired:
            receipt["executable"]["timed_out"] = True
            receipt["status"] = "executable_timeout"
            raise
        finally:
            receipt["executable"]["elapsed_seconds"] = time.monotonic() - execute_started
        if executed.returncode:
            receipt["status"] = "executable_failed"
            raise RuntimeError(f"Executable exited with status {executed.returncode}.")
        receipt["result"]["sha256"] = digest(result)
        receipt["status"] = "completed"
        log.write("Runner completed successfully.\n")
    except Exception as exc:
        if receipt["status"] == "started":
            receipt["status"] = "runner_failed"
        failure = exc
        receipt["exception"] = {"type": type(exc).__name__, "message": str(exc)}
        log.write(f"Runner failed: {type(exc).__name__}: {exc}\n")
    finally:
        receipt["elapsed_seconds"] = time.monotonic() - overall_started
        receipt["finished_utc"] = utc_now()
        log.write(f"Final status: {receipt['status']}; elapsed {receipt['elapsed_seconds']:.3f} s.\n")

receipt["log"]["sha256"] = digest(log_path)
receipt_path.write_text(json.dumps(receipt, indent=2) + "\n", encoding="utf-8")
if failure is not None:
    raise failure
